# Debian 13 服务端 SSH 安全加固与 ssh-audit 审计操作指南

本指南适用于 **Debian 13 (Trixie)**（原生搭载 OpenSSH 10.0p2+，默认支持 NIST 后量子混合密钥交换 `mlkem768x25519-sha256`），涵盖服务端安全加固、防降级验证以及使用 `ssh-audit` 进行全面安全体检的完整操作步骤。

> ⚠️ **防远程锁死警告（操作前必读）**
> 修改公网服务器的 SSH 配置存在配置错误导致无法登录的风险，动手前务必满足以下两点：
> 1. 保持至少一个**已登录的 root/sudo 终端会话不要关闭**，所有验证均在**新开的终端窗口**中进行，确认正常登录后再退出旧会话。
> 2. 确认云服务商后台的 **VNC / 串行控制台（Console）** 可用，作为兜底恢复通道。

---

## 第一部分：Debian 13 服务端 SSH 安全加固

### 步骤 1：确认并更新 OpenSSH 版本
登录 Debian 13 服务器，确保 `openssh-server` 为最新安全补丁版本，并确认原生支持 `mlkem768x25519-sha256`：

```bash
sudo apt update && sudo apt install --only-upgrade openssh-server openssh-client
ssh -V && ssh -Q kex | grep mlkem
```
*验证标准：* 输出包含 `mlkem768x25519-sha256`。

---

### 步骤 2：确认存在 Ed25519 主机密钥
在锁定主机密钥算法前，先检查服务端是否已生成 Ed25519 主机密钥：

```bash
ls -l /etc/ssh/ssh_host_ed25519_key*
```
*验证标准：* 能看到 `ssh_host_ed25519_key` 和 `ssh_host_ed25519_key.pub` 文件。若不存在，运行以下命令生成：
```bash
sudo ssh-keygen -t ed25519 -f /etc/ssh/ssh_host_ed25519_key -N ""
```

---

### 步骤 3：写入服务端加固配置
在 Debian 13 中，利用 OpenSSH“首次匹配生效”原则，将加固配置写入 `/etc/ssh/sshd_config.d/00-hardening.conf`。该文件名排序靠前，可优先于默认配置生效，且在系统 `apt upgrade` 时不会被覆盖。

```bash
sudo tee /etc/ssh/sshd_config.d/00-hardening.conf << 'EOF'
# --- 1. 后量子与强加密套件（防降级 & 防 Terrapin 警告） ---
KexAlgorithms mlkem768x25519-sha256,sntrup761x25519-sha512
Ciphers aes256-gcm@openssh.com
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com
HostKey /etc/ssh/ssh_host_ed25519_key

# --- 2. 身份认证加固 ---
PubkeyAuthentication yes
PubkeyAcceptedAlgorithms ssh-ed25519
PasswordAuthentication no
KbdInteractiveAuthentication no
PermitEmptyPasswords no
# 若直接用 root 密钥登录，保持 prohibit-password；若使用普通用户+sudo，改为 no
PermitRootLogin prohibit-password

# --- 3. 缩减攻击面 ---
MaxAuthTries 3
X11Forwarding no
AllowAgentForwarding no
EOF
```
> **说明**：`Ciphers` 仅保留 `aes256-gcm@openssh.com`（移除 `chacha20-poly1305@openssh.com`），既能利用现代 CPU 的 AES 硬件加速，又能彻底消除 `ssh-audit` 中针对旧客户端的 Terrapin（CVE-2023-48795）黄色提醒。

---

### 步骤 4：检查语法、重载服务并核对生效参数
1. 检查配置语法：
   ```bash
   sudo sshd -t
   ```
   *验证标准：* 无任何报错输出。

2. 平滑重载 SSH 服务并核对运行态实际生效的参数：
   ```bash
   sudo systemctl reload ssh
   sudo sshd -T | grep -iE '^(kexalgorithms|ciphers|macs|passwordauthentication|pubkeyacceptedalgorithms|permitrootlogin)'
   ```
   *验证标准：* 输出结果与 `00-hardening.conf` 中写入的参数完全一致（特别是 `passwordauthentication no`、`ciphers aes256-gcm@openssh.com` 以及 `kexalgorithms` 仅剩两个后量子算法）。

