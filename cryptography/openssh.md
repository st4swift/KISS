# 对话完整记录：后量子密码与 OpenSSH 安全加固

---

**User:**

后量子密码技术有什么?

---

**Assistant:**

后量子密码（Post-Quantum Cryptography，简称 PQC）是指**运行在现有经典计算机上，但能抵御量子计算机攻击的密码算法**。它主要用来替代容易被量子 Shor 算法攻破的传统公钥密码（如 RSA、ECC、Diffie-Hellman），保障密钥交换和数字签名的安全。

---

## 一、五大核心技术路线

后量子密码主要依托五类目前量子计算机也难以高效求解的数学难题：

| 技术路线 | 核心数学难题 | 特点与优劣 | 代表算法 |
| :--- | :--- | :--- | :--- |
| **基于格 (Lattice-based)** | 高维格中的最短向量/容错学习问题 (LWE) | **当前绝对主力**；加解密和签名速度快，密钥与密文体积较均衡 | ML-KEM (Kyber)、ML-DSA (Dilithium)、FN-DSA (FALCON) |
| **基于哈希 (Hash-based)** | 哈希函数的单向性与抗碰撞性 | **安全性假设最保守**，抗数学突破能力极强；但签名体积大、速度较慢，仅用于签名 | SLH-DSA (SPHINCS+)、XMSS、LMS |
| **基于编码 (Code-based)** | 随机线性纠错码的解码难题 | 历史最悠久（1978年提出），经受了长期密码分析；但公钥体积通常较大 | HQC、Classic McEliece |
| **基于多变量 (Multivariate)** | 求解有限域上的高次多变量方程组 | 签名极短、验证极快；但部分经典方案（如 Rainbow）已被攻破，目前处于新变体探索期 | UOV、MAYO |
| **基于同源 (Isogeny-based)** | 椭圆曲线之间的同源映射 | 密钥体积在所有路线中最小；但原代表方案 SIKE 已被经典算法攻破，目前转向新签名方案 | SQIsign |

---

## 二、NIST 国际标准化现状

美国国家标准与技术研究院（NIST）主导的标准化进程已成为全球事实标准，目前分为**已正式发布**和**制定中**两批：

*   **FIPS 203 (ML-KEM)**：源自 CRYSTALS-Kyber（格密码），已于 2024 年 8 月正式发布，用于**通用加密与密钥交换**。
*   **FIPS 204 (ML-DSA)**：源自 CRYSTALS-Dilithium（格密码），2024 年 8 月发布，作为**主力数字签名**标准。
*   **FIPS 205 (SLH-DSA)**：源自 SPHINCS+（哈希密码），2024 年 8 月发布，作为不依赖格数学的**保守型备选签名**标准。
*   **FIPS 206 (FN-DSA)**：源自 FALCON（格密码），正在制定中，适用于对签名体积有严格限制的场景。
*   **HQC**：2025 年 3 月选定（基于编码），作为 ML-KEM 的**非格类备选密钥封装方案**，预计 2027 年完成定稿。

---

## 三、实际部署与过渡特点

*   **混合模式（Hybrid Mode）先行**：为防止新算法出现未知漏洞，同时抵御“先窃取、后解密（HNDL）”威胁，TLS 1.3、VPN 和 OpenSSH 等协议普遍采用经典与抗量子结合的混合方案（例如 `X25519 + ML-KEM-768`），攻击者必须同时攻破两者才能解密。
*   **对称密码无需重构**：AES、SHA-2/SHA-3 等对称加密与哈希算法受量子 Grover 算法的影响相对有限，只需保持足够密钥长度（如 AES-256）即可维持安全，不在替换范围内。
*   **迁移时间线**：NIST 在 2026 年 10 月发布的迁移指南（NIST IR 8547）中明确了逐步淘汰传统公钥算法的时间表（如 2030 年后弃用、2035 年后禁用），并强调系统需具备“密码敏捷性（Cryptographic Agility）”，以便未来无缝切换算法。

---

**User:**

在ssh中,怎样应用?

---

**Assistant:**

在 SSH（以最主流的 OpenSSH 为例）中，后量子密码的应用分为**密钥交换**和**身份认证**两个层面。目前**密钥交换已完全成熟并成为默认配置**，而身份认证仍处于早期试点阶段。

---

## 一、密钥交换（核心防线，立即可用）

密钥交换决定了会话流量的加密密钥，直接防范“先窃取、后解密（HNDL）”攻击。OpenSSH 通过**混合算法**（后量子算法 + 经典 X25519）实现抗量子保护：

*   **OpenSSH 10.0 及以上**：默认首选 `mlkem768x25519-sha256`（NIST 标准 ML-KEM-768 + X25519）。
*   **OpenSSH 9.0 – 9.9**：默认使用 `sntrup761x25519-sha512@openssh.com`（NTRU Prime + X25519）；其中 9.9 版本已开始支持 `mlkem768x25519-sha256`。

### 1. 检查当前连接是否已启用
只要客户端和服务端版本均在 9.0 以上，OpenSSH 会自动协商后量子密钥交换。用以下命令验证实际生效的算法：

```bash
ssh -v user@your-server exit 2>&1 | grep "kex: algorithm"
```

*   若输出包含 `mlkem768x25519-sha256` 或 `sntrup761x25519-sha512`，说明已受后量子保护。
*   若输出仅为 `curve25519-sha256` 等经典算法，说明某一方版本过低，或被旧配置覆盖（OpenSSH 10.1+ 遇到降级会主动弹出 `WARNING: connection is not using a post-quantum key exchange algorithm` 警告）。

### 2. 服务端强制或优先配置
在服务端新建配置文件 `/etc/ssh/sshd_config.d/10-pqc.conf`（或编辑 `/etc/ssh/sshd_config`）：

```text
# 方案 A：仅允许后量子混合算法（高安全要求，会拒绝 OpenSSH 9.0 以下的旧客户端）
KexAlgorithms mlkem768x25519-sha256,sntrup761x25519-sha512,sntrup761x25519-sha512@openssh.com

# 方案 B：优先使用后量子，同时保留经典回退（兼容旧客户端）
# KexAlgorithms +mlkem768x25519-sha256
```

修改后检查语法并重载服务：

```bash
sudo sshd -t && sudo systemctl reload sshd
# 确认服务端实际生效的算法列表
sudo sshd -T | grep -i '^kexalgorithms'
```

### 3. 客户端配置
在本地 `~/.ssh/config` 中指定优先或强制使用后量子密钥交换：

```text
Host *
    # 强制仅使用后量子混合密钥交换（若需连接老旧服务器，可在特定 Host 下单独覆盖）
    KexAlgorithms mlkem768x25519-sha256,sntrup761x25519-sha512,sntrup761x25519-sha512@openssh.com
    # 开启弱加密警告（OpenSSH 10.1+ 默认开启）
    WarnWeakCrypto yes
```

> **常见避坑**：许多 2024 年之前的服务器安全加固脚本会在 `sshd_config` 中写死 `KexAlgorithms curve25519-sha256`。这会导致即使升级到 OpenSSH 10+，也会直接关闭默认的后量子密钥交换。排查时务必用 `sshd -T` 检查实际生效值。

---

## 二、身份认证密钥（暂无需急于替换）

登录认证（如 `id_ed25519` 或主机公钥）的作用是证明“此时此刻你是合法用户”。即使未来量子计算机攻破了 Ed25519，也无法穿越回今天冒充你登录，因此**不存在“先窃取、后解密”的追溯风险**。

*   **当前现状**：OpenSSH 10.6 已引入混合后量子签名算法 `ssh-mldsa44-ed25519`（ML-DSA-44 + Ed25519）用于主机密钥和用户密钥，但相关 IETF 标准（`draft-ietf-sshm-composite-sigs`）仍处于草案阶段，且要求客户端与服务端**同时**运行 10.6 及以上版本。
*   **实操建议**：生产环境继续使用 **Ed25519** 即可；若有测试需求，可在 OpenSSH 10.6+ 环境中试点混合签名密钥，但暂不建议全面替代。

---

## 三、对称加密与会话数据

完成密钥交换后，SSH 会话数据的实际加解密由对称算法（如 `aes256-gcm@openssh.com` 或 `chacha20-poly1305@openssh.com`）负责。它们本身已具备足够的抗量子强度，保持默认即可，无需额外更改。

---

**User:**

在 macOS 和 Debian/Ubuntu 上，如何安全升级到支持 mlkem768x25519-sha256 的最新版 OpenSSH？

---

**Assistant:**

支持 `mlkem768x25519-sha256` 需要 **OpenSSH 9.9 及以上版本**（10.0 起默认首选）。动手前，先在本地和服务端运行以下命令确认当前状态：

```bash
ssh -V && ssh -Q kex | grep mlkem
```

如果输出包含 `mlkem768x25519-sha256`，说明当前版本已原生支持，无需升级。

---

## 一、macOS 安全升级方案

macOS 26 (Tahoe) 及以上系统已内置 OpenSSH 10.x。如果你使用的是较旧的 macOS 版本，或希望使用最新版（如 10.6p2），**切勿修改受 SIP 保护的系统自带 `/usr/bin/ssh`**，应通过 Homebrew 并行安装：

1. **安装最新版 OpenSSH**
   ```bash
   brew update && brew install openssh
   ```
   *验证：* 运行 `/opt/homebrew/bin/ssh -V`（Intel 芯片为 `/usr/local/bin/ssh -V`），应显示 10.x 版本号。

2. **确保终端优先调用 Homebrew 版本**
   检查 `~/.zshrc` 中 Homebrew 的路径是否在 `/usr/bin` 之前：
   ```bash
   which ssh
   ```
   *验证：* 若输出为 `/opt/homebrew/bin/ssh`，则已生效；若仍为 `/usr/bin/ssh`，在 `~/.zshrc` 顶部添加 `export PATH="/opt/homebrew/bin:$PATH"` 并执行 `source ~/.zshrc`。

3. **修复 `UseKeychain` 兼容性报错（常见避坑）**
   Apple 自带的 SSH 支持 `UseKeychain yes`，但 Homebrew 编译的原版 OpenSSH 不识别该选项。如果你的 `~/.ssh/config` 中包含它，连接时会报错。在 `~/.ssh/config` **最顶部**加入：
   ```text
   Host *
       IgnoreUnknown UseKeychain
       UseKeychain yes
   ```
   *验证：* 运行 `ssh -Q kex | grep mlkem`，输出 `mlkem768x25519-sha256` 且执行 `ssh -G localhost` 无语法报错即完成。

---

## 二、Debian / Ubuntu 安全升级方案

> ⚠️ **WARNING: 远程升级防失联警告**
> 在远程 VPS 上升级 `openssh-server` 存在配置不兼容或服务启动失败导致**彻底无法登录**的风险。操作前务必满足两点：
> 1. 保持至少一个**已登录的 root/sudo 终端会话不要关闭**，直到在新窗口验证登录成功。
> 2. 确认云服务商后台的 **VNC / 串行控制台（Console）** 可用，作为兜底恢复通道。

不同发行版的原生 OpenSSH 版本如下：