---

### 步骤 5：端到端登录与防降级验证
**在本地新开一个终端窗口**，执行以下两项测试（将 `YOUR SSHSERVER` 替换为你的服务器别名或 `user@IP`）：

1. **正常登录与算法协商测试：**
   ```bash
   ssh -v YOUR SSHSERVER exit 2>&1 | grep -E "kex: algorithm|cipher:"
   ```
   *验证标准：* 能正常登录，且日志显示 `kex: algorithm: mlkem768x25519-sha256` 与 `aes256-gcm@openssh.com`。

2. **强制防降级测试：**
   强制客户端仅使用经典算法发起连接，验证服务端是否拒绝：
   ```bash
   ssh -o KexAlgorithms=curve25519-sha256 YOUR SSHSERVER
   ```
   *验证标准：* 连接被拒绝，报错 `Unable to negotiate with ... no matching key exchange method found`，说明防降级已生效。确认无误后，方可关闭旧的 SSH 维护窗口。

---

## 第二部分：使用 ssh-audit 进行安全评分与漏洞审计

`ssh-audit` 无需登录服务器，仅通过 SSH 握手即可完成加密套件检测、CVE 漏洞排查和基线合规审计。

### 步骤 1：在本地安装 `ssh-audit`
在 macOS 上通过 Homebrew 安装（Debian/Ubuntu 本地客户端可用 `sudo apt install ssh-audit`）：

```bash
brew install ssh-audit
ssh-audit --version
```
*验证标准：* 正常输出版本号即安装成功。

---

### 步骤 2：对目标服务器执行完整扫描
`ssh-audit` 不会自动读取 `~/.ssh/config` 中的别名，需传入真实 IP/域名和端口。

* **方式 A：自动从 `~/.ssh/config` 提取别名 `YOUR SSHSERVER` 的主机与端口并扫描**
  ```bash
  ssh-audit $(ssh -G YOUR SSHSERVER | awk '/^hostname / {h=$2} /^port / {p=$2} END {print h " -p " p}')
  ```
* **方式 B：手动指定 IP 与端口**
  ```bash
  ssh-audit 你的服务器IP -p 22
  ```

---

### 步骤 3：解读扫描报告与达标标准
重点观察报告的颜色标记及各区块输出：
* **绿色**：算法安全，符合现代标准。
* **黄色（`[warn]` / `(nfo)`）**：存在潜在弱点或兼容性安全提醒。
* **红色（`[fail]`）**：存在已知漏洞或弱算法，必须移除。

完成第一部分加固后，**理想的全绿达标状态**应满足：
1. **`(kex)` 区域**：仅包含 `mlkem768x25519-sha256`、`sntrup761x25519-sha512` 及防 Terrapin 标记 `kex-strict-s-v00@openssh.com`（全绿）。
2. **`(key)` 区域**：仅包含 `ssh-ed25519`（全绿）。
3. **`(enc)` 与 `(mac)` 区域**：仅包含 `aes256-gcm@openssh.com` 与 `*-etm@openssh.com`（全绿，无 CBC、SHA-1 或弱算法）。
4. **`(rec)` 与 `# additional info` 区域**：无任何红色 `del` 删除建议，且无关于 `chacha20-poly1305` 的 Terrapin 黄色提示。

---

### 步骤 4：（可选）对照官方加固基线严格打分
如需校验是否 100% 符合官方加固基线策略，可查看内置策略列表并指定策略执行审计：

```bash
# 1. 查看支持的内置加固策略名称
ssh-audit -L

# 2. 使用最新版 Hardened OpenSSH Server 策略进行严格审计
ssh-audit -P "Hardened OpenSSH Server v9.9" $(ssh -G YOUR SSHSERVER | awk '/^hostname / {h=$2} /^port / {p=$2} END {print h " -p " p}')
```
*验证标准：* 报告末尾显示 `Result: passed` 即表示完全通过基线审计。如需直观的 **A+ 到 F** 字母评级，也可访问 `sshaudit.com` 网页版输入服务器公网 IP 进行在线检测。