| 系统版本 | 原生 OpenSSH 版本 | 抗量子密钥交换支持情况 |
| :--- | :--- | :--- |
| **Debian 13 (Trixie)** | 10.0+ | 原生默认支持 `mlkem768x25519-sha256` |
| **Ubuntu 26.04 LTS** | 10.2p1 | 原生默认支持 `mlkem768x25519-sha256` |
| **Debian 12 (Bookworm)** | 9.2p1 | 仅支持 `sntrup761x25519-sha512`（已抗量子） |
| **Ubuntu 24.04 LTS** | 9.6p1 | 仅支持 `sntrup761x25519-sha512`（已抗量子） |
| **Ubuntu 22.04 LTS** | 8.9p1 | 无后量子密钥交换支持 |

### 方案 A：最安全稳妥——通过系统大版本升级（强烈推荐）

Linux 发行版通常不会向旧 LTS 仓库推送跨大版本的 OpenSSH。最安全、能持续获得官方安全补丁的方式，是直接升级到 **Debian 13** 或 **Ubuntu 26.04 LTS**。

如果你目前在 **Debian 12 或 Ubuntu 24.04** 上，系统自带的 `sntrup761x25519-sha512` 本身已具备后量子安全性，若无强制合规要求，建议等待计划内的系统维护窗口再升级大版本，无需冒风险替换系统核心组件。

1. **在 Debian 13 / Ubuntu 26.04 上直接更新**
   ```bash
   sudo apt update && sudo apt install --only-upgrade openssh-server openssh-client
   ```
2. **检查配置并验证**
   ```bash
   sudo sshd -t && sudo systemctl reload ssh
   sudo sshd -T | grep -i '^kexalgorithms'
   ```
   *验证：* 输出列表中包含 `mlkem768x25519-sha256`，且在**新开的终端窗口**中能正常 SSH 登录。

### 方案 B：留在 Debian 12 / Ubuntu 24.04——独立编译并行测试

如果因业务依赖必须停留在旧版系统，又强制要求 `mlkem768x25519-sha256`，推荐采用**源码编译到 `/usr/local` 目录 + 临时端口验证**的方式，避免破坏 `apt` 依赖树：

1. **安装编译依赖**
   ```bash
   sudo apt update && sudo apt install -y build-essential zlib1g-dev libssl-dev libpam0g-dev
   ```
2. **下载官方源码并校验 GPG 签名**
   前往 OpenSSH 官网下载最新 portable 源码包（如 `openssh-10.6p2.tar.gz`） 及其 `.asc` 签名文件，校验通过后解压。
3. **编译安装到独立路径 `/usr/local/openssh`**
   ```bash
   ./configure --prefix=/usr/local/openssh --sysconfdir=/etc/ssh --with-pam --with-md5-passwords
   make -j$(nproc) && sudo make install
   ```
   *验证：* 运行 `/usr/local/openssh/sbin/sshd -V` 显示新版本号。
4. **在备用端口（如 2222）试运行并测试登录**
   ```bash
   sudo /usr/local/openssh/sbin/sshd -t
   sudo /usr/local/openssh/sbin/sshd -p 2222 -D -e
   ```
   另开本地终端执行 `ssh -v -p 2222 user@your-server`。
   *验证：* 能正常登录且日志中出现 `kex: algorithm: mlkem768x25519-sha256`。
5. **切换 systemd 服务**
   测试无误后，使用 `sudo systemctl edit ssh` 创建覆盖配置，将 `ExecStart` 指向 `/usr/local/openssh/sbin/sshd -D $SSHD_OPTS`，再执行 `sudo systemctl daemon-reload && sudo systemctl restart ssh`。

> **维护提醒**：手动编译的 OpenSSH 不会随 `apt upgrade` 自动更新安全补丁，后续需自行关注 OpenSSH 安全公告并手动重编。

---

**User:**

Server, and client 都有mlkem768x25519-sha256, 进一步怎样做?

---

**Assistant:**

既然服务端和客户端都已支持 `mlkem768x25519-sha256`，接下来需要做的是**验证当前协商状态、在两端锁定算法以防止降级攻击，并完成端到端测试**。

> ⚠️ **WARNING: 防止锁死服务器**
> 修改服务端 SSH 配置时，务必**保持当前已登录的终端窗口不要关闭**，所有测试均在新开的终端窗口中进行，确认能正常登录后再退出旧会话。

---

### 1. 检查当前连接是否已自动生效
在客户端运行以下命令，查看实际协商出的密钥交换算法：

```bash
ssh -v user@your-server exit 2>&1 | grep "kex: algorithm"
```
*验证：* 如果输出为 `kex: algorithm: mlkem768x25519-sha256`，说明已默认生效；如果仍显示 `curve25519-sha256` 等旧算法，说明两端某处的配置文件中写死了旧的 `KexAlgorithms`，需要排查并覆盖。

---

### 2. 在服务端强制启用（防止降级）
在服务端创建独立配置文件 `/etc/ssh/sshd_config.d/10-pqc.conf`（优先于主配置文件生效）：

```bash
sudo tee /etc/ssh/sshd_config.d/10-pqc.conf << 'EOF'
# 仅允许后量子混合密钥交换（推荐：最高安全性，彻底杜绝降级）
KexAlgorithms mlkem768x25519-sha256,sntrup761x25519-sha512

# 顺手锁定强抗量子对称加密算法
Ciphers aes256-gcm@openssh.com,chacha20-poly1305@openssh.com
EOF
```
*(注：如果你在手机端使用尚未支持 ML-KEM 的 SSH 客户端，可暂时在末尾加上 `,curve25519-sha256` 作为过渡。)*

检查语法并重载服务：

```bash
sudo sshd -t && sudo systemctl reload ssh
sudo sshd -T | grep -iE '^(kexalgorithms|ciphers)'
```
*验证：* `sshd -t` 无报错退出，且 `sshd -T` 输出的 `kexalgorithms` 列表中只包含你设定的后量子算法。

---

### 3. 在客户端锁定配置
编辑本地 `~/.ssh/config`，针对该服务器（或全局 `Host *`）锁定算法：

```text
Host your-server
    HostName 你的服务器IP或域名
    User 你的用户名
    KexAlgorithms mlkem768x25519-sha256
    Ciphers aes256-gcm@openssh.com,chacha20-poly1305@openssh.com
    WarnWeakCrypto yes
```
*验证：* 运行 `ssh -G your-server | grep -i kexalgorithms`，输出应精确显示 `kexalgorithms mlkem768x25519-sha256`。

---

### 4. 端到端验证与防降级测试
**新开一个本地终端窗口**，执行两项测试：

1. **正常登录测试：**
   ```bash
   ssh -v your-server exit 2>&1 | grep -E "kex: algorithm|cipher:"
   ```
   *验证：* 正常登录，且日志同时显示 `mlkem768x25519-sha256` 和 `aes256-gcm@openssh.com`（或 `chacha20-poly1305@openssh.com`）。

2. **防降级测试（仅限第 2 步未保留经典回退时）：**
   强制客户端只用经典算法发起连接，确认服务端会拒绝：
   ```bash
   ssh -o KexAlgorithms=curve25519-sha256 your-server
   ```
   *验证：* 连接被拒绝并报错 `Unable to negotiate with ... no matching key exchange method found`，说明防降级策略已生效。

---

**User:**

ssh -v la  exit 2>&1 | grep "kex: algorithm"
debug1: kex: algorithm: ecdh-sha2-nistp256

---

**Assistant:**

协商结果落到了传统的 `ecdh-sha2-nistp256`，说明客户端或服务端至少有一方**在握手时没有提供 `mlkem768x25519-sha256`**（通常是被旧配置文件覆盖、未重载服务，或调用了旧版二进制文件）。

按以下 4 步直接定位是哪一侧的问题并修复：

1. **查看握手时双方各自发出的算法列表（最快速定位）**
   在本地运行以下命令，同时查看双方版本号和各自提议的密钥交换列表：
   ```bash
   ssh -vv la exit 2>&1 | grep -E "OpenSSH_|kex algorithms"
   ```
   *验证：* 观察输出中的两行 `kex algorithms`——第一行是**客户端（local）**发出的，第二行是**服务端（peer/server）**发出的，直接就能看出是哪一侧缺少 `mlkem768x25519-sha256`。

2. **如果是客户端列表里没有：检查本地路径与生效配置**
   在本地运行：
   ```bash
   which ssh && ssh -V
   ssh -G la | grep -i kexalgorithms
   ```
   *验证：* 确认 `ssh -V` 是 9.9+ 版本；如果版本正确但 `ssh -G la` 中没有 `mlkem768x25519-sha256`，检查 `~/.ssh/config` 和 `/etc/ssh/ssh_config`（以及 `/etc/ssh/ssh_config.d/*`），删掉写死旧算法的 `KexAlgorithms` 行。

3. **如果是服务端列表里没有：排查 OpenSSH“首次匹配生效”覆盖**
   在服务器 `la` 上运行：
   ```bash
   sudo sshd -T | grep -i '^kexalgorithms'
   sudo grep -rn "KexAlgorithms" /etc/ssh/sshd_config /etc/ssh/sshd_config.d/
   ```
   OpenSSH 的配置规则是**最先读到的配置生效**。常见原因是 `/etc/ssh/sshd_config` 主文件前面写死了旧的 `KexAlgorithms`，或者存在文件名排序比 `10-pqc.conf` 更靠前（如 `00-xxx.conf`）的文件。
   *验证：* 注释掉所有旧的 `KexAlgorithms` 配置，确保只保留包含 `mlkem768x25519-sha256` 的配置行（建议放在 `/etc/ssh/sshd_config.d/00-pqc.conf`）。

4. **重载服务端并重新验证**
   在服务器上执行（保持当前终端不关闭）：
   ```bash
   sudo sshd -t && sudo systemctl reload ssh
   sudo sshd -T | grep -i '^kexalgorithms'
   ```
   确认 `sshd -T` 输出已包含 `mlkem768x25519-sha256` 后，在本地重新测试：
   ```bash
   ssh -v la exit 2>&1 | grep "kex: algorithm"
   ```
   *验证：* 输出变为 `debug1: kex: algorithm: mlkem768x25519-sha256` 即修复成功。

---

**User:**

ssh -vv la exit 2>&1 | grep -E "OpenSSH_|kex algorithms"
debug1: OpenSSH_10.5p1, LibreSSL 3.3.6
debug1: Local version string SSH-2.0-OpenSSH_10.5
debug1: Remote protocol version 2.0, remote software version OpenSSH_10.0p2 Debian-7+deb13u4
debug1: compat_banner: match: OpenSSH_10.0p2 Debian-7+deb13u4 pat OpenSSH* compat 0x04000000

---

**Assistant:**

客户端（`OpenSSH_10.5p1`）和服务端（`OpenSSH_10.0p2 Debian 13`）版本都完全满足要求，且默认首选都是 `mlkem768x25519-sha256`。

刚才没有过滤出列表，是因为日志中是大写的 `KEX algorithms`（`grep` 默认区分大小写）。既然双方版本都没问题，协商落到 `ecdh-sha2-nistp256` 几乎可以确定是**某一方的配置文件手动写死了旧的 `KexAlgorithms`**。

按以下 3 步直接揪出是哪一侧的配置覆盖了默认值：

1. **加上 `-i` 忽略大小写，查看双方实际发出的算法列表**
   在本地运行：
   ```bash
   ssh -vv la exit 2>&1 | grep -i "KEX algorithms:"
   ```
   *验证：* 会输出两行——第 1 行是**客户端**提议的列表，第 2 行是**服务端**提议的列表。直接看哪一行的列表里没有 `mlkem768x25519-sha256`（或者 `ecdh-sha2-nistp256` 排在了最前面）。

2. **检查客户端是否覆盖了配置（若第 1 行异常）**
   在本地运行，查看最终生效的客户端配置以及具体来源文件：
   ```bash
   ssh -G la | grep -i kexalgorithms
   grep -rni "KexAlgorithms" ~/.ssh/ /etc/ssh/ 2>/dev/null
   ```
   *验证：* 如果查到某个文件里写了 `KexAlgorithms` 且不含 `mlkem768x25519-sha256`，注释掉该行（或将其改为 `KexAlgorithms mlkem768x25519-sha256`）。修改后再次运行 `ssh -G la | grep -i kexalgorithms`，确认 `mlkem768x25519-sha256` 排在第一位。

3. **检查服务端是否覆盖了配置（若第 2 行异常）**
   登录到服务器 `la` 后运行：
   ```bash
   sudo sshd -T | grep -i '^kexalgorithms'
   sudo grep -rni "KexAlgorithms" /etc/ssh/
   ```
   *验证：* 找到写死旧算法的文件并注释掉旧行，或将后量子配置放入 `/etc/ssh/sshd_config.d/00-pqc.conf`（确保文件名排在最前以优先匹配）。执行 `sudo sshd -t && sudo systemctl reload ssh` 后，再跑 `sudo sshd -T | grep -i '^kexalgorithms'` 确认 `mlkem768x25519-sha256` 已排在首位。

最后在本地执行 `ssh -v la exit 2>&1 | grep "kex: algorithm"`，输出变为 `mlkem768x25519-sha256` 即解决。

---

**User:**

ssh -vv la exit 2>&1 | grep -i "KEX algorithms:"
debug2: KEX algorithms: ecdh-sha2-nistp256,mlkem768x25519-sha256,sntrup761x25519-sha512,sntrup761x25519-sha512@openssh.com,curve25519-sha256,curve25519-sha256@libssh.org,ecdh-sha2-nistp384,ecdh-sha2-nistp521,diffie-hellman-group-exchange-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,diffie-hellman-group14-sha256,ext-info-c,kex-strict-c-v00@openssh.com
debug2: KEX algorithms: mlkem768x25519-sha256,sntrup761x25519-sha512,sntrup761x25519-sha512@openssh.com,curve25519-sha256,curve25519-sha256@libssh.org,ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,ext-info-s,kex-strict-s-v00@openssh.com
debug2: KEX algorithms: ecdh-sha2-nistp256,mlkem768x25519-sha256,sntrup761x25519-sha512,sntrup761x25519-sha512@openssh.com,curve25519-sha256,curve25519-sha256@libssh.org,ecdh-sha2-nistp384,ecdh-sha2-nistp521,diffie-hellman-group-exchange-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,diffie-hellman-group14-sha256,ext-info-c,kex-strict-c-v00@openssh.com

---

**Assistant:**

原因已经非常明确了：**服务端完全正常，问题出在客户端的算法排序。**

看你贴出的日志：
*   **服务端（第 2 行）**：已经把 `mlkem768x25519-sha256` 排在第一位。
*   **客户端（第 1 行）**：把 `ecdh-sha2-nistp256` 排在了 `mlkem768x25519-sha256` 前面。

SSH 协议的协商规则是**以客户端列表的顺序为准**（挑客户端排最前、且服务端也支持的算法），所以最终选中了 `ecdh-sha2-nistp256`。

---

### 1. 找出是谁把 `ecdh-sha2-nistp256` 排到了最前
在本地运行以下命令，查找包含 `KexAlgorithms` 的配置文件（很可能是某处写了 `KexAlgorithms ^ecdh-sha2-nistp256` 这种前置语法）：

```bash
grep -rni "KexAlgorithms" ~/.ssh/ /etc/ssh/ 2>/dev/null
```

### 2. 修复配置（二选一）
*   **彻底清理（推荐）**：如果上面查到了自己或某个脚本写入的旧配置，直接注释或删除该行。
*   **直接覆盖（最省事）**：在 `~/.ssh/config` 的 `Host la` 下（或文件最顶部的 `Host *` 下）显式把后量子算法放到首位：
    ```text
    Host la
        KexAlgorithms mlkem768x25519-sha256,sntrup761x25519-sha512
    ```

### 3. 重新验证
```bash
ssh -v la exit 2>&1 | grep "kex: algorithm"
```
输出变为 `debug1: kex: algorithm: mlkem768x25519-sha256` 即生效。

---

**User:**

ssh -v la exit 2>&1 | grep "kex: algorithm"

debug1: kex: algorithm: mlkem768x25519-sha256

---

**Assistant:**

已经生效。你到 `la` 的 SSH 连接现在使用 **ML-KEM-768 + X25519** 后量子混合密钥交换，会话流量已具备抵御“先窃取、后解密”攻击的能力。

如果你希望更彻底一些，还可以顺手检查对称加密算法和认证密钥，或在服务端禁用经典回退以防止降级攻击。

---

**User:**

.ssh/config中的密钥publickey,用进一步提升吗?

---

**Assistant:**

**从抗量子角度看，目前不需要；但从日常安全角度看，取决于你现在用的是哪种密钥类型。**

登录认证用的公钥只证明“此刻是你本人登录”，不存在“先窃取、后解密”的追溯风险。而且你的服务端 `la` 运行的是 OpenSSH 10.0p2，尚未支持后量子混合签名密钥。

---

### 1. 先检查当前使用的是哪种密钥
在本地运行以下命令，查看连接 `la` 时实际生效的公钥算法：

```bash
ssh -v la exit 2>&1 | grep -i "Offering public key"
```
*验证：* 观察输出末尾的算法名称（如 `ED25519`、`RSA` 或 `ECDSA`）。

---

### 2. 按当前密钥类型决定是否升级

| 当前密钥类型 | 是否需要升级 | 建议操作 |
| :--- | :--- | :--- |
| **ED25519**（或 `ed25519-sk` 硬件密钥） | **不需要** | 已是当前最佳实践，继续使用即可。 |
| **RSA (4096位)** | **可选** | 安全性仍足够，但性能与现代性不如 Ed25519，可择机替换。 |
| **RSA (2048位) / ECDSA** | **建议升级** | 建议更换为 `ed25519`（抗侧信道攻击更好、无 NIST 曲线参数争议）。 |

如果决定更换为 Ed25519，用以下命令生成高强度私钥（`-a 100` 增加本地私钥密码的暴力破解成本）：

```bash
ssh-keygen -t ed25519 -a 100 -f ~/.ssh/id_ed25519_la
ssh-copy-id -i ~/.ssh/id_ed25519_la.pub la
```
*验证：* 新开终端测试 `ssh -i ~/.ssh/id_ed25519_la la` 能正常登录后，再从服务器 `~/.ssh/authorized_keys` 中删除旧公钥。

---

### 3. `.ssh/config` 中值得顺手加上的加固项
即使不换密钥，在 `~/.ssh/config` 的 `Host la` 下加上这两行也能直接提升安全性：

```text
Host la
    IdentityFile ~/.ssh/id_ed25519_la
    # 强制只尝试上面指定的密钥，防止客户端把本地所有公钥都发给服务器试探
    IdentitiesOnly yes
    # 仅允许使用 Ed25519 进行公钥认证
    PubkeyAcceptedAlgorithms ssh-ed25519
```
*验证：* 运行 `ssh -v la exit 2>&1 | grep "Offering public key"`，确认只输出了你指定的那一把密钥且成功登录。

---

**User:**

ssh-ed25519

---

**Assistant:**

`ssh-ed25519` 已经是当前最佳实践，**无需更换密钥**。

你现在的组合（**`mlkem768x25519-sha256` 后量子混合密钥交换 + `ssh-ed25519` 身份认证**）在 OpenSSH 10.x 生态下已经处于第一梯队的安全水平。

如果还想顺手做最后两项收尾检查：

1. **在 `~/.ssh/config` 中锁定算法与密钥**（防降级、防试探）：
   ```text
   Host la
       KexAlgorithms mlkem768x25519-sha256
       PubkeyAcceptedAlgorithms ssh-ed25519
       IdentitiesOnly yes
   ```
   *验证：* 运行 `ssh -v la exit 2>&1 | grep -E "kex: algorithm|Offering public key"`，确认仅尝试了 `ssh-ed25519` 且密钥交换为 `mlkem768x25519-sha256`。

2. **确认私钥已设置密码（Passphrase）**：
   如果本地私钥文件目前无密码保护，可以在不重新生成密钥的情况下直接加上密码：
   ```bash
   ssh-keygen -p -f ~/.ssh/你的私钥文件名
   ```
   *验证：* 重新执行 `ssh la` 时会提示输入 passphrase（或通过 macOS 钥匙串自动解锁）。

---

**User:**

ssh -v la exit 2>&1 | grep -E "kex: algorithm|Offering public key"
debug1: kex: algorithm: mlkem768x25519-sha256
debug1: Offering public key: /Users/st/.ssh/dmit ED25519 SHA256:lIOkZlHdcHTTYt1g/rd+u+3xfSIjBvPnnJIvxpnqfkY explicit

---

**Assistant:**

两项验证全部通过，客户端侧的配置已经非常完善：

*   **`mlkem768x25519-sha256`**：已启用 NIST 标准的后量子混合密钥交换。
*   **`ED25519 ... explicit`**：精确只提交了指定的 Ed25519 私钥，没有多余的密钥试探。

如果服务端 `la` 也已经锁定了 `KexAlgorithms` 并禁用了密码登录，这套 SSH 连接的加密与认证配置就已经达到当前 OpenSSH 10.x 的第一梯队水平，日常直接使用即可。

---

**User:**

.ssh/config中,
Host *
     KexAlgorithms mlkem768x25519-sha256
     PubkeyAcceptedAlgorithms ssh-ed25519
     IdentitiesOnly=yes
     PreferredAuthentications=publickey
     ServerAliveCountMax  60
     ServerAliveInterval  30

怎样?

---

**Assistant:**

这套配置的安全标准很高，但直接写在全局 `Host *` 下有 **3 个实际使用中容易踩的坑**，建议微调：

1. **断网后会“假死” 30 分钟**
   `ServerAliveInterval 30` 配合 `ServerAliveCountMax 60`，意味着连续 60 次无响应（`30 × 60 = 1800 秒`）客户端才会主动断开。一旦网络波动或切换 Wi-Fi，终端会卡死半小时。
   *   **建议**：改为 `ServerAliveCountMax 3`（90 秒超时）或 `6`（3 分钟超时），既能防 NAT 断连，又能及时释放卡死的会话。

2. **`Host *` 必须放在 `~/.ssh/config` 的最底部**
   OpenSSH 遵循**“首次匹配生效”**原则。如果 `Host *` 写在文件顶部，以后你需要连接旧版服务器（如 Debian 12 仅支持 `sntrup761x25519-sha512`）或某些代码托管平台时，写在下面的特定 `Host` 块将无法覆盖这里的强制限制。

3. **全局锁死算法与认证的兼容成本**
   *   **`KexAlgorithms`**：如果只连自己的 OpenSSH 9.9+ 服务器完全没问题；如果偶尔要连 OpenSSH 9.0–9.8 的机器，建议补上同样抗量子的 `sntrup761x25519-sha512`。
   *   **`PreferredAuthentications publickey`**：非常安全，但以后新开一台只能用密码首次登录的 VPS 时会直接报错。届时在命令行临时覆盖即可：`ssh -o PreferredAuthentications=password root@ip`。
   *   **格式统一**：`=` 在语法上合法，但建议统一用空格，可读性更好。

---

### 推荐调整后的写法（放在 `~/.ssh/config` 最末尾）

```text
Host *
    KexAlgorithms mlkem768x25519-sha256,sntrup761x25519-sha512
    PubkeyAcceptedAlgorithms ssh-ed25519
    IdentitiesOnly yes
    PreferredAuthentications publickey
    ServerAliveInterval 30
    ServerAliveCountMax 3
```

修改后运行以下命令，确认没有语法报错且最终生效值符合预期：

```bash
ssh -G la | grep -iE "^(kexalgorithms|pubkeyacceptedalgorithms|identitiesonly|preferredauthentications|serveralive)"
```

---

**User:**

ssh -G la | grep -iE "^(kexalgorithms|pubkeyacceptedalgorithms|identitiesonly|preferredauthentications|serveralive)"

identitiesonly yes
serveralivecountmax 3
serveraliveinterval 30
kexalgorithms mlkem768x25519-sha256,sntrup761x25519-sha512
preferredauthentications publickey
pubkeyacceptedalgorithms ssh-ed25519

---

**Assistant:**

所有配置项均已准确生效，没有任何语法或覆盖冲突：

*   **后量子密钥交换**：`mlkem768x25519-sha256` 优先，`sntrup761x25519-sha512` 备选，彻底排除了经典算法降级。
*   **身份认证与防试探**：仅允许 `publickey` 且锁定 `ssh-ed25519`，配合 `identitiesonly yes` 精确提交指定私钥。
*   **保活机制**：每 30 秒探测一次，连续 3 次无响应（90 秒）后自动断开，兼顾防掉线与防卡死。

客户端侧的 SSH 加固至此已经全部完成，正常使用即可。

---

**User:**

这是client的config, server的config用不用进一步加强?

---

**Assistant:**

**值得加强。** 客户端配置只保护你发起的连接，而服务端直接暴露在公网，需要主动防御暴力破解、算法降级和旧版加密试探。

在 Debian 13（OpenSSH 10.0p2）上，最佳实践是将加固配置写入 `/etc/ssh/sshd_config.d/00-hardening.conf`（利用“首次匹配生效”原则优先于默认配置，且系统更新时不会被覆盖）。

> ⚠️ **WARNING: 防止远程锁死**
> 修改服务端配置前，务必**保持当前已登录的 SSH 窗口不要关闭**。所有测试均在新开的终端窗口中进行，确认能正常登录后再退出旧会话。

---

### 1. 确认服务端已存在 Ed25519 主机密钥
在锁定主机密钥算法前，先确认服务器已经有 Ed25519 主机密钥：

```bash
ls -l /etc/ssh/ssh_host_ed25519_key*
```
*验证：* 能看到 `ssh_host_ed25519_key` 和 `.pub` 文件即可。如果不存在，先运行 `sudo ssh-keygen -t ed25519 -f /etc/ssh/ssh_host_ed25519_key -N ""` 生成。

---

### 2. 写入服务端加固配置
在服务器 `la` 上执行以下命令，创建 `00-hardening.conf`：

```bash
sudo tee /etc/ssh/sshd_config.d/00-hardening.conf << 'EOF'
# --- 1. 后量子与强加密套件（防降级） ---
KexAlgorithms mlkem768x25519-sha256,sntrup761x25519-sha512
Ciphers aes256-gcm@openssh.com,chacha20-poly1305@openssh.com
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com
HostKey /etc/ssh/ssh_host_ed25519_key

# --- 2. 身份认证加固 ---
PubkeyAuthentication yes
PubkeyAcceptedAlgorithms ssh-ed25519
PasswordAuthentication no
KbdInteractiveAuthentication no
PermitEmptyPasswords no
# 如果你直接用 root 密钥登录，保持 prohibit-password；若使用普通用户+sudo，改为 no
PermitRootLogin prohibit-password

# --- 3. 缩减攻击面 ---
MaxAuthTries 3
X11Forwarding no
AllowAgentForwarding no
EOF
```
*验证：* 运行 `sudo sshd -t`，无任何输出即表示语法正确。

---

### 3. 重载服务并核对生效参数
```bash
sudo systemctl reload ssh
sudo sshd -T | grep -iE '^(kexalgorithms|ciphers|macs|passwordauthentication|pubkeyacceptedalgorithms|permitrootlogin)'
```
*验证：* 输出的各项参数与上面写入的配置完全一致（特别是 `passwordauthentication no` 和 `kexalgorithms` 仅剩两个后量子算法）。

---

### 4. 在本地新开终端做双项验证
1. **正常登录测试**：新开终端运行 `ssh la`，确认能无障碍登录。
2. **防降级测试**：强制客户端用经典算法连接，确认服务端会直接拒绝：
   ```bash
   ssh -o KexAlgorithms=curve25519-sha256 la
   ```
   *验证：* 报错 `Unable to negotiate with ... no matching key exchange method found` 即说明服务端防降级已生效。

---

**User:**

怎么用 ssh-audit 工具对我的服务器 la 做一次完整的 SSH 安全评分和漏洞检查？

---

**Assistant:**

在 macOS 上可以直接通过 Homebrew 安装 `ssh-audit`，它无需登录服务器，仅通过握手即可完成完整的加密套件检测、CVE 漏洞排查（如 Terrapin 攻击）和加固建议。

按以下 4 步执行检查：

### 1. 在本地安装 `ssh-audit`
```bash
brew install ssh-audit
```
*验证：* 运行 `ssh-audit --version`，能正常输出版本号即安装成功。

---

### 2. 对服务器 `la` 执行完整扫描
`ssh-audit` 不会自动读取 `~/.ssh/config` 里的别名 `la`，需要传入真实 IP/域名和端口。可以用下面这条命令自动从配置中提取并直接开扫：

```bash
ssh-audit $(ssh -G la | awk '/^hostname / {h=$2} /^port / {p=$2} END {print h " -p " p}')
```
*(也可以手动执行 `ssh-audit 你的服务器IP -p 端口号`)*

*验证：* 终端会输出带颜色的检测报告，包含 `(gen)`、`(kex)`、`(key)`、`(enc)`、`(mac)` 和底部的 `(rec)` 建议区。

---

### 3. 解读扫描结果与安全标准
重点看颜色标记和底部的 `(rec)` 区域：

*   **绿色（通过）**：算法安全，符合现代标准。
*   **黄色（`[warn]`）**：存在潜在弱点或非最佳配置。
*   **红色（`[fail]`）**：存在已知漏洞或弱算法，必须移除。

如果你之前已经按 `00-hardening.conf` 完成了服务端加固，理想状态下的报告应当满足：
1.  **`(kex)` 区域**：只显示 `mlkem768x25519-sha256`、`sntrup761x25519-sha512` 以及防 Terrapin 攻击的 `kex-strict-s-v00@openssh.com`（全绿）。
2.  **`(key)` 区域**：只显示 `ssh-ed25519`（全绿）。
3.  **`(enc)` 与 `(mac)` 区域**：全绿，无任何 CBC、SHA1 或弱加密算法。
4.  **`(rec)` 区域**：没有任何红色 `del`（建议删除）项。

---

### 4. 可选：对照官方加固基线打分
如果想用更严格的内置策略（Policy）来校验是否“100% 达标”，可以先查看支持的策略列表，再指定策略进行审计：

```bash
# 查看内置的加固策略名称
ssh-audit -L

# 示例：使用最新版的 Hardened OpenSSH Server 策略进行严格审计
ssh-audit -P "Hardened OpenSSH Server v9.9" $(ssh -G la | awk '/^hostname / {h=$2} /^port / {p=$2} END {print h " -p " p}')
```
*验证：* 报告末尾显示 `Result: passed` 即表示完全通过该基线审计。（如果你想要直观的 **A+ 到 F** 字母评级，也可以直接访问 `sshaudit.com` 网页版输入公网 IP 进行在线评分。）

---

**User:**

# additional info
(nfo) Be aware that, while this target properly supports the strict key exchange method (via the kex-strict-?-v00@openssh.com marker) needed to protect against the Terrapin vulnerability (CVE-2023-48795), all peers must also support this feature as well, otherwise the vulnerability will still be present.  The following algorithms would allow an unpatched peer to create vulnerable SSH channels with this target: chacha20-poly1305@openssh.com.  If any CBC ciphers are in this list, you may remove them while leaving the *-etm@openssh.com MACs in place; these MACs are fine while paired with non-CBC cipher types.
这是黄色的

---

**Assistant:**

这条黄色提示（`(nfo)`）**不是漏洞报错，而是安全提醒**，在你当前的环境下可以放心忽略；如果你追求 `ssh-audit` 100% 全绿无警告，也可以通过删掉一个加密算法直接消除它。

### 为什么会出现这条提示？
*   **背景**：Terrapin 漏洞（CVE-2023-48795）会影响 `chacha20-poly1305@openssh.com` 算法，防御该漏洞需要**客户端和服务端同时支持 `kex-strict`**（OpenSSH 9.6+ 引入）。
*   **你的现状**：你的服务端（OpenSSH 10.0p2）和 macOS 客户端（OpenSSH 10.5p1）**都已经完整支持 `kex-strict`**，所以你自己的连接完全安全。
*   **提示含义**：`ssh-audit` 只是提醒你，如果未来有**未打补丁的老旧客户端**连接这台服务器并协商了 `chacha20-poly1305@openssh.com`，那条连接会存在风险。

---

### 处理方案（二选一）

*   **方案 A：保持现状（完全安全）**
    只要你不打算用 OpenSSH 9.5 及以下的旧客户端连这台服务器，什么都不用改。
*   **方案 B：消除黄色提示，实现 100% 全绿（推荐）**
    `aes256-gcm@openssh.com` 天然不受 Terrapin 漏洞影响，且现代服务器 CPU 和 Apple Silicon 都有 AES 硬件加速，性能通常比 ChaCha20 更好。只需在服务端只保留 `aes256-gcm@openssh.com` 即可：

1. **修改服务端加密套件配置**
   在服务器 `la` 上编辑 `/etc/ssh/sshd_config.d/00-hardening.conf`，将 `Ciphers` 一行改为：
   ```text
   Ciphers aes256-gcm@openssh.com
   ```
   *验证：* 运行 `sudo sshd -t`，无报错输出。

2. **重载服务并核对**
   ```bash
   sudo systemctl reload ssh
   sudo sshd -T | grep -i '^ciphers'
   ```
   *验证：* 输出为 `ciphers aes256-gcm@openssh.com`。

3. **重新运行 `ssh-audit` 复测**
   在本地重新执行扫描：
   ```bash
   ssh-audit $(ssh -G la | awk '/^hostname / {h=$2} /^port / {p=$2} END {print h " -p " p}')
   ```
   *验证：* 刚才的黄色 `# additional info` 提示彻底消失，所有加密项全绿；同时新开终端测试 `ssh la` 确认正常登录。
