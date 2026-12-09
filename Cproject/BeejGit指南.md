# Beej Git 指南

> **Beej's Guide to Git**  
> 作者：Brian "Beej Jorgensen" Hall  
> 版本：v1.2.11（2026年11月15日）

# 前言

大家好，又见面了！作为一名从业界转型到高校的讲师，我确实见过不少学生在 Git 上吃尽了苦头。

这也怪不得他们——Git 看起来是个过于复杂的系统，里面遍布各种坑，什么合并冲突、游离 `HEAD`（detached head）、远程仓库、遴选（cherry-pick）、变基（rebase），还有数不清的鬼知道在干嘛的命令。

这也正好引出了本书的目标：让我们把这一切理清楚，带你从彻底的 Git 新手一路进阶到中级水平！我们会从简单（号称简单）的地方入手，把命令和一点点底层原理揉在一起讲。你会发现，理解 Git 在底层到底干了什么，对于正确使用它至关重要。

而且我**向你保证**，等你读完这本指南的一部分之后，绝对有可能开始真正欣赏 Git，甚至喜欢上用它。

我已经用 Git 很多年了（现在写这本指南的源码用的就是它），我完全可以拍胸脯担保：用久了它就会越来越顺手，到最后甚至会变成你的第二天性。

不过在此之前，先来点例行公事！

## 读者对象

这本指南的初稿原本是放在网上给我曾任教（或者在你读到这句话时我仍在任教）的那所大学的同学们看的，所以很自然，他们就是我最初设想的读者群体。

但我同时也希望，除此之外还有足够多的朋友能从这本指南中有所收获，因此在写作时我采用了更通用的视角，把所有非在校学生也考虑在内。

本指南假设你具备基本的 POSIX shell（如 Bash、Zsh 等）使用技能，也就是说：

- 你知道 `cd`、`ls`、`mkdir`、`cp` 等基本命令。
- 你会自己安装软件。

本书同时假设你身处类 Unix 环境，例如 Linux、BSD、Unix、macOS、WSL 等，并使用 POSIX shell。你的环境离这越远（比如 PowerShell、Commodore 64），需要自己手动“翻译”的内容就越多。

Windows 自然是这里最让人头疼的一环。好在 Git for Windows 自带了一个名为 Git Bash 的 Bash shell 变体。你也可以安装 WSL[^1]，在 Windows 电脑上跑起一个 Linux 环境。我极力向极客型玩家推荐这个方案，因为类 Unix 系统对极客来说简直酷毙了——顺便一提，我也强烈建议各位都变成极客型玩家。

## 官方主页

本文档的官方主页（目前）位于 `https://beej.us/guide/bggit/`[^2]。

## 邮件政策

我通常很乐意通过邮件解答问题，欢迎随时写信给我，但我不能保证每封必回。我平时生活挺忙的，有时候实在抽不出空回答你的问题。遇到那种情况，我通常会直接删掉邮件。这绝不是针对你个人；只是我实在腾不出时间给出你所需要的详尽答复。

一般来说，问题越复杂，我回复的可能性就越低。如果你在发邮件前能把问题缩小范围，并附上所有相关信息（比如操作系统平台、编译器、你遇到的报错信息，以及你认为有助于我排查问题的任何其他细节），收到回复的几率就会大得多。

如果你没收到回复，不妨再自己折腾一会儿、试着找找答案；如果还是百思不得其解，那就带着你新查到的信息再给我写信，希望这些线索足以让我帮上忙。

好啦，数落完该怎么写信、不该怎么写信之后，我还是想说一句：我**由衷地**感谢多年来大家对这本指南的赞誉。这真是莫大的鼓舞，听说它派上了好用途，我心里也乐开了花！`:-)` 谢谢大家！

## 镜像站

非常欢迎你镜像本站，无论是公开还是私有都行。如果你搭建了公开镜像，并希望我在主页上放上它的链接，请发邮件告诉我：`beej@beej.us`。

## 致译者

如果你想把本指南翻译成其他语言，请写信给 `beej@beej.us`，我会在主页上链接到你的译本。你完全可以在译本中附上自己的署名和联系方式。

请留意下方“版权与分发”一节中的许可限制。

## 版权与分发

《Beej's Guide to Git》版权所有 © 2024 Brian “Beej Jorgensen” Hall。

除下文针对源代码和翻译所作的特定例外说明外，本作品依据知识共享“署名-非商业性使用-禁止演绎 3.0”许可协议（Creative Commons Attribution-Noncommercial-No Derivative Works 3.0 License）发布。欲查看本许可协议副本，请访问 `https://creativecommons.org/licenses/by-nc-nd/3.0/`，或致信 Creative Commons, 171 Second Street, Suite 300, San Francisco, California, 94105, USA。

针对许可协议中“禁止演绎”条款的一项特定例外如下：本指南可自由翻译为任何语言，前提是翻译准确无误，且全文完整重印。译本须遵循与原版指南相同的许可限制。译本中也可以包含译者的姓名及联系方式。

本文档中展示的编程源代码特此赠予公共领域，完全不受任何许可限制。

我们衷心鼓励教育工作者向学生推荐或提供本指南的副本。

欲了解更多信息，请联系 `beej@beej.us`。

## 致谢

写这类指南最难的事情莫过于：

- 把知识点学到足够透彻，才能讲给别人听
- 琢磨出最清晰易懂的讲解方式——这简直是个没完没了的迭代过程
- 把自己摆在所谓**权威**的位置上，而其实我不过是个和大家一样、努力把这一切弄明白的普通人
- 在无数其他事情分散注意力的情况下依然坚持写下去

一路走来有很多人帮了我大忙，我要感谢所有让这本书得以面世的人：

- 互联网上所有愿意以各种形式分享知识的人。正是教学知识的自由共享，才让互联网成为如此美好的地方。
- 所有提交过勘误和拉取请求（pull request）的朋友，大到指出容易误导的说明，小到纠正拼写错误。

谢谢大家！♥

# Git 基础

欢迎来到《Beej's Guide to Git》！

本指南有两个目标，不分先后：

1. 帮助你熟悉 Git 在命令行下的语法。
1. 帮助你建立一套心智模型，理解 Git 是如何存储信息的。

我认为第二个目标对于哪怕只是稍微熟练地使用 Git 都至关重要，所以我才会花这么多篇幅来聊它。没错，你完全可以靠一张常用 Git 命令速查表混过去，但如果你想毫无畏惧地把这个工具的威力发挥到极致，就非得了解它的内部机制不可！

是的，Git 很复杂，里面的门道多得很。但就像许多复杂工具一样，只要你肯花时间把它用熟，就能从中挖掘出巨大的能量。

## 什么是 Git？

Git 是一种**源代码控制系统**（source code control system），也叫**版本控制系统**（version control system）。

听明白了吗？好吧，没太懂？那咱们再深入聊聊！

Git 的主要工作，就是为某个特定目录树下所有源代码的当前状态保存一份**快照**（snapshot）日志。所谓快照，就是所有被跟踪文件在某一特定时刻的当前状态。如果你想看看上周三你的源代码长什么样，完全可以穿越回那个时间点瞧一瞧。

它的核心思路是这样的：你先做一些修改（比如实现某个功能），等这个功能准备就绪后，就把这些修改**提交**（commit）到**源代码仓库**（source code repo，即 repository）里。这样既把修改保存到了仓库中，也让其他协作者能看到你的成果。

要是哪天你改了不该改的东西，或者想看看过去某些功能是怎么实现的，你随时都可以检出之前的某次提交来看看。

Git 会保留你曾经做过的全部提交历史。只要没人干什么违法乱纪的破坏勾当，这一点绝对能让你大松一口气：就算你一不小心删了一大堆代码，也能翻出之前的提交把它们全都找回来。

还不止这些！我们后面会看到，Git 既能当作绝佳的远程备份机制，在团队协作开发同一个代码库时更是如鱼得水。

### 术语定义

- **源代码控制系统 / 版本控制系统**（Source Code Control System / Version Control System）：用于管理软件项目变更的软件，这类项目可能包含成千上万个由成百上千名开发者共同编辑的源文件。Git 就是一种源代码控制系统，此外还有很多其他同类工具。
- **提交**（Commit）：在源代码控制系统中记录所有源文件内容快照的一个明确时间点。在绝大多数情况下，提交时代码处于可正常工作的状态；换句话说，提交在某种程度上就像一枚合格印章，表明仓库在这个状态下是可以正常运行的——哪怕整个功能还没彻底完工。

  提交示例可能像这样：

  - “Add feature X to the codebase”（向代码库添加功能 X）
  - “Fix bug Y”（修复 bug Y）
  - “Merge other contributor's changes into the codebase”（将其他贡献者的修改合并到代码库）
  - “Partially complete the Spanish translation”（完成部分西班牙语翻译）

- **仓库 / 源代码仓库**（Repo / Source Code Repository）：源代码控制系统中用来存放特定软件项目的地方。通常每个项目都有自己独立的仓库。例如，你可能会“创建一个 Git 仓库”来存放你正在开发的新项目。

  仓库有时存放在你本地电脑上，有时则存放在其他远程计算机上。

## 什么是 GitHub？

GitHub[^3] **不是** Git。

## 什么是 GitHub？

哦，还想听更多？

GitHub 是一个网站，它为 Git 的许多功能提供了一个前端界面，同时也提供了一些 GitHub 独有的附加功能。

它还为你的仓库提供远程存储空间，起到了备份的作用。

核心要点：GitHub 是 Git 的一个网页版前端（具体来说，它操作的是存放在 GitHub 上的那份仓库副本——关于这点，稍后详述）。

> **那 GitLab 和 Gitea 呢？** GitLab[^4] 是 GitHub 的竞争对手。Gitea[^5] 也是一个开源竞争对手，能让你在自己的服务器上搭一个类似 GitHub 的前端。不过这些信息眼下并不急着了解。

不管你在 GitHub 上有哪些仓库，你都会在本地系统上保存这些仓库的副本（称为**克隆副本**，clone）以便开展工作。在常见的工作流中，你会定期把本地的克隆副本与 GitHub 同步。

> **你其实并不需要 GitHub。** 虽然你可能经常用到 GitHub，但并没有哪条法律规定你非用不可。就算完全断网，你照样可以在本地系统上随心所欲地创建和销毁仓库。等你对基础知识更熟悉之后，可以看看“附录：搭建练习场”了解更多内容。

## 最基本的 Git 工作流

有一个超级常见的工作流，你会一遍又一遍地用到它：

1. **克隆**（clone）一个**远程**仓库。这个远程仓库通常在 GitHub 上，但并非必须如此。
1. 在你的**工作树**（working tree，也就是你电脑上存放项目文件的地方）中做一些本地修改。
1. 将这些修改添加到**暂存区**（stage，也称为**索引**，index）。
1. **提交**（commit）这些修改。
1. 将你的提交**推送**（push）回远程仓库。
1. 回到第 2 步。

这并不是唯一的工作流；还有其他一些工作流也同样常见。

### 术语定义

- **克隆（动词）**（Clone）：在本地制作一份远程仓库的副本。
- **克隆副本（名词）**（Clone）：远程仓库在本地的一份副本。
- **远程 / 远程仓库**（Remote）：在 Git 中，指位于其他位置的仓库克隆副本。
- **工作树**（Working Tree）：你进入其中去编辑和修改项目文件的目录。它是在你执行克隆时创建的。
- **暂存区**（Stage）：在 Git 中，用来在提交前暂放文件副本的地方。提交操作会包含你放进暂存区的所有已修改文件，而不会包含那些你没有放进暂存区的已修改文件。
- **索引**（Index）：暂存区的一个不太常用的别名。

## 什么是克隆？

先讲点背景故事。

Git 被称为**分布式版本控制系统**（distributed version control system）。这意味着，与许多其他版本控制系统不同，它没有一个单一的数据中心权威。（尽管 Git 用户在松散意义上经常把 GitHub 这样的网站当成中心来用。）

取而代之的是，Git 拥有仓库的**克隆副本**（clones）。每一个克隆副本都是完整、独立的，包含了该仓库的全部提交历史。任何一份克隆副本都可以从其他任意一份克隆副本重建出来，没有哪一份比其他的更“高人一等”。

回头看看上面的“最基本的 Git 工作流”，我们发现第 1 步就是克隆一个已有的仓库。

如果你是从 GitHub 上克隆，意思就是把 GitHub 上已有的整个仓库原封不动地拷贝一份到本地。

克隆通常是一次性的操作（当然，只要你愿意，想克隆多少份都行）。

### 术语定义

- **分布式版本控制系统**（Distributed Version Control System）：一种没有单一数据中心权威、存在多个仓库克隆副本的版本控制系统（VCS）。

  这意味着当你克隆一个仓库之后，就有了两个仓库：一个在远程，一个在你本地电脑上。

  这两个克隆副本彼此完全独立，你在本地仓库所做的修改不会自动反映到远程克隆副本中——除非你明确让它们进行交互。

## 克隆副本之间如何交互？

克隆完成后，你通常会用到两个主要操作：

- **推送**（Push）：把你的本地提交上传到远程仓库。
- **拉取**（Pull）：把远程提交下载到你的本地仓库。

在幕后，这里其实还发生着一个叫做**合并**（merge）的过程，不过我们后面再细讲。

在你推送之前，你的本地修改在远程仓库上是看不到的。

在你拉取之前，远程仓库上的修改在你的本地仓库里也是看不到的。

## Git 实战用法

咱们把上面讲的这些都付诸实践吧。本节假设你已经安装了命令行版 Git 工具，同时也默认你正在使用 Bash 或 Zsh 之类的 Unix shell。

> **这些 shell 去哪儿找？** Linux/BSD/Unix 和 Mac 用户天生就自带这些 shell。耶！
>
>
>   给 Windows 用户的建议是：通过 WSL[^6] 安装并运行 Ubuntu，获得一个虚拟 Linux 环境。或者，如果你暂时不想跳进那个兔子洞，直接运行 Git Bash（随 Git 一同附带）也行。

在这个例子里，我们假设 GitHub 上已经有一个现成的仓库等着我们去克隆。

回顾一下前面“最基本的 Git 工作流”中的步骤：

1. **克隆**一个**远程**仓库。这个远程仓库通常在 GitHub 上，但并非必须如此。
1. 做一些本地修改。
1. 将这些修改添加到**暂存区**。
1. **提交**这些修改。
1. 将你的提交**推送**回远程仓库。
1. 回到第 2 步。

### 第 0 步：一次性初始化设置

“等等！你刚才可没说还有第 0 步啊！”

没错，在开始使用 Git 之前，有一次性的准备工作：你应该告诉 Git 你的名字和电子邮箱地址。这些信息会被附加到你向仓库提交的每一次提交记录上。

你以后随时可以修改它们，甚至可以针对不同仓库单独设置。不过眼下我们先全局配置好，免得待会儿提交时 Git 抱怨个不停。

这件事只需要做一次，以后就再也不用管了（除非你想改）。

在命令行中输入下面两条命令，并填入你自己的信息。

> 在本指南中，需要你在 shell 提示符下输入的内容前面都会带一个 `$`。别把 `$` 也敲进去；只输入它后面的内容就行。你实际的 shell 提示符可能是 `%`、`$` 或别的符号，但我们这里统一用 `$` 来表示。

```text
$ git config set --global user.name "Your Name"
$ git config set --global user.email "your-email@example.com"
```

如果以后需要修改它们，重新运行这两条命令即可。

> **如果上面这两条命令报错了**，那你用的可能是较旧版本的 Git。请去掉 `set` 这个词再试一次。或者更好的办法是，看看能不能升级到更新版本的 Git。

最后，我们来设置默认分支名称。现在解释这是什么意思还为时过早，但我们先运行这条命令，把默认分支名设为 `main`。这样以后你创建仓库时，Git 就不会啰嗦报错了。

```text
$ git config set --global init.defaultBranch main
```

> **有些仓库用 `master` 而不是 `main` 作为默认分支名。** 其实这完全是个随意的选择，仓库创建者想叫什么都行。Git 自己就提示过：“除了 'master' 之外，常用的名称还有 'main'、'trunk' 和 'development'。”
>
>
>   我建议用 `main` 是出于多方面原因，其中很重要的一点就是 GitHub 用的就是它，不过最终还是由你决定。在本指南中我将统一使用 `main`。

### 第 1 步：克隆已有仓库

咱们来克隆一个仓库吧！下面这个示例仓库你是真的可以直接拿来练手的。放心——就算（也正因为）你不是它的所有者，你也不可能把远程仓库搞砸。

> **就像我们前面说过的，这并不是唯一的工作流。** 有时候大家会先创建一个本地仓库，做几次提交，然后再创建远程仓库并把这些提交推送上去。但在本例中，我们先假设远程仓库已经存在，不过这并非硬性要求。

切换到你想放置克隆副本的目录下。下面这条命令会在那里新建一个子目录，用来存放所有的仓库文件。

（在示例中，任何以 `$` 开头的行都代表 shell 提示符，表示这是输入而非输出。不要输入 `$`，只输入它后面的部分。）

```text
$ git clone https://github.com/beejjorgensen/git-example-repo.git
```

你应该会看到类似下面这样的输出：

```text
Cloning into 'git-example-repo'...
remote: Enumerating objects: 10, done.
remote: Counting objects: 100% (10/10), done.
remote: Compressing objects: 8/8 (100%), done.
remote: Total 10 (delta 2), reused 9 (delta 1), pack-reused 0
remote: (from 0)
Receiving objects: 100% (10/10), done.
Resolving deltas: 100% (2/2), done.
```

恭喜！你已经拥有了这个仓库的一份克隆副本。咱们进去瞄一眼：

```text
$ cd git-example-repo
$ ls -la
```

我们能看到好几个文件：

```text
total 16
drwxr-xr-x    5 beej  staff   160 Jan 18 13:35 .
drwxr-xr-x  106 beej  staff  3392 Jan 18 13:35 ..
drwxr-xr-x   12 beej  staff   384 Jan 18 13:35 .git
-rw-r--r--    1 beej  staff   162 Jan 18 13:35 README.md
-rwxr-xr-x    1 beej  staff    75 Jan 18 13:35 hello.py
```

这个仓库里有两个文件：`README.md` 和 `hello.py`。

> **`.git` 目录具有特殊含义**：Git 把它所有的元数据和提交记录都保存在这个目录里。你可以进去看看，但没必要这么做。就算进去看了，也千万别改动里面的任何东西。让一个普通目录成为 Git 仓库的唯一条件，就是里面包含一个有效的 `.git` 目录。

咱们来问问 Git，它觉得本地仓库现在是什么状态：

```text
$ git status
```

它会给出：

```text
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
```

出乎意料的是，这短短几行里藏着不少信息。

我们还没讲到分支，但这里告诉我们当前正处在 `main` 分支上。目前知道这就够了。

它还告诉我们，这个分支与一个叫做 `origin/main` 的分支保持同步。Git 里的分支其实就是指向某次提交的一个引用，就像贴在那个提交上的一张便利贴。（还记得吧，提交就是代码仓库在某一时刻的快照。）

我们现在还不想一头扎进分支的细枝末节里，但请先忍耐我讲完下面这两段话。

`origin` 是我们最初克隆来源的那个远程仓库的别名，因此 `origin/main` 对应的就是“你最初克隆的那个仓库上的 `main` 分支”[^7]。

这里有一件很重要的事需要注意：**有两个** `main` 分支。一个是你本地仓库上的 `main` 分支，另一个是远程（`origin`）仓库上对应的 `main` 分支[^8]。

还记得克隆副本之间是相互独立的吗？也就是说，你在一个克隆副本上做的修改，不会自动出现在另一个副本上。这就是一个明证。你可以在本地的 `main` 分支上做修改，而这些修改不会影响远程的 `main` 分支。（至少在你把它们推送上去之前不会！）

最后，它还提到我们与 `origin` 上最新版本的 `main`（据我们所知）保持同步，并且因为没有本地修改，所以没有什么可提交的。我们现在虽然还不完全明白这些话背后的全部含义，但听起来都像是好消息就对了。

### 第 2 步：进行一些本地修改

咱们来编辑一个文件，做点改动。

> **再说一次，别担心会搞砸远程仓库**——你根本没有那个权限。从 Git 的角度来看，你的安全是有绝对保障的。

如果你用的是 VS Code，可以在当前目录下这样启动它：

```text
$ code .
```

否则，用你最喜欢的编辑器打开代码——承认吧，那就是 Vim[^9]。

咱们来改一下 `hello.py`：

它原本是这样的：

```c
#!/usr/bin/env python

print("Hello, world!")
print("This is my program!")
```

咱们加上一行，让它变成这样：

```c
#!/usr/bin/env python

print("Hello, world!")
print("This is my program!")
print("And this is my modification!")
```

然后保存这个文件。

现在咱们再来问问 Git，当前状态如何。

```text
$ git status
On branch main
Your branch is up to date with 'origin/main'.

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working
  directory)
        modified:   hello.py

no changes added to commit (use "git add" and/or "git commit -a")
```

这告诉了我们几件重要的事。

首先，Git 检测到我们修改了一个文件，正是 `hello.py`，确实如此。

但它同时也说 `no changes added to commit`（也就是“没有什么可以用来提交的改动”）。这是什么意思？

意思是说，我们还没有把任何已修改的文件添加到**暂存区**。还记得吗？暂存区就是我们用来放置“希望包含在下一次提交里的文件”的地方。咱们这就来试试。

#### 第 2.1 步：查看你的修改

我们先稍微岔开一会儿，简单介绍一个可选的新工具：`git diff`（“difference”的缩写，不过我们还是直接念作“diff”）。

如果你修改了一些文件，想回顾一下自己到底改了哪些地方，就可以运行这条命令来查看。不过先打个预防针：它的输出显得……相当深奥。

咱们试一下。

```text
$ git diff
diff --git a/hello.py b/hello.py
index 9db78d2..1187d32 100755
--- a/hello.py
+++ b/hello.py
@@ -2,3 +2,4 @@

 print("Hello, world!")
 print("This is my program!")
+print("And this is my modification!")
```

这到底是什么黑魔法？如果你运气好，终端已经帮你上了色：（按惯例）新增的行是绿色的，删除的行是红色的。

目前只需要留意两件事：

1. 文件名。我们看到这次修改针对的是 `hello.py`。
1. 开头带有 `+` 号的那一行。这表示这是一行新增的内容。

如果一行开头带 `-` 号，则表示该行被删除了。而被修改的行通常会显示为“旧行被删除，同时新增了一行”。

最后，如果你想查看那些已经添加到暂存区里的改动（也就是下一步要做的事），可以运行 `git diff --staged`。

我们后面还会更深入地探讨 `diff`，但因为它太实用了，我想在这里先把它介绍给你。

### 第 3 步：将修改添加到暂存区

上面那条 `git status` 信息其实一直在努力帮我们。它说：

```text
no changes added to commit (use "git add" and/or "git commit -a")
```

它在提示我们，`git add` 可以把东西添加到暂存区——事实确实如此。

现在，作为开发者的我们知道自己修改了 `hello.py`，并且想要创建一个反映该文件变动的提交。所以我们得先把它加到暂存区里，才能进行提交。

用 `git add` 来操作：

```text
$ git add hello.py
$ git status
On branch main
Your branch is up to date with 'origin/main'.

Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   hello.py
```

现在提示从“Changes not staged for commit”（尚未暂存以备提交的变更）变成了“Changes to be committed”（要提交的变更），说明我们已经成功把 `hello.py` 复制到暂存区里了！

> **这里还有一条很贴心的提示，教你如何把文件移出暂存区（unstage）。** 假设你手滑把文件加进了暂存区，后来改了主意，不想把它放进这次提交了。你可以运行
>
>
>   ```text
>   $ git restore --staged hello.py
>   ```
>
>
>   这样就能把它变回“Changes not staged for commit”状态。

### 第 4 步：提交这些修改

既然暂存区里已经有了文件副本，我们就可以进行提交了。别忘了，提交其实就是结合暂存区里的已修改文件，为当前仓库状态拍下的一张快照。不在暂存区里的已修改文件不会被包含进快照，而未修改的文件则会自动包含在快照中。

简而言之，提交快照会包含 Git 当前跟踪的所有未修改文件，**再加上**暂存区里的已修改文件。（`git status` 之所以不把所有未修改的文件都列出来，是因为那样输出会毫无用处。）

动手吧：

```text
$ git commit -m "Add another print line"
[main 0e1ad42] Add another print line
 1 file changed, 1 insertion(+)
```

> **`-m` 选项允许你指定一条提交信息（commit message）。** 如果不加 `-m`，系统就会把你弹进一个文本编辑器（很可能是 Nano 或 Vim）里让你编辑提交信息。如果你不熟悉这些编辑器，请参阅“附录：如何退出编辑器”获取帮助。
>
>
>   **如果你确实进了编辑器，请记住：提交信息中所有以 `#` 开头的行都是注释**，在提交时会被忽略。虽然“提交信息本身就是对提交的注释，而你还能在注释里再写被注释掉的行”听起来有点怪，但规矩又不是我定的！

这可是个好消息！咱们再查一下状态：

```text
$ git status
On branch main
Your branch is ahead of 'origin/main' by 1 commit.
  (use "git push" to publish your local commits)

nothing to commit, working tree clean
```

“Nothing to commit, working tree clean”（无文件要提交，干净的工作树）意味着我们在当前分支上没有任何未提交的本地修改。

> **原来这里还有个可选的快捷方式。** 如果你修改了一个文件，可以直接在命令行里指名道姓地提交它（无需先添加到暂存区！）。
>
>
>   假设你修改了 `foo.txt` 但没有 `git add` 它，你可以这样：
>
>
>   ```text
>   $ git commit -m "jerbify the flurblux" foo.txt
>   ```
>
>
>   这样就会直接完成提交，绕过整个“先加到暂存区”的步骤。但你只能对仓库已经知晓的文件（也就是非“未跟踪”文件）用这招。
>
>
>   你也可以在这里指定多个文件或整个目录。另外，这不会影响已经在暂存区里的文件。

不过你看！状态信息说我们“ahead of 'origin/main' by 1 commit”（领先 `origin/main` 1 个提交）！这意味着我们本地 `main` 分支的提交历史中，多出了一个远程 `main` 分支的提交历史里还没有的提交。

这也合情合理——远程仓库是一份独立的克隆副本，除非我们明确尝试把它们同步起来，否则它和我们的本地仓库是互不相干的。它可不会凭空感应到我们在本地仓库里做了修改。

而且 Git 很贴心地告诉我们：如果想更新远程仓库、让它也拥有我们的修改，就运行 `git push`。

那咱们就试试吧！把本地修改推送到远程仓库。

### 第 5 步：将修改推送到远程仓库

咱们把本地修改推送到远程仓库：

```text
$ git push
```

结果输出了：

```text
Username for 'https://github.com':
```

哎呀——麻烦来了。咱们试着输入凭据看看：

```text
Username for 'https://github.com': my_username
Password for 'https://beejjorgensen@github.com': [my_password]
remote: Support for password authentication was removed on August
  13, 2021.
remote: Please see https://docs.github.com/en/get-started/getting-
  started-with-git/about-remote-repositories#cloning-with-
  https-urls for information on currently recommended modes
  of authentication.
fatal: Authentication failed for 'https://github.com/beejjorgensen/
  git-example-repo.git/'
```

好吧，这简直是全方位翻车。很大程度上是因为你不是这个仓库的所有者，没有写入权限。而且值得注意的是，密码认证支持似乎早在 2021 年就被移除了——据我上次确认，2021 年已经是过去式了。

那咱们该怎么办呢？首先，我们应该成为所克隆的 GitHub 仓库的所有者，这样就能解决一部分权限问题。其次，我们得找一种不用明文密码的方式向 GitHub 进行身份认证。

咱们在下一章就来试试。

# GitHub：如何使用它

之前我们说过，GitHub（微软拥有并运营的一个专有 Git 网页前端）并不是 Git，这是千真万确的。同样千真万确的是，你完全可以一辈子不碰 GitHub 而照样用 Git。

话虽如此，大家用 GitHub 实在是**太普遍**了，所以我们将在这一章把它配置好。

在这里，我们会创建一个新的 GitHub 账号，并看看身份认证是如何运作的。这涉及一些一次性设置。

如果你已经有 GitHub 账号了，可以跳过那一节。

如果你已经用 GitHub CLI 或 SSH 密钥配好了身份认证，也可以跳过那一节。

如果你根本不需要用 GitHub，直接跳过整章都没问题！

## 注册 GitHub 账号

前往 GitHub[^10]，点击 `Sign Up`（注册），然后按照提示操作即可。

最后你会来到主页仪表盘界面。

## 在 GitHub 上创建新仓库

这一步会在 GitHub 上创建一个归你所有的仓库。它不会创建本地仓库——本地仓库需要你随后克隆下来，我们稍后会做这件事。

在 GitHub 仪表盘左侧有一个绿色的 `New` 按钮。

另外，页面右上方偏中的位置还有一个 `+` 下拉菜单，里面有“New Repository”（新建仓库）选项。随便点哪一个都行。

在接下来的页面上：

1. 输入“Repository name”（仓库名称），只要和你已有的仓库不重名，叫什么都行。这个例子里我们就用 `test-repo`。
1. 勾选“Add a README file”（添加 README 文件）复选框。

  （以后，你可能已经有了一个现成的本地仓库准备推送到这个新仓库。如果遇到那种情况，**不要**勾选此项，否则会阻止推送。）

1. 点击底部的 `Create repository`（创建仓库）。

大功告成。

## 身份认证

在开始克隆之前，咱们先聊聊身份认证。在上一章简介里，我们已经看到用户名/密码登录方式被禁用了，所以得另寻他法。

这里有几个选项：

- 使用一个名为 GitHub CLI 的工具
- 使用 SSH 密钥
- 使用个人访问令牌（Personal Authentication Tokens）

GitHub CLI 可能更省事，SSH 密钥则极客范儿十足。我也是最近才知道还能用个人访问令牌来做认证，所以对那种方式不太好发表太多评论。

我个人用的是 SSH 密钥。不过其他人……未必。全看你自己喜欢。

如果你已经配好了 GitHub 身份认证，跳过这几节就行。

否则，从中挑一种（比如 SSH）来用吧。

### GitHub CLI

这是 GitHub 的命令行界面工具。它能干不少事，其中之一就是提供身份认证助手，让你能够顺利执行向远程仓库推送之类的操作。

访问 GitHub CLI 主页[^11] 并按照安装说明操作。如果你使用的是 WSL、Linux 或其他 Unix 变体，请参阅他们的其他平台安装说明[^12]。

安装完成后，你应该能运行 `gh --version` 并看到类似下面这样的版本信息：

```text
$ gh --version
gh version 2.42.1 (2024-01-15)
https://github.com/cli/cli/releases/tag/v2.42.1
```

接着你需要运行下面两条命令：

```text
$ gh auth login
$ gh auth setup-git
```

第一条命令（`login`）会带你走完登录流程。如果你以后退出登录了，就需要重新跑一遍。

过程中它会问你想用 SSH 还是 HTTP。如果你已经配好了 SSH 密钥，我推荐选 SSH；如果没有，问到时就选“HTTP”。两者的主要区别在于：使用 HTTP 时，登录凭据是以未加密形式存储的，而使用 SSH 时，你可以用密码短语（passphrase）来保护它们。关于如何配置 SSH 密钥，请看下文。

当它询问登录方式时，用网页浏览器登录是最省心的。

第二条命令（`setup-git`）是一次性的，它只是往你的全局配置里添加一些辅助身份认证的设置。

### SSH 密钥

如果你不想安装和使用 GitHub CLI，可以改用这种方法。它稍微繁琐一点，但极客含金量更高。我自己用的就是这套方案。

如果你已经有一对 SSH 密钥，可以跳过生成密钥的步骤。怎么知道自己有没有？运行 `ls ~/.ssh`，如果看到类似 `id_rsa.pub` 或 `id_ed25519.pub` 的文件，就说明有了。

要生成一对新密钥，运行以下命令：

```text
$ ssh-keygen -t ed25519 -C youremail@example.com
```

（`-C` 用于给密钥设置一条“注释”。内容随便填，但通常习惯填邮箱地址。）

接下来会弹出一连串提示，全部直接按回车（ENTER）就行。

> **最佳实践是为这把密钥设置一个密码**，否则任何能拿到你私钥的人都能冒充你，访问你的 GitHub 账号以及任何其他配置了该密钥的账号。但每次使用密钥（也就是每次在命令行里和 GitHub 打交道）都敲一遍密码又实在太麻烦，所以大家会用一种叫**密钥代理**（key agent）的工具，把密码暂时记住一段时间。
>
>
>   如果你的密钥不设密码，那你就得指望没人能偷走存放在你电脑上的那份私钥。如果你对自家电脑的安全性很有信心，那确实可以不设密码。你觉得自己运气够好吗？
>
>
>   配置密钥代理超出了本文档的范围，而且作者本人也不确定它在 WSL 里到底怎么运作。GitHub 对此有官方文档[^13]。
>
>
>   在这个演示里，我们就先把密码留空。要是以后改变主意，随时可以重新生成一把带密码的新密钥。

总之，一路敲回车后，你会看到类似下面的输出：

```text
Generating public/private ed25519 key pair.
Enter file in which to save the key (/home/user/.ssh/id_ed25519):
Enter passphrase (empty for no passphrase):
Enter same passphrase again:
Your identification has been saved in id_ed25519
Your public key has been saved in id_ed25519.pub
The key fingerprint is:
SHA256:/lrT43BQBRPJpUXxpTBFInhdtZSQjQwxU4USwt5c0Lw user@locahost
The key's randomart image is:
+--[ED25519 256]--+
|        .o.X^%^=+|
|        ..oo*^.=o|
|        ..o = o..|
|         . + E   |
|        S .      |
|           . o   |
|          . + +  |
|           o = . |
|          ... .  |
+----[SHA256]-----+
```

> **如果你给密钥选了默认名以外的其他文件名**，就需要做一些额外配置才能让它配合 GitHub 工作[^14]。

> **那个满是怪异字符的 randomart（随机艺术图）是什么玩意儿？** 它是这把密钥的视觉化表示。你可以通过配置让 SSH 每次登录时都显示这张图，用意在于：如果哪天你发现图案变样了，就说明安全性可能出了问题。不过我怀疑绝大多数人在密钥生成之后，就再也没正眼瞧过它一眼。

现在如果你输入 `ls ~/.ssh`，应该会看到类似这样的内容：

```text
id_ed25519  id_ed25519.pub
```

第一个文件是你的**私钥**（private key）。绝对不要把它分享给任何人，你甚至根本没理由去复制它。

第二个文件是你的**公钥**（public key）。它可以放心地分享给任何人，待会儿我们就把它交给 GitHub，好让你能凭它登录。

> **如果在接下来的小节里遇到麻烦**，试着运行这两条命令：
>
>
>   ```text
>   $ chmod 700 ~/.ssh
>   $ chmod 600 ~/.ssh/*
>   ```
>
>
>   这只需要做一次；如果这些文件的权限没锁紧，SSH 有时候会比较挑剔。

现在，为了让它生效，你得告诉 GitHub 你的公钥是什么。

首先，把你的公钥复制到剪贴板里。**务必确认你取的是带 `.pub` 扩展名的那个文件！**

```text
$ cat ~/.ssh/id_ed25519.pub
```

你应该会看到类似这样的一行：

```text
ssh-ed25519 AAAC3N[a bunch of letters]V+znpoO youremail@example.com
```

把整行内容都复制到剪贴板，稍后粘贴用。

现在前往 GitHub，点击右上角的头像图标。

选择“Settings”（设置）。

然后在左侧选择“SSH and GPG keys”（SSH 和 GPG 密钥）。

点击“New SSH Key”（新建 SSH 密钥）。

在 Title（标题）栏填一个方便辨认的名字，比如“My laptop key”。

Key type（密钥类型）选择“Authentication Key”（认证密钥）。

然后把刚才复制的公钥粘贴到“Key”框里。

点击“Add SSH key”（添加 SSH 密钥）。

待会儿克隆 URL 时我们会用到 SSH，记住这一点。

### 使用个人访问令牌

还记得上一章我们在命令行里尝试克隆一个 HTTPS 仓库 URL 时，系统提示输入用户名和密码、结果却行不通吗？

好消息是，在这种情况下我们可以自己生成真正**能用**的新密码。它们叫做**个人访问令牌**（personal access tokens）。

GitHub 对此有大量文档[^15]，不过核心意思很简单：你要创建一个代表特定访问权限的**令牌**（token），比如“能够读写我的仓库”，然后在命令行提示输入密码时用它来代替密码。

于是，上次那个失败的例子就会变成这样：

```text
Username for 'https://github.com': [MY USERNAME]
Password for 'https://beejjorgensen@github.com': [MY TOKEN]
```

换句话说：

1. 生成一个令牌。
1. 把该令牌当作密码使用。

你的电脑可能会自动保存这些凭据，省得你每次都输；也可能不会。

个人访问令牌能带给你的主要好处之一，就是细粒度的访问控制。你可以把权限限制为只读，或者仅限某些特定仓库，等等。

此外，你也可以把令牌用于 GitHub CLI 认证，只需通过标准输入把它喂进去即可。假设你把令牌保存在了一个名为 `mytoken.txt` 的文件里，就可以这样用 GitHub CLI 完成认证：

```text
$ gh auth login --with-token < mytoken.txt
```

和 SSH 密钥一样，如果某台使用特定访问令牌的笔记本电脑丢了，你只需在 GitHub 网页界面上注销该令牌，坏人就没法用它了。

## 在本地克隆该仓库

我们需要先找到仓库的 URL，才能把它克隆下来。

点击右上角你的头像图标，再点“My Repositories”（我的仓库），你就能看到一个列出你所有仓库的页面。目前里面可能就只有你刚建的 `test-repo` 仓库。点击它的名字。

接着你就会进入该仓库的主页。在这里你可以浏览文件、做各种操作，但我们真正想要的是获取克隆 URL。

点击那个大大的蓝色“Code”按钮。

接下来的操作取决于你使用的是 GitHub CLI 还是 SSH 密钥。

### 使用 GitHub CLI 从 GitHub 克隆

你有两个选择。

- **选项 1**：前面用 `gh auth login` 认证时，我说过要记住你选的是 HTTPS 还是 SSH。根据你当时的选择，在这个弹窗里切到对应的标签页。

  复制那个 URL。

  到命令行里运行 `git clone [URL]`，其中 `[URL]` 就是你刚复制的内容。所以如果是 HTTPS，命令就像这样：

  ```text
  $ git clone https://github.com/user/test-repo.git
  ```

  如果是 SSH，则像这样：

  ```text
  $ git clone git@github.com:user/test-repo.git
  ```

- **选项 2**：切到“GitHub CLI”标签页，直接运行上面给出的命令，看起来会像这样：

  ```text
  $ gh repo clone user/test-repo
  ```

### 使用 SSH 密钥从 GitHub 克隆

如果你前面配置了 SSH 密钥，就可以用这种方法。

点开绿色的“Code”按钮后，确保选中了“SSH”标签页。

复制那个 URL。

到命令行里运行 `git clone [URL]`，把 `[URL]` 替换为你复制的内容，看起来会像这样：

```text
$ git clone git@github.com:user/test-repo.git
```

## 修改并推送！

现在你已经把仓库克隆下来了，接下来应该就能 `cd` 进那个目录，编辑一个文件，用 `git add` 把它加到暂存区，再用 `git commit -m message` 做一个提交……

然后用 `git push` 把它推送回 GitHub 上的克隆副本！

做完之后，如果你回到 GitHub 上的仓库页面并刷新一下，应该就能在那里看到你的修改了！

至此，我们又回到了那个标准的常用流程：

1. **克隆**一个**远程**仓库。
1. 做一些本地修改。
1. 将这些修改添加到**暂存区**。
1. **提交**这些修改。
1. 将你的修改**推送**回远程仓库。
1. 回到第 2 步。

## 在 GitHub 上协作

在 GitHub 上协作主要有两种方式：

1. 复刻（Fork）/ 拉取请求（Pull Request）
1. 添加协作者（Collaborator）

第一种方式我们以后再讲。

目前最简单的办法就是直接把协作者添加到你的仓库里。

在 GitHub 的仓库页面上，选择“Settings”（设置），然后在左侧选择“Collaborators”（协作者）。

通过身份验证后，点击“Add people”（添加成员），输入你想一起协作的人的用户名。

对方需要在自己的 GitHub 收件箱里接受邀请，之后就能访问这个仓库了。

切记，只对信得过的人这么做！

# Git 日志与 `HEAD`

别忘了，Git 会按顺序把你做过的每一次提交都记录下来。这些提交都保存在一份日志里，你可以随时翻阅，看看项目过去某个时间点长什么样。

## 一份日志示例

要查看提交日志，你可以运行 `git log` 命令。

假设我刚刚完成了第一次提交，并把提交信息写成了“Added”，此时日志看起来会像这样：

```text
$ git log
commit 5a02fede3007edf55d18e2f9ee3e57979535e8f2 (HEAD -> main)
Author: User Name <user@example.com>
Date:   Thu Feb 1 09:24:52 2024 -0800

    Added
```

如果我再做第二次提交，日志就会变长一点：

```text
$ git log
commit 5e8cb52cb813a371a11f75050ac2d7b9e15e4751 (HEAD -> main)
Author: User Name <user@example.com>
Date:   Thu Feb 1 12:36:13 2024 -0800

    More output

commit 5a02fede3007edf55d18e2f9ee3e57979535e8f2
Author: User Name <user@example.com>
Date:   Thu Feb 1 09:24:52 2024 -0800

    Added
```

可以看到，最新的一次提交排在最上面。

## 日志里有什么？

这里面有几条一目了然的信息：

1. 提交注释（提交信息）
1. 提交日期
1. 做出这次提交的用户

还有那串跟在 `commit` 后面的超大十六进制[^16]数字！

这东西叫做**提交 ID**（commit ID）或者**提交哈希值**（commit hash）。它是每一次提交的全球唯一标识符。通常情况下，你根本不需要去记住它或理会它，但当你想穿越回过去、或者在多人协作的项目中处理问题时，它就会派上大用场。

此外，最新提交的右侧还显示着 `(HEAD -> main)`。

## `HEAD` 引用

说到那串长得离谱的提交 ID——`5a02fede3007edf55d18e2f9ee3e57979535e8f2`——你显然不会想在命令行里一遍遍手敲它吧？哪怕只敲前 4 位，也挺麻烦的。

于是就有了 `HEAD`。你可以把 `HEAD` 理解为一个指示器，用来标明你**当前**在项目子目录里看到的究竟是哪一个分支或哪一次提交[^17]。你随时可以移动 `HEAD` 来查看以前的提交。

> 虽然我们还没正式聊到**分支**（branch），但实际上 `HEAD` 通常指向的是一个分支（默认就是 `main` 分支）。所以我前面说“`HEAD` 指向某次提交”其实撒了个小谎——它通常是通过分支**间接**指向提交的。希望你能原谅我。

这里顺便引入一个术语：你当前在项目目录里看到的这些文件——也就是 `HEAD` 所指向的那次提交里的文件，再加上你尚未提交的所有本地修改——统称为**工作树**（working tree）。当你把 `HEAD` 切换到另一次提交时，你的工作树也会随之更新，变成那次提交里的文件状态。

> 请务必记住，工作树里文件中的数据，可能与 `HEAD` 当前所指提交里的文件数据并不一致。每当你修改了某个文件却还没提交它时，就会出现这种情况。

回到刚才的日志片段，看看最上面那一行：

```text
commit 5e8cb52cb813a371a11f75050ac2d7b9e15e4751 (HEAD -> main)
```

`HEAD -> main` 的意思是：`HEAD` 指向 `main` 分支，而 `main` 分支又指向提交 `5e8cb52cb813a371a11f75050ac2d7b9e15e4751`。所以，`HEAD` 就这样间接地指向了那次提交。

## 穿越回过去与分离头指针（Detached `HEAD`）

假设这是我目前的完整日志：

```text
$ git log
commit 5e8cb52cb813a371a11f75050ac2d7b9e15e4751 (HEAD -> main)
Author: User Name <user@example.com>
Date:   Thu Feb 1 12:36:13 2024 -0800

    More output

commit 5a02fede3007edf55d18e2f9ee3e57979535e8f2
Author: User Name <user@example.com>
Date:   Thu Feb 1 09:24:52 2024 -0800

    Added
```

我想回到上一次提交去看看。

> 为什么要这么做？也许早些时候的提交里有些改动后来被删掉了，而我想回去瞧瞧它们当时长什么样。

我们可以用 `git switch` 来完成这个操作。

> 在切换分支或提交之前，最好确保所有修改都已经提交完毕，且 `git status` 显示工作树是干净的。否则，请先提交或贮藏（stash）你的修改。

为了把 `HEAD` 切换到提交 `5a02fede3007edf55d18e2f9ee3e57979535e8f2`，我们可以运行：

```text
$ git switch --detach 5a02fede3007edf55d18e2f9ee3e57979535e8f2
```

当然，谁也不想敲这么长一串字符！好在 Git 的规则是：只要你输入的开头几位数字在仓库里足够唯一，并且**至少有 4 位**，Git 就能认出来。所以这样写就够了：

```text
$ git switch --detach 5a02
HEAD is now at 5a02fed Added
```

现在如果我们查看工作树里的文件，就会发现它们全都变回了“Added”那次提交时的样子！

再来运行一下 `git log` 看看：

```text
$ git log
commit 5a02fede3007edf55d18e2f9ee3e57979535e8f2 (HEAD)
Author: User <user@example.com>
Date:   Thu Feb 1 09:24:52 2024 -0800

    Added
```

等等！我的第二次提交去哪儿了？！天哪，我是不是把一切都搞砸了？！

不。一切都好得很。**[请脑补一只在阳光下打盹的小猫咪的治愈画面。]**

从我们当前所处的这个时间点来看，后面的提交还没“发生”呢！这简直就像一台活生生的**时光机**！

另外请注意，这一次日志里只显示了 `(HEAD)`，而不见了 `main` 的踪影。这是因为 `main` 分支依然停留在“More output”那次提交上，它根本没跟着动。

这种状态被称为**分离头指针**（detached head）。想要重新“接回去”（reattach），我们只需切回一个分支即可。

> 还记得前面我承认自己撒了个小谎，说 `HEAD` 指向分支而不是提交吗？分离头指针就是那个例外——此时 `HEAD` 确实直接指向了某次提交，而不是某个分支。要想重新接回去，只要让 `HEAD` 再次指向一个分支就行。

要重新接回 `main` 分支，我们有两个选择：

1. `git switch -`（这会把我们切回刚才所在的分支，也就是 `main`）
1. `git switch main`

我们来试试第二种：

```text
$ git switch main
Previous HEAD position was 5a02fed Added
Switched to branch 'main'
```

注意，重新接回分支时不需要加 `--detach` 选项。

> 如果你在切换到某次提交时忘了加 `--detach`，也不用担心。Git 会直接提醒你该怎么做：
>
>
>   ```text
>   $ git switch 5a02
>   fatal: a branch is expected, got commit '5a02'
>   hint: If you want to detach HEAD at the commit, try again with the --detach option.
>   ```

现在再跑一遍 `git log`：

```text
$ git log
commit 5e8cb52cb813a371a11f75050ac2d7b9e15e4751 (HEAD -> main)
Author: User Name <user@example.com>
Date:   Thu Feb 1 12:36:13 2024 -0800

    More output

commit 5a02fede3007edf55d18e2f9ee3e57979535e8f2
Author: User Name <user@example.com>
Date:   Thu Feb 1 09:24:52 2024 -0800

    Added
```

两次提交全都在！你的工作树也已经更新回了最新状态。

而且注意那个箭头 `HEAD -> main`，它表明 `HEAD` 已经重新接回了 `main` 分支。（如果你处于分离头指针状态，恰好停在和 `main` 同一个提交上，日志里显示的会是 `HEAD, main`，中间没有箭头。）

## 老旧的命令：`git checkout`

在遥远的旧时代，所有这些操作都是用 `git checkout` 来完成的。然而 `git checkout` 揽的活儿实在太多了，以至于 Git 维护者们最终决定把它拆分成几个职责更单一的新命令，其中之一就是 `git switch`。

> 不过有些场合你依然需要用到 `checkout`。但如果你的 Git 版本支持 `switch`，建议优先用 `switch`，这一节直接跳过也无妨。

如果你确实要用 `git checkout` 来切换到某次提交，写法如下：

```text
$ git checkout 5a02
Note: switching to '5a02fede3007edf55d18e2f9ee3e57979535e8f2'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

HEAD is now at 5a02fed Added
```

别被这一大坨吓人的文字唬住了。它其实只是在告诉你，你现在处于分离头指针状态。

想回到 `main` 分支时，同样可以用 `checkout`：

```text
$ git checkout main
```

## 相对于 `HEAD` 的提交

除了直接写提交哈希值，Git 还提供了一些快捷写法，方便你引用当前 `HEAD` 之前的那些提交。

先来个毫无用处的例子：

```text
$ git switch --detach HEAD
```

这条命令哪儿也不会去，只是把 `HEAD` 在原地分离了一下而已。

更有用的是**脱字符表示法**（caret notation）：在 `HEAD` 后面加一个 `^`，表示“前一次提交”：

```text
$ git switch --detach HEAD^
```

> **冷知识™：** 你也可以用 `@` 来代替 `HEAD`。
>
>
>   ```text
>   $ git switch --detach HEAD^
>   $ git switch --detach @^   # 效果完全一样
>   ```
>
>
>   不过在某些 shell 里你可能得把 `@` 用引号括起来，算下来也就省了 3 次按键而已。

如果你想往前退 3 次提交，可以连写 3 个 `^`：

```text
$ git switch --detach HEAD^^^
```

往前退 10 次提交呢？`HEAD^^^^^^^^^^`。

往前退 100 次呢？`HEAD^^^^^^^^^^^^^^^^^^^^算了饶了我吧`。

好在 Git 还有一种**波浪号表示法**（tilde notation）：`HEAD^^^` 完全等价于 `HEAD~3`。所以往前退 100 次提交只需这样写：

```text
$ git switch --detach HEAD~100  # 轻松多了
```

不过说句实话，我自己通常还是直接看 `git log` 找哈希值。

> “不过嘛，那也就是我的个人看法罢了，老兄。”
> — 督爷（The Dude）

# 分支与快进合并

到目前为止，我们一直都在一条直线上顺风顺水地推进提交。现在，是时候见识一下 Git 真正强大的地方了：**分支**（branch）和**合并**（merge）。

## 什么是分支？

想象一下你在一个人线性地写代码，做了一次又一次提交。我们可以把这一连串提交画成一张图，如图 5.1 所示。

![一张简单的提交图。](images/bggit/fig_5_1.png)

请注意图中箭头的方向：每次提交都指向它的**父提交**（parent commit），也就是它之前的那一次提交。这和时间流逝的方向正好相反。

那么，什么是**分支**呢？

分支说白了就是一张贴在**某一次特定提交**上的名字标签。假设你正在默认的 `main` 分支上工作，它看起来就像图 5.2 这样。

![贴在某次提交上的 `main` 分支。](images/bggit/fig_5_2.png)

> 人们很容易把整条提交链都当成“这个分支”，但我强烈建议你**不要**这么想。在 Git 里，分支真的就只是一张贴在单次提交上的标签而已。顺着这张标签所在提交的父指针一路往回追溯，你自然就能找到它的全部历史。

当项目里有多个分支（或者多位协作者同时在不同功能上开工）时，提交图就会像图 5.3 这样分叉开来。

![多个分支并存。](images/bggit/fig_5_3.png)

迟早有一天，你会想把两条分叉的工作成果合到一块儿。这个操作叫做**合并**（merge）。比如，如果我们把 `somebranch` 和 `anotherbranch` 合并起来，就会产生一个新的提交（图中的 9），同时把两个分支的修改整合进去，如图 5.4 所示。此时这两个分支指向了同一次提交。

![合并 `somebranch` 与 `anotherbranch` 之后。](images/bggit/fig_5_4.png)

> 这里我稍微简化了一点：每次执行合并时，只有被合并**进**来的那个目标分支会往前移动。所以要想让两个分支都指向同一次提交，实际上需要合并两次（先把 `somebranch` 合并进 `anotherbranch`，再把 `anotherbranch` 合并进 `somebranch`，反过来也行）。

你可以继续这样合并，直到所有分支都指向同一次提交，如图 5.5 所示。

![合并所有分支之后。](images/bggit/fig_5_5.png)

合并完成之后，如果 `somebranch` 和 `anotherbranch` 已经完成了历史使命，你就可以放心地删掉它们——这完全不会影响 `main` 分支，也不会丢掉任何历史提交！删掉之后的样子如图 5.6 所示。

![删除已合并的分支之后。](images/bggit/fig_5_6.png)

如果你想直观地练手、彻底吃透 Git 分支和提交图，我强烈推荐 Peter Cottle 制作的交互式教程《Learn Git Branching》[^18]。

## 关于 `git pull` 的一点小说明

在深入之前，先快速提一嘴 `git pull`。从本质上讲，`git pull` 其实是两条命令的组合：（a）一次 `fetch`（拉取远程数据），再加上（b）一次 `merge`（合并）。

为了让 `git pull` 在默认情况下使用我们本章要讲的经典合并策略，你可以运行下面这条配置命令（如果你的 Git 版本比较旧，去掉命令里的 `set` 即可）：

```text
$ git config set --global pull.rebase false
```

等我们后面讲到“变基（rebase）”那一章时，你就会完全明白这行配置是什么意思了。

## `HEAD` 与分支

前面我们说过，正常情况下 `HEAD` 指向的是一个分支，而不是直接指向某次提交；只有在分离头指针状态下，`HEAD` 才会直接指向某次提交。

图 5.7 展示的是正常状态下 `HEAD` 指向 `main` 分支的情形。

![`HEAD` 指向一个分支。](images/bggit/fig_5_7.png)

而图 5.8 展示的则是分离头指针状态下，`HEAD` 直接指向某次提交的情形。

![`HEAD` 直接指向一次提交。](images/bggit/fig_5_8.png)

这两者的关键区别在于：当你做出一次新提交时，`HEAD` 所指向的那个分支会跟着一起向前移动！

假设你从图 5.7 的状态出发，做了一次新提交，那么 `main` 分支和 `HEAD` 就会一起移到新的提交（5）上，如图 5.9 所示。

![`HEAD` 随着分支一起向前移动。](images/bggit/fig_5_9.png)

再对比一下：如果你从图 5.8 的分离头指针状态出发做了一次新提交，结果会变成图 5.10 这样——新提交（5）从提交（3）分叉了出来，`HEAD` 移到了（5），而 `main` 依然留在（4）。

![在分离头指针状态下做出的一次提交。](images/bggit/fig_5_10.png)

在这种情况下，你可以随时在当前 `HEAD` 位置新建一个分支来保住这次提交；或者直接切换回 `main` 分支，把这次实验性的提交彻底抛弃。

## 列出你的所有分支

要查看本地有哪些分支，运行 `git branch` 即可：

```text
$ git branch
* main
```

分支名前面的 `*` 号表示你当前正签出（检出）在这个分支上。

假如我们还有一个名为 `foobranch` 的分支，并且正处于它上面，输出就会变成这样：

```text
% git branch
* foobranch
  main
```

如果你当前处于分离头指针状态，输出则会明确告诉你：

```text
% git branch
* (HEAD detached at 10b6242)
  foobranch
  main
```

拿不准自己现在身在何处时，随时跑一下 `git branch` 或 `git status` 确认一下，绝对是个好习惯。

## 创建分支

当你在一个新仓库里做出第一次提交时，Git 会自动为你创建 `main` 分支。

> 为什么要自己创建新分支？原因有很多：你可以放心地开发新功能，完全不会影响到正在 `main` 分支上干活的队友；或者你也可以拿新分支做实验——成了就合并回 `main`，砸了直接删掉分支，就当一切都没发生过！

创建分支最常见的做法分两步：

1. 切换到你打算作为起点的提交或分支。
1. 创建新分支，并把 `HEAD` 切换过去。

命令如下：

```text
$ git switch main
$ git switch -c newbranch
```

这里的 `-c` 选项表示“create（创建）”，它会先创建 `newbranch`，再立刻把 `HEAD` 切换过去。

> 再次提醒：在切换分支之前，请务必确认你所有的本地修改都已经提交（即工作树干净 `working tree clean`）。如果你有改到一半还不想提交的东西，后面我们会学到如何用“贮藏（stash）”来临时存起来。

在运行 `git switch -c newbranch` 之前，状态如图 5.11 所示：`HEAD` 指向 `main`。

![`HEAD` 指向 `main`。](images/bggit/fig_5_11.png)

运行之后，状态变成了图 5.12：`newbranch` 被贴在了同一个提交上，而 `HEAD` 现在指向了 `newbranch`。

![`HEAD` 指向 `newbranch`。](images/bggit/fig_5_12.png)

> 新建的分支最初只存在于你的本地克隆副本里，它不会自动同步到远程仓库。如果你把本地仓库删了，那些还没推送过的本地分支也就跟着没了。本地分支与远程仓库之间的桥梁叫做**远程跟踪分支**（remote-tracking branch，例如 `origin/main`）。默认情况下，如果你在刚建好的 `newbranch` 上直接跑 `git push`，Git 会报错提示你还没设置上游关联——这些我们后面都会详细讲到。

## 在分支上做几次提交

现在 `HEAD` 指向 `newbranch`。每当你做一次新提交，`newbranch` 就会向前走一步，而 `main` 则留在原地不动。

做一次提交后，提交图变成图 5.13。

![向 `newbranch` 添加一次新提交。](images/bggit/fig_5_13.png)

再做一次提交，提交图变成图 5.14。

![向 `newbranch` 再添加一次提交。](images/bggit/fig_5_14.png)

> 无论何时，如果你想从 `main` 分支的视角看看仓库现在长什么样，只要运行 `git switch main` 就行了。

那么问题来了：现在我们在 `newbranch` 上把活儿干完了，该怎么把这些改动合并回 `main` 呢？

## 合并：快进合并（Fast-Forward）

让不同分支的改动重新同步到一起的过程，就叫做**合并**（merging）。

请记住一条铁律：**你当前所在的分支，就是被合并“进”去的目标分支**；而被合并过来的那个源分支本身不会发生任何变化。

如果源分支恰好是目标分支的**直接后代**（也就是说，自从分叉以来，目标分支上没有任何新提交），Git 就可以执行一种极其干脆利落的合并，叫做**快进合并**（fast-forward merge）。

先看看反方向会发生什么。如果我们现在还在 `newbranch` 上，试着把 `main` 合并进来：

```text
$ git merge main
Already up to date.
```

Git 告诉我们 `Already up to date.`（已经是最新的了）。道理很简单：`main` 上的所有提交本来就已经包含在 `newbranch` 的历史里了，没什么好合的。

反过来，我们想把 `newbranch` 合并进 `main`。第一步，先切回 `main`：

```text
$ git switch main
```

此时状态如图 5.15 所示。

![重新检出 `main` 分支。](images/bggit/fig_5_15.png)

第二步，把 `newbranch` 合并进当前所在的 `main` 分支：

```text
$ git merge newbranch
Updating 087a53d..cef68a8
Fast-forward
 foo.py | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
```

合并后的结果如图 5.16 所示。

![将 `newbranch` 合并进 `main` 之后。](images/bggit/fig_5_16.png)

看出来发生了什么吗？因为 `main` 是 `newbranch` 的直接祖先，Git 根本不需要创建什么新提交，它只需要把 `main` 这张标签直接“快进”挪到提交（6）上就行了！

当然，快进合并只有在目标分支是源分支的直接祖先时才能用。只要条件满足，Git 就会自动采用快进合并；如果条件不满足，Git 就会执行一次“真正”的合并——而那时候，就可能会遇到**合并冲突**（merge conflict）了。这就是我们下一章要讲的内容。

## 删除分支

一旦你把某个分支的工作合并完毕，通常就可以把这个分支删掉了。别担心，删除分支**不会**删除任何提交，它只是撕掉那张分支标签而已。

假设你在 `topic1` 分支上忙活完了，把它合并进 `main`：

```text
$ git commit -m "finished with topic1"   # 在 topic1 分支上提交
$ git switch main
$ git merge topic1   # 将 topic1 合并进 main
```

接下来就可以用 `git branch -d` 把 `topic1` 删掉：

```text
$ git branch -d topic1
Deleted branch topic1 (was 3be2ad2).
```

搞定！

> 所谓**主题分支**（topic branch），就是专门为了某个单一主题（比如一个新功能、一次 Bug 修复等）而创建的本地分支。在本指南里我会顺手把它们叫做 `topic`，但在实际工作中，人们通常会起更有意义的名字，比如 `bugfix37`、`newfeature`、`experiment` 之类的。

要是你做了一番实验，结果发现这条路走不通，决定**直接放弃**这个还没合并过的分支呢？此时 `git branch -d` 会出于安全考虑拒绝删除。如果你铁了心要删，把小写的 `-d` 换成大写的 `-D` 即可：

```text
$ git branch -D topic1
```

平时还是养成用 `-d` 的习惯，只有当你非常确定要强行抛弃未合并的改动时，再用 `-D` 覆盖保护。

# 合并与冲突

上一章我们见识了岁月静好的快进合并。可万一两个分支已经**分叉**（diverged）了呢？更要命的是，万一两边做的改动彼此**冲突**（conflict）了，又该怎么办？

## 分叉分支的一个例子

先来看看图 6.1：`main` 停在提交（2），而 `somebranch` 沿着（3）←（5）←（6）往前推进。此时 `main` 依然是 `somebranch` 的直接祖先，所以如果把 `somebranch` 合并进 `main`，仍然可以走快进合并。

![一个直接祖先分支。](images/bggit/fig_6_1.png)

但现在假设有人在 `main` 分支上又做了一次新提交（7），情况就变成了图 6.2 这样。

![不再是直接祖先分支。](images/bggit/fig_6_2.png)

现在 `main` 和 `somebranch` 从它们共同的祖先提交（2）那里分道扬镳了——它们已经分叉，谁也不是谁的直接祖先，快进合并这条路彻底行不通了。

## 合并分叉的分支

好在操作命令本身跟之前一模一样，依然是那两步：

1. 切换到你要合并**进**去的目标分支。
1. 运行 `git merge`，把另一个分支合并过来。

```text
$ git switch main
$ git merge somebranch   # 合并进 main
```

> 顺便一提，命令里那个 `#` 是 shell 的注释分隔符——它和后面的文字只是给你看的说明，敲命令时不用输入。

由于无法快进，Git 会自动把两个分支的改动整合在一起，并创建一个全新的**合并提交**（merge commit）。这时 Git 可能会弹出你的文本编辑器，让你确认或编辑这次合并提交的提交信息（如果不熟悉怎么退出编辑器，请参阅“附录：如何退出编辑器”）。

合并完成后的提交图如图 6.3 所示：新的合并提交（8）同时拥有两个父提交（7）和（6）；`main` 前进到了（8），而 `somebranch` 依然留在（6）。

![创建一个合并提交。](images/bggit/fig_6_3.png)

注意，现在 `somebranch` 反倒成了 `main` 的直接祖先——如果你此时切回 `somebranch` 再合并 `main`，就可以直接快进到（8）了。

在许多情况下，Git 能够自己聪明地完成这种自动合并。但总会有那么些时候，Git 实在没法替你做决定——于是，**合并冲突**（merge conflict）就登场了，需要你亲自下场介入。

## 合并冲突

什么时候会自动合并，什么时候会起冲突？

打个比方：假如你在某个文件的第 20 行做了修改，而你的队友在同一个文件的第 3490 行做了修改，这两处改得八竿子打不着，Git 轻轻松松就能把它们自动合到一起。

但如果你们俩**都在第 20 行**改了不同的内容呢？Git 只是个傻乎乎的软件，它哪儿知道到底该留你的、留队友的、还是把俩人的合一块儿？于是它只好举手投降，报出一个合并冲突。

> 一旦发生合并冲突，请务必记住：**你当前仍然处于“正在合并”的状态中！** 在继续干别的活儿之前，你必须二选一：要么解决冲突并提交，要么彻底中止这次合并（`git merge --abort`）。

来看个实际例子。当我试图把 `newbranch` 合并进 `main` 时，Git 报错了：

```text
$ git merge newbranch
Auto-merging foo.py
CONFLICT (content): Merge conflict in foo.py
Automatic merge failed; fix conflicts and then commit the result.
```

此时运行 `git status` 看看情况：

```text
$ git status
On branch main
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
        both modified:   foo.py

no changes added to commit (use "git add" and/or "git commit -a")
```

Git 给出了清晰的两条路：

1. 修复冲突，然后运行 `git commit` 完成合并。
1. 运行 `git merge --abort` 中止合并，一切退回合并之前的样子。

## 冲突长什么样？

来看看 `foo.py` 里到底发生了什么。

原本 `main` 分支上的 `foo.py` 只有一行 `print("Commit 1")`。后来我在 `main` 上加了一行 `print("Commit 4")` 并提交了；与此同时，我的队友在 `newbranch` 分支上也往同一位置添了几行代码。

现在打开冲突的 `foo.py`，里面看起来像这样：

```text
print("Commit 1")
<<<<<<< HEAD
print("Commit 4")
=======
print("Commit 2")
print("Commit 3")
>>>>>>> newbranch
```

这到底都是些什么鬼玩意儿？！

别慌。Git 往文件里插入了三道冲突分隔标记：`<<<<<<<`、`=======` 和 `>>>>>>>`。

- 从 `<<<<<<< HEAD` 到 `=======` 之间的内容，是 `HEAD`（也就是你当前所在、正要合并**进**去的那个分支）里的版本。
- 从 `=======` 到 `>>>>>>> newbranch` 之间的内容，是 `newbranch`（也就是被合并**过**来的那个分支）里的版本。

解决合并冲突只需三步：

1. 打开冲突的文件，删掉那些多余的冲突标记和不要的代码行，**把文件内容改成正确的样子**。
1. 用 `git add` 把改好的文件添加到暂存区，告诉 Git 冲突已解决。
1. 运行 `git commit` 完成这次合并提交。

于是我找队友商量了一下，我们一致同意最终应该保留 `Commit 1`、`Commit 4` 和 `Commit 3`。我编辑 `foo.py`，顺手把那三道冲突标记全删干净，改好后的文件如下：

```text
print("Commit 1")
print("Commit 4")
print("Commit 3")
```

接着执行 `git add foo.py`，再跑一下 `git status` 确认：

```text
$ git add foo.py
$ git status
On branch main
All conflicts fixed but you are still merging.
  (use "git commit" to conclude merge)

Changes to be committed:
        modified:   foo.py
```

看到 `All conflicts fixed but you are still merging.`（所有冲突已修复，但你仍在合并中）了吗？

> **万一我手快，冲突还没彻底改好就把文件 `git add` 进暂存区了怎么办？** 只要你还没 `git commit`（要是已经提交了，就只能用 reset 或 revert 来补救了），有两个办法：
>
>
>   1. 直接再次编辑那个文件，改好后再 `git add` 一遍就行。
>   1. 或者运行 `git checkout --merge <文件名>`，这会把文件重新变回“both modified”（双方修改）的冲突标记状态，且不会丢掉原冲突双方的改动——如果你打算换用专门的合并工具重新处理，这招特别管用。

最后，运行 `git commit` 为这次合并画上句号：

```text
$ git commit -m "Merged with newbranch"
[main 668b506] Merged with newbranch
```

再查一下 `git status`：

```text
$ git status
On branch main
nothing to commit, working tree clean
```

大功告成！

现在来看看 `git log` 长什么样：

```text
$ git log
commit 668b5065aa803fa496951b70159474e164d4d3d2 (HEAD -> main)
Merge: e4b69af 81d6f58
Author: User Name <user@example.com>
Date:   Sun Feb 4 13:18:09 2024 -0800

    Merged with newbranch

commit e4b69af05724dc4ef37594e06d0fd323ca1b8578
Author: User Name <user@example.com>
Date:   Sun Feb 4 13:16:32 2024 -0800

    Commit 4

commit 81d6f58b5982d39a1d92af06b812777dbb452879 (newbranch)
Author: User Name <user@example.com>
Date:   Sun Feb 4 13:16:32 2024 -0800

    Commit 3

commit 3ab961073374ec26734c933503a8aa988c94185b
Author: User Name <user@example.com>
Date:   Sun Feb 4 13:16:32 2024 -0800

    Commit 1
```

留意最新那次提交里的 `Merge: e4b69af 81d6f58` 这一行——它列出的正是这次合并提交的两个父提交哈希值的前 7 位。

## 为什么会发生合并冲突？

归根结底，合并冲突往往源于团队成员之间缺乏沟通，导致两个人不约而同地改了同一段代码。而解决冲突的要诀同样是沟通：和改了同一处代码的队友聊清楚，才能确定最终什么才是**正确的**结果。

## 使用 IDE 或其他合并工具进行合并

现代编辑器和 IDE（比如 VS Code）通常都自带专门的合并冲突处理模式，点几下鼠标就能选择“保留当前更改”、“保留传入更改”或“两者都保留”。

但即便用了这类工具，也千万别掉以轻心——哪怕你选了“两者都保留”，它们的上下顺序也可能是错的，或者合并后语法压根不通。改完之后，务必重新通读并验证文件，确保它真正是**正确的**。关于更专业的工具，请参阅后面的“合并工具（Mergetool）”一章。

## 关于合并的核心要义

**千万别慌！**

合并冲突是日常开发中的家常便饭，碰上几次练熟了，你会发现其实也没什么大不了的。更重要的是，所有历史版本全都安安稳稳地躺在 Git 的提交记录里——哪怕你一时手抖把合并彻底搞砸了，也总有办法恢复原状。

# 在 Git 中使用子目录

这一章篇幅比较短，但我们想聊聊 Git 在子目录中工作时的行为，以及一些你大概不想踩进去的坑。

## 仓库与子目录

当你运行一条 `git` 命令时，Git 会在当前目录中寻找一个名为 `.git`（读作“dot git”）的特殊目录。正如我们之前提过的，这个目录是在你创建仓库时生成的，里面存放着关于这个仓库的元数据。

但如果你正处在项目里的某个子目录中，而那里并没有 `.git` 目录，会发生什么呢？

Git 会先在当前目录中寻找 `.git`。如果找不到，它就会去父目录里找；如果父目录里也没有，就再去祖父目录里找，依此类推，一直向上回溯到根目录为止。

### 那子项目呢？

学生们常问的一个问题是：“我应该为 CS101 这门课建一个大仓库，然后在里面为每个项目建子目录？还是应该为每个项目单独建一个仓库？”

首先，看看你的老师有没有什么要求或偏好；除此之外，从技术上讲，用哪种方式其实都无所谓。

在现实世界中，体积更大的仓库（比你上课通常会用到的仓库大得多）因为体量庞大，克隆起来会花上长得多的时间。

那如果你在一个已有仓库**里面**又初始化了一个新的 Git 仓库，会发生什么？结果不太妙。千万别这么干。

如果确实需要在同一个目录层级里混搭不同的仓库，Git 提供了**子模块（submodule）**的概念，你可以在“子模块”那一章找到更多信息。如果你还在上学，通常是用不到子模块的。

## 不小心在主目录里建了仓库

Git 不会阻止你在自己的主目录（home directory）里建一个仓库——也就是说，建一个把你所有目录下的东西统统装进去的仓库。

但这大概并不是你想要的结果。

大家通常是怎么犯下这个错误的呢？一般是直接在主目录里运行了 `git init .`。另外，如果你在主目录里启动了 VS Code，然后点选了“Initialize Repository（初始化仓库）”，也会犯同样的错。

这个问题尤其阴险，因为当你身处某个你**以为**是独立仓库的子目录时，你可能会被误导——Git 会去父文件夹里找 `.git` 目录，结果找到的可能是你之前不小心在主目录里建出来的那个多余仓库。

我们[^19]强烈不建议把整个主目录做成一个大仓库。你应该为每个仓库分别建立独立的子目录。

如果你不小心在不该建仓库的地方建了仓库，把一个 Git 仓库变回普通子目录其实很简单，只要删掉那个 `.git` 目录就行。做这件事的时候可得看仔细了，千万别删错了目录！

> 有一个小技巧可以防止 Git 在你的主目录里创建仓库：提前在那里放一个不可写的 `.git` 目录。
>
>
>   ```text
>   $ mkdir ~/.git        # 创建 .git 目录
>   $ chmod 000 ~/.git    # 剥夺所有权限
>   ```
>
>
>   这样一来，当 Git 试图在那里创建它的元数据文件夹时，就会因为你对那个 `.git` 目录没有写入权限而被拦下来。
>
>
>   （哪怕你对这个目录没有写入权限，以后也随时可以用 `rmdir` 把它删掉。）

## 仓库中的空子目录

事实证明，Git 并不支持跟踪空子目录。它只跟踪文件，所以如果你想让仓库里保留某个子目录，里面至少得有一个文件。

常见的做法是在这个子目录里添加一个名为 `.gitkeep`（读作“dot git keep”）的空文件，然后把它添加到仓库中。这样，当别人克隆这个仓库或合并包含该目录的分支时，Git 就会把那个子目录（连同里面的 `.gitkeep` 文件一起）重新创建出来。

> 除了约定俗成之外，`.gitkeep` 这个文件本身并没有任何特殊之处。这个文件叫什么名字都行。比如，如果你知道自己迟早要往那个目录里放一个 `.gitignore`，那直接用它就行；放一个 `README` 也一样。有人认为 `.gitkeep` 是一种反模式，不过这事儿似乎没几个人真正在乎。

# 使用 `.gitignore` 忽略文件

如果你的子目录里有一些文件，你不想让 Git 理会它们，该怎么办？比如，你可能有一些不想放进仓库里的临时文件；或者你在做一个 C 语言项目，编译出了一个可执行文件，你不想把它提交进去，因为你那位超级严格的老师规定只要仓库里包含任何构建产物就不给打分——举个例子而已。

本指南的这一部分就是专门讲这个的。

## 添加 `.gitignore` 文件

在 Git 仓库的任意目录中，你都可以添加一个 `.gitignore`（读作“dot gitignore”）文件。

它就是一个简单的纯文本文件，里面列出了需要忽略的文件名。

假设我有一个 C 语言项目，会构建出一个名为“doom”的可执行文件。我肯定不想把它提交到源码仓库里，因为它不是源代码，只是一个占地方的大二进制文件。

但每次查看状态时，看到 Git 一直拿它说事儿，还挺烦人的：

```text
$ git status
On branch main
Untracked files:
  (use "git add <file>..." to include in what will be committed)
        doom

nothing added to commit but untracked files present (use "git
add" to track)
```

于是我在那个目录里编辑一个 `.gitignore` 文件，在里面加上这一行：

```text
doom
```

现在再运行一次 `status`：

```text
$ git status
On branch main
Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore

nothing added to commit but untracked files present (use "git
add" to track)
```

啥？不是一模一样吗？不完全是！仔细看看小字！

之前它一直在抱怨 `doom` 是未跟踪文件，现在它不抱怨了。说明 `.gitignore` 生效了。耶！

不过 Git 又发现了另一个未跟踪文件——也就是我们刚新建的 `.gitignore`。所以我们应该把它添加到仓库里。

除非有非常充分的理由，否则一定要把你的 `.gitignore` 文件放进仓库里。这样一来，你所有的克隆中都会有它，非常省心。

```text
$ git add .gitignore
$ git commit -m Added
[main 07582ad] Added
 1 file changed, 1 insertion(+)
 create mode 100644 .gitignore
```

现在我们再来看看状态：

```text
$ git status
On branch main
nothing to commit, working tree clean
```

一切清净了。那个 `doom` 文件依然还在工作树里，但既然它被写进了 `.gitignore`，Git 就对它视而不见了。

## 可以在 `.gitignore` 中指定子目录吗？

可以！

你在匹配文件时，想写多具体就写多具体，想写多宽泛就写多宽泛。

下面这个 `.gitignore` 匹配的是一个非常具体的文件：

```text
subdir/subdir2/foo.txt
```

这会在仓库中的任何位置进行匹配。如果你只想从仓库根目录开始匹配这个特定文件，可以在前面加上一条斜杠：

```text
/subdir/subdir2/foo.txt
```

注意，这里的 `subdir` 指的是**仓库**根目录下的 `subdir`，而不是你整个文件系统的根目录。

如果你在 `.gitignore` 里写的是：

```text
foo.txt
```

那么仓库所有子目录里的 `foo.txt` 都会被忽略。

## 应该把 `.gitignore` 放在哪里？

你可以把 `.gitignore` 文件放到仓库里的任意子目录中，但它们的生效范围取决于它们放在哪里。

规则是这样的：每个 `.gitignore` 文件都会作用于它所在的目录****以及****该目录下的所有子目录。

因此，如果你在仓库根目录放了一个写有 `foo.txt` 的 `.gitignore`，那么你仓库里每一个子目录中的所有 `foo.txt` 都会被忽略。

用最顶层的 `.gitignore` 文件去屏蔽那些你在仓库里**任何地方**都不想要的东西。

如果你在子目录里额外添加了 `.gitignore` 文件，它们就只对该子目录及其下级目录生效。

核心思路就是：在仓库根目录放一份适用面最广的忽略规则，然后在各个子目录里逐步细化。

对于简单的仓库，只在仓库根目录放一个 `.gitignore` 就完全够用了。

我们很快也会讲到如何覆盖已有的 `.gitignore` 规则。

## 通配符

难道我得把不想要的文件一个一个全列在 `.gitignore` 里吗？那也太折磨人了吧！

好在 Git 支持在忽略文件名时使用**通配符（wildcard）**。

例如，如果我们想屏蔽所有以 `.tmp` 或 `.swp`（Vim 的临时文件名）结尾的文件，可以使用 `*`（俗称“星号”或“splat”）通配符。我们来写一个屏蔽它们的 `.gitignore`：

```text
*.tmp
*.swp
```

现在，任何以 `.tmp` 或 `.swp` 结尾的文件都会被忽略。

原来 Vim 其实有两种交换文件：`.swp` 和 `.swo`。那我们可以这样把它们加进去吗？

```text
*.tmp
*.swo
*.swp
```

当然可以！这样完全没问题。不过还有一种更简短的写法，你可以让 Git 匹配方括号集合里的任意一个字符。下面这种写法和上面完全等价：

```text
*.tmp
*.sw[op]
```

最后一行可以读作：“匹配以任意字符序列开头、接着是 `.sw`、最后跟着 `o` 或 `p` 的文件名。”

## 取反的 `.gitignore` 规则

假设你根目录下的 `.gitignore` 正在忽略整个仓库里的所有 `*.tmp` 文件。这没毛病。

但后来开发到一半，你在某个层级很深的子目录里有一个叫 `needed.tmp` 的文件，你真的必须把它放进 Git 里。

坏消息是，根目录级别已经把整个仓库所有子目录里的 `*.tmp` 都忽略掉了！有办法解决吗？

有！你可以在存放 `needed.tmp` 的那个子目录里新建一个 `.gitignore`，内容如下：

```text
!needed.tmp
```

这相当于在告诉 Git：“嘿，如果你之前因为某条上层忽略规则把 `needed.tmp` 给忽略了，请别再忽略它了。”

因此，虽然 `needed.tmp` 原本因为根目录的忽略文件而被忽略，但这个更具体的忽略文件把它给覆盖掉了。

如果你需要在这个子目录里放行所有的 `.tmp` 文件，同样可以使用通配符：

```text
!*.tmp
```

这样一来，这个子目录里的所有 `.tmp` 文件都不会再被忽略了。

## 如何忽略除少数文件外的所有文件？

你可以用取反规则来实现这一点。

下面这个 `.gitignore` 会忽略除了 `*.c` 和 `Makefile` 之外的所有文件：

```text
*
!*.c
!Makefile
```

第一行忽略所有文件，接下来的两行则针对这些特定文件对第一条规则取反。

## 获取现成的 `.gitignore` 文件

这里有一个仓库[^20]，里面收集了一大堆现成的模板。

不过你完全也可以按需自己写。多用用 `git status`，看看里面有没有你想忽略的文件。

当你在 GitHub 上创建新仓库时，它也会提供选择预填充 `.gitignore` 的选项。**警告！**只有当你不打算把一个已经存在的本地仓库推送到这个新建的 GitHub 仓库时，才去选这个选项。如果你打算推送已有仓库，GitHub 自动生成的 `.gitignore` 只会碍事。

# 远程仓库：位于别处的仓库

**远程仓库（remote）**其实就是你可以用来克隆、推送和拉取的远程服务器的名称。

我们用 URL 来标识这些服务器。使用 GitHub 时，这就是你当初克隆仓库时复制的那个 URL。

在日常使用 Git 时，直接用这个 URL 来指代服务器也不是不行，就是打起来太费劲了。所以我们给这些远程服务器 URL 起了一些昵称，通常就简称“远程仓库（remote）”。

有一个我们早就见过无数次的远程仓库，叫 `origin`。它是你克隆来源的那个远程仓库的昵称，在克隆时由 Git 自动设置。

## 远程仓库与分支的表示法

在正式开始之前，先记一下：Git 使用斜杠表示法来指代某个特定远程仓库上的特定分支：`remotename/branchname`。

例如，下面这个表示名为 `origin` 的远程仓库上的 `main` 分支：

```text
origin/main
```

而下面这个表示名为 `nitfol` 的远程仓库上名为 `feature3490` 的分支：

```text
nitfol/feature3490
```

我们会在“远程跟踪分支”那一章更详细地讨论这个。

## 获取远程仓库列表

你可以在任意仓库目录中运行带 `-v` 选项的 `git remote`，来查看该仓库配置了哪些远程仓库：

```text
$ git remote -v
origin  https://github.com/example-repo.git (fetch)
origin  https://github.com/example-repo.git (push)
```

可以看到，对于名为 `origin` 的远程仓库，我们在拉取（其中的一部分是 `fetch`）和推送时使用的是同一个 URL。拉取和推送共用同一个 URL 是极其常见的情况。

而且这个 URL 正是我们最初克隆仓库时从 GitHub 复制过来的那个。

## 修改远程仓库的 URL

请记住，远程仓库名只是你当初克隆仓库时所用 URL 的一个别名。

假设你已经配好了 SSH 密钥，打算用 SSH 来对 GitHub 进行推送和拉取，但克隆仓库时一不小心复制成了 HTTPS URL。这时你会看到下面这样的远程仓库：

```text
$ git remote -v
origin  https://github.com/example-repo.git (fetch)
origin  https://github.com/example-repo.git (push)
```

然后你试着推送，GitHub 却告诉你没法推送到 HTTPS 远程仓库……哎呀真倒霉！

你原本打算在克隆时复制的是 SSH URL，对我来说它长这样：

```text
git@github.com:beejjorgensen/git-example-repo.git
```

好在这并不是世界末日。我们直接修改这个别名指向的地址就行了。

（下面的示例为了不超出本书页宽而拆成了两行，实际输入时完全可以写在一行里。反斜杠是用来告诉 Bash 这行命令还没完、下一行继续的。）

```text
$ git remote set-url origin \
        git@github.com:beejjorgensen/git-example-repo.git
```

现在再来看看我们的远程仓库：

```text
$ git remote -v
origin  git@github.com:beejjorgensen/git-example-repo.git (fetch)
origin  git@github.com:beejjorgensen/git-example-repo.git (push)
```

现在就能正常推送了！（前提是你的 SSH 密钥已经配置好。）

## 添加远程仓库

没有任何东西阻止你再添加一个远程仓库。

一个常见的例子是你在 GitHub 上 **fork**（复刻）了某个项目（后面会详细介绍）。Fork 是 GitHub 的一种机制，让你能够轻松把别人的公开仓库克隆到你自己的账号下，并且提供了一种方便的方式，把你做的改动分享回原仓库。

假设我 fork 了 Linux 源码仓库。当我克隆自己的 fork 时，会看到这些远程仓库：

```text
origin  git@github.com:beejjorgensen/linux.git (fetch)
origin  git@github.com:beejjorgensen/linux.git (push)
```

我对真正的 Linux 源码仓库没有写入权限，但我可以 fork 它，拿到属于我自己的仓库副本。

现在，如果 Linus Torvalds 对他的仓库做了改动，我是不会自动看到的。所以我希望有办法把他的改动拿过来，合并到我的仓库里。

我需要一种方式来指代他的仓库，所以我打算添加一个名为 `reallinux` 的远程仓库，让它指向 Linus 的仓库：

```text
$ git remote add reallinux https://github.com/torvalds/linux.git
```

现在我的远程仓库列表看起来是这样的：

```text
origin    git@github.com:beejjorgensen/linux.git (fetch)
origin    git@github.com:beejjorgensen/linux.git (push)
reallinux https://github.com/torvalds/linux.git (fetch)
reallinux https://github.com/torvalds/linux.git (push)
```

> 通常在 GitHub 上给 fork 来源仓库设置远程仓库别名时，人们习惯把它叫做 `upstream`，而我这里显然把它叫成了 `reallinux`。
>
>
>   我这么做是因为接下来讲远程跟踪分支时，我们会用“upstream（上游）”来指代另一个概念，我不想让这两者把大家搞混。
>
>
>   你只要记住，在现实生活中给被 fork 的原仓库设置远程仓库时，习惯上一般都会把它命名为 `upstream`。

现在我可以运行下面这条命令，把 Linus 仓库里的所有变动都抓取下来：

```text
$ git fetch reallinux
```

然后我可以把它合并进我的分支（Linux 仓库的主分支叫 `master`，而不是 `main`）：

```text
$ git switch master           # 我的本地 master
$ git merge reallinux/master  # 注意斜杠表示法！
```

一旦解决完所有冲突，这就会把 `reallinux` 上的 `master` 分支合并进我的本地 `master`。

如果我再做一次提交，我的本地 `HEAD` 和 `master` 就会向前移动到那个新提交上，而 `origin/master`（我在 GitHub 上的 fork）和 `reallinux/master`（Linus 的仓库）则会落在后面。

为了演示方便，假设我新做了两次提交，而我在 GitHub 上的 `origin` 远程仓库还没有这两次提交。此时，一段经过精简、专为演示编造出来的日志可能长这样：

```text
commit 2d7d5d (HEAD -> master)
commit cde831
commit 311eb3 (origin/master)
commit d5d2cc (reallinux/master)
```

这时候我就会执行一次 `git push`，把本地 `master` 的改动推送到 GitHub，让那里的 `origin/master` 追上来。于是最顶部的提交就会显示为：

```text
commit 2d7d5d (HEAD -> master, origin/master)
commit cde831
commit 311eb3
commit d5d2cc (reallinux/master)
```

而 `reallinux/master` 依然会留在后面的某个位置。（而且它会一直待在那里，直到哪天 Linus 屈尊合并了我的改动。）

我的本地 `master` 竟然可以和 `origin` 上的 `master` 不同步，这挺有意思吧？

我们这就到“远程跟踪分支”这一章来一探究竟。

# 远程跟踪分支

我们已经学会了如何创建本地分支并在上面干活，然后合并回 `main` 分支，再 `git push` 到远程服务器上。

本指南的这一部分将试着讲清楚背后到底发生了什么，同时教我们一种把本地分支推送到远程仓库妥善保存的方法。

## 远程仓库上的分支

先来复习一下！

回想一下，你克隆来源的那个远程仓库是你的仓库的一份完整副本。远程仓库上有一个 `main` 分支，因此你的本地克隆上也有一个 `main` 分支。

没错！当你建了一个 GitHub 仓库并把它克隆下来时，其实存在**两个** `main` 分支！

那我们该怎么区分它们呢？

嗯，在你的本地克隆里，我们直接用纯名字来称呼分支。当我们说 `main` 或 `topic2` 时，指的就是我们自己仓库里同名的那个本地分支。

如果我们想谈论远程仓库上的某个分支，就必须用我们之前见过的斜杠表示法，把远程仓库名和分支名一起写出来：

```text
main            # 你本地仓库上的 main 分支
origin/main     # 名为 origin 的远程仓库上的 main 分支
upstream/main   # 名为 upstream 的远程仓库上的 main 分支
zork/mailbox    # 名为 zork 的远程仓库上的 mailbox 分支
mailbox         # 你本地仓库上的 mailbox 分支
```

重要的是，在日常交谈里 `origin/main` 不仅用来指代 `origin` 上的 `main` 分支，**你的本地仓库里实际上就真的有一个名叫 `origin/main` 的分支**。

这就叫做**远程跟踪分支（remote-tracking branch）**。它是远程仓库上 `main` 分支在你本地的副本。你不能直接手动移动本地的 `origin/main` 分支；每当你与远程仓库交互（比如推送或拉取）时，Git 会顺理成章地帮你移动它。

我们把本地机器上的 `main` 分支称为**本地分支（local branch）**，把 `origin` 上的那个称为**上游分支（upstream branch）**。

> *而且后面当我们把某个远程仓库命名为 `upstream` 时，这事儿就会变得有点让人犯迷糊——那种命名方式跟我们这里说的 **upstream branch（上游分支）** 术语完全没关系。*

我想把这件事再强调一遍，帮你彻底记住。

假设你刚刚从 `origin` 克隆了远程仓库，所以你电脑上有这两个分支：

```text
main            # 你本地仓库上的 main 分支
origin/main     # 名为 origin 的远程仓库上的 main 分支
```

当你电脑上有这两个分支时，**这个世界上其实一共有三个分支**：

1. 你电脑上的 `main`。
2. 你电脑上的 `origin/main`。
3. `origin` 那台电脑上的 `main`——通常是另一台电脑，比如 GitHub 上的某台服务器之类的。

注意，前两个全都在你本地电脑的仓库里！

`origin/main` 分支只不过是你电脑**以为**的 `origin` 上 `main` 分支所在的位置。你的电脑是在你上次从 `origin` 拉取（pull）或抓取（fetch）时获得这个信息的。

如果你上次拉取之后，有别人往 `origin` 的 `main` 推送了新内容，那你本地电脑上的 `origin/main` 就不是最新的了。

通常你不需要太操心这件事；当你尝试推送时，如果这期间别人已经推了改动，Git 会提醒你必须先拉取，好把你的 `origin/main` 分支更新到最新。没什么大不了的。

但我还是想把这点摊开来讲清楚，这样你就能对幕后究竟发生了什么建立一个更完整的心智模型。

## 列出远程跟踪分支

还记得 `git branch` 可以列出你现有的分支吗？我们来给它加点料，让你也能看到所有的远程跟踪分支。这在接下来的几节里会很有用。

基本上，我们只要给它加上 `-avv` 选项即可：`a` 代表“all（全部）”（把远程跟踪分支也列出来），第一个 `v` 代表“verbose（详细）”（显示它们各自指向哪个提交），第二个 `v` 代表“更加详细”（显示哪些远程分支映射到哪些本地分支）。

下面是存放本书源码的那个仓库的运行结果：

```text
% git branch -avv
* main                  2d63af5 [origin/main] indexing
  sphinx                cdac325 [origin/sphinx] partial port
  remotes/origin/HEAD   -> origin/main
  remotes/origin/main   2d63af5 indexing
  remotes/origin/sphinx cdac325 partial port
```

我们看到了我的两个本地分支（`main` 和 `sphinx`）。看最上面那两行，方括号里显示的就是远程跟踪分支（`origin/main` 和 `origin/sphinx`）。当我在 `main` 或 `sphinx` 上推送或拉取时，合并的目标就是这两个远程跟踪分支。

此外，下面还列出了关于远程仓库的信息。

第一行关于 `remotes/origin/HEAD` 的内容看起来有点奇怪。它只是指向了 `origin/main`，单纯用来告诉我们：当你克隆这个仓库时，Git 默认会检出的初始分支是 `main`。平时你根本不用去管这一行。

剩下的两行告诉我们，远程跟踪分支 `origin/main` 和 `origin/sphinx` 各自正指向哪个提交。仔细看，它们指向的提交和我们本地的 `main`、`sphinx` 完全一致，说明一切都是同步的。（至少就我们目前所知是这样——也许上次拉取之后别人又往仓库推送了新东西，只是我们还不知道而已。）

## 推送到远程仓库

冷知识：当你推送或拉取时，严格来说你需要指定想要使用的远程仓库和分支。下面这条命令的意思就是：“把我当前所在的分支（大概是 `main`）推送出去，合并到 `origin` 上的 `main` 分支。”

```text
$ git push origin main
```

“等等！我以前从来没这么写过啊！”

原来有一个选项可以让你把这事儿设成自动的。假设你正处在 `main` 分支上，然后运行下面这条命令：

```text
$ git push --set-upstream origin main
$ git push -u origin main             # 一样的效果，简写形式
```

这会做两件事：

1. 把你本地 `main` 上的改动推送到远程服务器（这就是 `push origin main` 那部分干的活）。
2. 记住本地 `main` 分支正在跟踪远程分支 `origin/main`（这就是 `-u` 那部分干的活）。

从那以后，只要你在 `main` 分支上，直接运行：

```text
$ git push
```

就行了，多亏了之前用过的 `--set-upstream`，它会自动推送到 `origin` 上的 `main`（并更新你的 `origin/main` 分支）。

`git pull` 也有同样的选项，不过你只需要在 push 或 pull 时设置一次就够了。

“等等！我也从来没用过 `--set-upstream` 啊！”

那是因为默认情况下，当你克隆一个仓库时，Git 会自动（简直像变魔术一样）帮你把本地分支配置好去跟踪远程仓库的 `main` 分支。

> 取决于你创建仓库的方式，你可能还会看到一个指向 `origin/HEAD` 的引用。想到远程服务器上居然也有一个你能看到的 `HEAD` 引用，可能感觉怪怪的，但在这里它只是指代你克隆该仓库时默认会检出的那个分支。

“好吧，所以你的意思是，我只要照常运行 `git push` 和 `git pull`，把你这一节写的东西全忽略掉就行了？”

嗯……算是吧。差不多。不，才不是呢！我们接下来就要用它来把**其他**分支推送到远程仓库！

## 创建分支并推送到远程仓库

我现在要新建一个名为 `topic99` 的本地分支：

```text
$ git switch -c topic99
Switched to a new branch 'topic99'
```

然后做些改动：

```text
$ vim README.md       # 创建并编辑 README
$ git add README.md
$ git commit -m "Some important additions"
```

在日志里，我们可以看到各个分支都在哪里：

```text
commit 79ddba75b144bad89e1cbd862e5f3b3409f6c498 (HEAD -> topic99)
Author: User Name <user@example.com>
Date:   Fri Feb 16 16:44:50 2024 -0800

    Some important additions

commit 3be2ad2c31b627b431af8c8e592c01f4b989d621 (origin/main, main)
Author: User Name <user@example.com>
Date:   Fri Feb 16 16:14:13 2024 -0800

    Initial checkin
```

`HEAD` 指向 `topic99`，而且就我们所知，它比本地的 `main` 和上游（`origin` 远程仓库上）的 `main` 都领先了一个提交。我们之所以知道这点，是因为它比我们的远程跟踪分支 `origin/main` 领先了一个提交。

现在我们来推送吧！

```text
$ git push
fatal: The current branch topic99 has no upstream branch.
To push the current branch and set the remote as upstream, use

    git push --set-upstream origin topic99

To have this happen automatically for branches without a tracking
upstream, see 'push.autoSetupRemote' in 'git help config'.
```

哎哟。简单来说，我们喊了一声“推！”，Git 回了句：“推哪儿去啊？你还没把这个分支跟远程仓库上的任何东西关联起来呢！”

确实还没关联。现在既没有 `origin/topic99` 这个远程跟踪分支，那个远程仓库上也肯定还没有 `topic99` 分支——至少现在还没有。

解决办法很简单——Git 早就把命令告诉我们了：

```text
$ git push --set-upstream origin topic99
```

这样就搞定了。

此时，假设你推送到了 GitHub，你可以打开该项目的 GitHub 页面，在左上角附近应该能看到类似图 10.1 的画面。

![GitHub 上的两个分支](images/bggit/fig_10_1.png)

如果你点开那个 `main` 下拉按钮，也会在里面看到 `topic99`。你可以选择任意一个分支，在 GitHub 界面里查看它。

## 删除远程跟踪分支

这里可能会出现几种情况：

1. 别人删掉了远程仓库上的某个分支，但你这边对应的远程跟踪分支（你本地克隆里的那个）还留着，你想把它删掉。
2. 你想删掉你本地的远程跟踪分支，同时保持远程仓库上对应的分支不动。
3. 你删掉了自己的远程跟踪分支，并且想把远程仓库上对应的那个分支也一并删掉。

当然，做这些操作之前，最好都先确保你的工作树是干净的。

### 拉取已删除的远程分支

第一种情况非常简单。我们可以让 Git 删除所有在 `origin` 远程仓库上已经不存在的远程跟踪分支：

```text
$ git fetch --prune
```

或者，如果你想指定某个远程仓库：

```text
$ git fetch --prune someremote
```

或者，如果你想修剪（prune）所有远程仓库：

```text
$ git fetch --prune --all
```

### 删除你的远程跟踪分支

在这种情况下，你本地克隆里有一个远程跟踪分支想删掉，但你并不想把它从服务器上删掉。

使用 `-d` 表示删除（delete），`-r` 表示远程（remote）：

```text
$ git branch -dr remote/branch
```

例如：

```text
$ git branch -dr origin/topic99
```

### 删除远程仓库上的分支

最后，假设你已经按照上面的方法删掉了自己本地克隆上的远程跟踪分支，现在你还想把它在远程仓库上也删掉。

（可能有点出人意料）我们要用 `git push` 来完成这件事。

要删除远程仓库上的一个分支，可以这样做：

```text
$ git push someremote --delete branchname
```

例如：

```text
$ git push origin --delete topic99
```

这就完事了！如果你还没删掉本地对应的远程跟踪分支，别忘了顺手删掉。

## 多个远程仓库

你完全有可能同时拥有多个远程仓库。（这在你 fork 了别人的 GitHub 仓库时非常常见。）

在这种情况下，远程跟踪分支是怎么运作的呢？

假设你的主远程仓库照常叫 `origin`，而你又毫无创意地添加了另一个名为 `remote2` 的远程仓库。

这时，有人往 `remote2` 上推送了一个名叫 `foobranch`（稍微有点创意了）的新分支，而你想把它拿到本地。

那你可以这样做：

```text
$ git fetch remote2
remote: Enumerating objects: 15, done.
remote: Counting objects: 100% (15/15), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 12 (delta 6), reused 11 (delta 5), pack-reused 0
Unpacking objects: 100% (12/12), 1.61 KiB | 34.00 KiB/s, done.
From github.com:user/somerepo
 * [new branch]      foobranch -> remote2/foobranch
```

目前一切顺利。我们切换到这个分支：

```text
$ git switch foobranch
branch 'foobranch' set up to track 'remote2/foobranch'.
Switched to a new branch 'foobranch'
```

等等！我们现在跟踪的是 `remote2`？这有点怪啊，因为那是别人的仓库。也许你确实有它的写入权限，而且你就是打算这么干；但更可能的情况是，你也想在自己的仓库里拥有一份这个分支的版本。

你可以再次使用 `-u` 把它推送到你自己的远程仓库：

```text
$ git push -u origin foobranch
```

这就搞定了。

如果你用 `git branch -avv` 查看分支，现在就会看到对应不同克隆的几个 `foobranch` 变体：

```text
foobranch
remotes/origin/foobranch
remotes/remote2/foobranch
```

如果你想让自己的 `origin/foobranch` 与 `remote2` 上的那个保持同步，就得做一系列合并操作：

```text
$ git fetch remote2           # 获取 remote2 的改动
$ git switch foobranch        # 切到要合并进去的分支
$ git merge remote2/foobranch # 合并来自 remote2 的改动
$ git push origin foobranch   # 把改动推送回 origin
```

（当然，如果你之前已经用 `-u` 推送过了，最后 `push` 后面的 `origin foobranch` 可以省略。）

到了这一步，每一个 `foobranch` 应该都指向同一个提交了。

# 文件状态

我们之前已经顺带聊了不少这方面的内容。

如果你新建了一个文件，提交之前必须先用 `git add` 把它加到暂存区。

如果你修改了一个文件，提交之前应该先用 `git add` 把它加到暂存区。

如果你把文件 `foo.txt` 加到了暂存区，在提交之前可以用 `git restore --staged foo.txt` 把它从暂存区撤下来。

很明显，文件可以处于多种不同的“状态”，而我们可以让它们在这些状态之间来回切换。

要想搞清楚一个文件正处于什么状态，以及如何从当前状态“撤销”回去，`git status` 就是你最好的朋友（重命名的情况除外，不过那摊子事儿我们很快就会讲到）。

## Git 中的文件可以处于哪些状态？

一共有四种状态：**未跟踪（Untracked）**、**未修改（Unmodified）**、**已修改（Modified）**和**已暂存（Staged）**。

- **未跟踪（Untracked）**：Git 对这个文件一无所知（例如你刚在工作树里创建了它，还没添加过）。Git 会忽略它，但你会在状态输出里看到它。

  你可以用 `git add` 把它移到已暂存状态，让 Git 知道它的存在。

  或者，如果你不想要这个文件，直接删掉就行；如果你想保留它但仍让 Git 忽略它，可以把它加进 `.gitignore`。

- **未修改（Unmodified）**：Git 知道这个文件，而且它就在仓库里，但自从上次提交以来你没有对它做过任何改动。

  你可以通过修改这个文件（并保存）把它变成已修改状态。

  你可以用 `git rm` 删除这个文件，这会把被删除的文件变成已暂存状态。（等等——删除文件反而会把它放到暂存区？没错！后面再细说。）

- **已修改（Modified）**：Git 知道这个文件，也知道你改过它。它正等着你去暂存这些改动，或者撤销它们。

  你可以用 `git add` 把它变成已暂存状态。

  你可以用 `git restore` 把它变回未修改状态（丢弃你的修改）。

- **已暂存（Staged）**：这个文件已经准备好被包含在下一次提交中了。

  你可以用 `git commit` 执行提交，把它变回未修改状态。

  你可以用 `git restore --staged` 把它从暂存区撤下来，退回已修改状态。

一个新文件被添加到仓库时，通常会经历以下流程：

1. 用户新建一个文件并保存。此时文件处于**未跟踪**状态。
2. 用户用 `git add` 添加该文件。此时文件处于**已暂存**状态。
3. 用户用 `git commit` 提交该文件。此时文件处于**未修改**状态，已经正式成为仓库的一部分，一切就绪。

进入仓库之后，文件典型的生命周期只在第一步有所不同：

1. 用户修改该文件并保存。此时文件处于**已修改**状态。
2. 用户用 `git add` 添加该文件。此时文件处于**已暂存**状态。
3. 用户用 `git commit` 提交该文件。此时文件处于**未修改**状态，已经正式成为仓库的一部分，一切就绪。

请记住，一次提交通常包含对多个不同文件的多种改动。所有这些文件都会在执行那一次提交之前被添加到暂存区。

下面是一份状态转换方式的部分清单：

- **未跟踪** → `git add foo.txt` → **已暂存**（标记为“new file”）
- **已修改** → `git add foo.txt` → **已暂存**
- **已修改** → `git restore foo.txt` → **未修改**
- **未修改** → 编辑 `foo.txt` → **已修改**（用你最喜欢的编辑器）
- **已暂存** → `git commit` → **未修改**
- **已暂存** → `git restore --staged` → **已修改**

再强调一次，`git status` 通常会直接给出如何撤销某个状态变更的建议。

## 从未修改到未跟踪

`git rm` 有一个变体用法，可以告诉 Git 把文件从仓库里移除，但在工作树里把它原封不动地留下来。也许你想保留这个文件，只是不想再让 Git 跟踪它了。

要实现这一点，你需要使用 `--cached` 选项。

下面这个例子把 `foo.txt` 从仓库中移除，但仍将它保留在我们的工作树中：

```text
$ ls
foo.txt

$ git rm --cached foo.txt
rm 'foo.txt'

$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        deleted:    foo.txt

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        foo.txt

$ ls
foo.txt
```

在 `status` 输出中可以看到，Git 已经把该文件的删除操作放进了暂存区，同时又提示这个文件依然存在且处于未跟踪状态。紧接着运行 `ls` 也证实了这个文件确实还在。

此时你可以执行提交，提交之后该文件就会处于**未跟踪**状态。

## 同时处于多种状态的文件

一个文件其实在某种意义上可以同时处于多种状态。说得更严谨一点，就是同一个文件的不同副本可以分别处于不同的状态。举个例子，你可能在暂存区里放着这个文件的一个版本，同时在工作树里又有带着不同修改的另一个版本。从技术上讲，它们其实是不同的文件，因为里面的数据并不一样。

只要记住一点：当你暂存一个文件时，它实际上是把那个文件**当下那一刻**的**副本**放进了暂存区。没人拦着你随后再去工作树里修改这个文件，于是就会出现下面这种情况——文件的一个版本躺在暂存区里等着提交，而工作树里的另一个版本又多了些还没暂存的新改动：

```text
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   foo.txt

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working
  directory)
        modified:   foo.txt
```

你可以再次 `add` 它，用工作树里的版本覆盖暂存区里的版本。此外，`restore` 的各种咒语也能以不同方式操作这些文件。去查查 `git restore` 的 `--staged` 和 `--worktree` 选项吧。

怎么在这些并存的状态之间来回折腾文件，我就留作读者的课后练习了，但我至少想让你知道有这么回事。

# 使用 Diff 比较文件

强大的 `git diff` 命令可以为你展示两个文件或两次提交之间的差异。我们在开头简要提过它，但在这里我们要更深入地挖掘一下它能做的各种事情。

一开始看它的输出确实不太友好，但用久了你就会习惯的。我最常见的用法就是快速扫一眼，好想起来自己在工作树里到底改了什么，从而知道该把什么加到暂存区、提交说明又该怎么写。

## 基本用法

最基本的用法是：你在工作树里修改了一些文件，想看看原来是什么样、你又改了什么。

举个例子，假设我修改了 `hello.py` 文件（但还没暂存）。我可以这样查看自己改了什么：

```text
$ git diff
diff --git a/hello.py b/hello.py
index 4a8f53f..8ee1fe4 100644
--- a/hello.py
+++ b/hello.py
@@ -1,4 +1,8 @@
 def hello():
-    print("Hello, world!")
+    print("HELLO, WORLD!")
+
+def goodbye():
+    print("See ya!")

 hello()
+goodbye()
```

这屏幕上都是些什么玩意儿？那还用说，简直是一团完全看不懂的乱麻！

**全书完**

好啦，深呼吸，我们一起来把它弄明白。

既然输出里到处都糊着 `hello.py`，我们完全可以放心地断定，这里说的就是这个文件。如果差异涉及多个文件（比如你在比较两次提交），每个文件在输出里都会有各自独立的一段。

> `index` 这一行包含的是 blob 哈希值和文件权限。blob 哈希值就是被比较的两个状态下该特定文件的哈希值。你通常完全不用操心这一行——甚至可能一辈子都不用操心。

在那之后有两行，用来说明文件的旧版本 `a/hello.py` 用减号标记，而新版本（也就是你还没暂存的那个版本）`b/hello.py` 用加号标记。

接着我们看到了 `@@ -1,4 +1,8 @@`。这表示展示的是旧版本中的第 1–4 行，以及新版本中的第 1–8 行。（所以很明显，我们在这里至少新增了几行。）

最后，我们终于来到整件事的核心干货——到底改了什么？记住旧版本是减号、新版本是加号，我们再只看差异的那一部分：

```text
 def hello():
-    print("Hello, world!")
+    print("HELLO, WORLD!")
+
+def goodbye():
+    print("See ya!")

 hello()
+goodbye()
```

规则如下：

- 如果一行前面带 `-`，表示这一行在旧版本里长这样。
- 如果一行前面带 `+`，表示这一行在修改后的新版本里长这样。
- 如果一行前面什么都没带，表示这一行在两个版本之间没有变化。

> **diff 不会把文件的所有行都显示给你看！**它只显示改动的部分以及周围的几行上下文。如果文件的不同位置都有改动，中间未改动的部分在 diff 中会被直接跳过。

另一种理解 diff 的方式是：带 `-` 的行是被删掉的，带 `+` 的行是被新增的。

## 对暂存区进行差异比较

如果你已经把一些东西加到了暂存区，想拿它和上一次提交做差异比较，怎么办？

只敲 `git diff` 什么都不会显示！

为什么？因为默认情况下，`diff` 显示的是**工作树与暂存区之间的差异**。你刚刚才把那个文件暂存进去，也就是把它从工作树复制到了暂存区，所以两者现在一模一样。因此 diff 显示没有任何差异。

那我们该怎么把暂存区和上一次提交做比较呢？

答案超级简单：`git diff --staged`[^21]。完事。

不过我想借这个小节稍微深挖一下背后发生了什么，帮你加深对这套机制的理解。

心智模型时间到！

姑且认为下面这两件事是真的。至于它们在底层是不是真的，其实根本不重要。

> “这只是一个模型而已。”
> — Patsy，《巨蟒与圣杯》（Monty Python and the Holy Grail）

1. 暂存区里保存着你当前提交中**所有**未修改文件的**副本**。
2. `git status` 或 `git diff` 只显示工作树和暂存区之间存在差异的文件。

所以，如果你没有任何修改，`git diff` 就不会显示任何差异，因为暂存区和工作树是一样的。

现在，如果你在工作树里修改了一个文件，再运行 `git diff`，你**就会**看到改动，因为工作树和暂存区不一样了。

但随后如果你把修改过的文件添加到暂存区，暂存区和工作树就又变得一模一样了。于是 `git diff` 又不会显示任何差异。

`git diff` **总是**拿工作树和暂存区做比较。（除非你明确指定比较某些提交——见下文。）而在这种情况下，你刚把修改过的文件加进暂存区，它跟工作树完全一致，所以没有差异。

对比一下另一种情况：你修改了工作树，但**还没有**把文件加到暂存区。这时，暂存区里的文件还跟上一次提交一模一样，而这跟你的工作树不同。所以 `git diff` 就会显示出差异。

那好吧……如果你**就想**把暂存区里的东西和上一次提交做比较呢？也就是说，你不是想比较工作树和暂存区，而是想比较暂存区和 `HEAD`？

回到刚才的包袱答案：

```text
$ git diff --staged
```

这就搞定了。它会运行暂存区与上一次提交之间的差异比较，把你已经暂存的改动展示给你看。

## 更多 Diff 的有趣用法

我们来快速过一遍用 diff 能玩的各种花样。

### 比较任意提交或分支

你能做的远不止比较工作树或暂存区。实际上，你可以比较任意两次提交，这会展示它们之间的所有差异。

例如，如果你知道提交哈希，可以直接比较它们：

```text
$ git diff d977 27a3
```

或者用两个分支名：

```text
$ git diff main topic
```

或者混搭着用：

```text
$ git diff main 27a3
```

或者用 `HEAD`：

```text
$ git diff HEAD 27a3
```

或者用相对 `HEAD` 的表示法……下面这条会比较 `HEAD` 的前一次提交和 `HEAD`：

```text
$ git diff HEAD^ HEAD
```

下面这条则会比较 `HEAD` 往前第 4 次提交和往前第 3 次提交：

```text
$ git diff HEAD~4 HEAD~3
```

### 差异比较的顺序

下面这两种写法都是合法的 diff，但它们给出的结果不一样（正好相反）：

```text
$ git diff main topic
$ git diff topic main
```

一种理解方式是把它看作：

```text
$ git diff FROM TO
```

意思是：“嘿，Git，告诉我从提交 `FROM` 变到提交 `TO` 需要做哪些改动。”

假设我建了个 `foo.md` 文件，里面只有一行 `First` 并提交了；然后我用 `Second` 覆盖了它，又提交了一次。

在这个例子里，我可以问：“从 `HEAD` 的前一次提交变到 `HEAD` 提交，我得改些什么？”

```text
$ git diff HEAD^ HEAD
diff --git a/foo.md b/foo.md
index d00491f..495a7e9 100644
--- a/foo.md
+++ b/foo.md
@@ -1 +1 @@
-First
+Second
```

它告诉我，要从 `HEAD` 的前一次提交变到 `HEAD`，我需要删掉 `First` 并加上 `Second`。

但如果我把顺序反过来，问：“从 `HEAD` 变回 `HEAD` 的前一次提交，我得改些什么？”我就会得到相反的结果：

```text
$ git diff HEAD HEAD^
diff --git a/foo.md b/foo.md
index 495a7e9..d00491f 100644
--- a/foo.md
+++ b/foo.md
@@ -1 +1 @@
-Second
+First
```

这里它告诉我，要变回 `HEAD` 的前一次提交，我得删掉 `Second` 并加上 `First`。

所以请记住，`git diff FROM TO` 告诉你的是从 `FROM` 提交变到 `TO` 提交需要做的改动。

### 与父提交进行差异比较

我们刚才展示过这个例子：

```text
$ git diff HEAD~4 HEAD~3
```

不过既然 `HEAD~4` 是 `HEAD~3` 的父提交，这里有没有什么简写可以用呢？有！

```text
$ git diff HEAD~4 HEAD~3
$ git diff HEAD~3^!       # 一样的效果！
```

只要你想把某个提交和它的父提交做比较，都可以用这种写法——它本质上就是在展示那一次特定提交里到底改了什么。

```text
$ git diff HEAD^!
$ git diff HEAD~3^!
$ git diff main^!
$ git diff 27a3^!
```

### 更多上下文

默认情况下，`git diff` 会在改动周围显示 3 行上下文。如果你想多看几行，比如 5 行，可以使用 `-U` 选项：

```text
$ git diff -U5
```

### 只看文件名

如果你只想要一份发生了变动的文件列表，可以使用 `--name-only` 选项：

```text
$ git diff --name-only
```

### 忽略空白字符

有时候你的源代码里可能会出现制表符（Tab）和空格混用的惨剧，那总是让人非常痛苦。老司机忠告：只选其中一种，并强迫团队里的其他人也统一标准，违者请吃午饭。

不过你可以让 `git diff` 在比较时忽略空白字符：

```text
$ git diff -w
$ git diff --ignore-all-space   # 一样的效果
```

### 只比较特定文件

你可以只对特定文件做 diff。

一种方法是把文件名放在 `--` 后面：

```text
$ git diff -- hello.py
$ git diff -- hello.py another_file.py
```

你也可以在 `--` 前面指定提交或分支：

```text
$ git diff somebranch -- hello.py
```

这会把工作树里的 `hello.py` 和 `somebranch` 上的版本进行比较。

或者你也可以给出两个提交或分支，比较那个文件在两者间的差异：

```text
$ git diff main somebranch -- hello.py
```

最后，你还可以用通配符加单引号来限定文件扩展名：

```text
$ git diff '*.py'
```

这只会对 Python 文件进行差异比较。

### 分支间的差异

这是比较两个分支时一种很有意思的玩法。

我们前面已经展示过如何比较两个分支各自指向的提交：

```text
$ git diff branch1 branch2
```

但有时候，你想知道的是**自从两个分支分叉以来**，某个分支里发生了哪些变化。

也就是说，你不想知道 `branch1` 和 `branch2` **现在**有什么不同（那是上面那条命令给你的结果）。

你想知道的是：`branch2` 添加或删除了哪些 `branch1` 并没有改动的东西。

要看到这个，你可以使用下面这种表示法：

```text
$ git diff branch1...branch2
```

它的意思是：“将 `branch1` 和 `branch2` 的共同祖先与 `branch2` 进行差异比较。”

换句话说，就是告诉我所有在 `branch2` 上所做的、而 `branch1` 尚不知情的改动；别给我看 `branch1` 自从分叉之后自己改的那些东西。

## 差异工具（Difftool）

我知道 diff 的输出很难看懂。我建议你多练练，我本人就是活生生的例子——只要练得够多，这些输出就会变得清晰可辨，最终甚至会变得很好读，虽然你现在可能很难想象。但它真的会！

话虽如此，市面上还是有很多第三方工具可以让差异查看变得更加轻松，而且 Git 原生支持调用这些工具。你可以在“Difftool”那一章了解更多。

# 重命名与删除文件

这一章是“文件状态”的延伸，所以务必先读完那一章！

另外，我在本章里会交替使用**重命名（rename）**和**移动（move）**这两个词，意思是一样的。“移动”这个概念稍微强大一点，因为它不仅能重命名，还能把文件移到其他目录里。之所以特别提一下，是因为用来重命名的命令就叫 `git mv`。

## 重命名文件

你当然可以用操作系统的重命名命令来给文件改名，但如果文件在 Git 仓库里，最好用 `git mv`，这样 Git 才能完全掌握发生了什么。

在这件事上，Git 的提示反而让人越看越迷糊。

我们来把 `foo.txt` 重命名为 `bar.txt`，然后看看状态：

```text
$ git mv foo.txt bar.txt
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        renamed:    foo.txt -> bar.txt
```

所以 Git 知道文件被重命名了，而且已经把这个文件移到了暂存区。就像这样：

- **未修改** → `git mv foo.txt bar.txt` → **已暂存**（标记为“renamed”）

如果我们查看目录，会发现目录里的文件也确实已经被重命名为 `bar.txt` 了。

如果此时我们做一次提交，这个文件在仓库里就正式重命名了。搞定。

但如果我们想撤销这次重命名呢？

Git 建议用 `git restore --staged` 来救场……可该传哪个文件名呢？旧的还是新的？撤完之后又该怎么办？事实证明，虽然你确实可以先用 `git restore`，再配合好几条其他命令把它撤销掉，但在这种情况下，你大可直接无视 Git 的建议，改看下面这一节。

## 从暂存区撤销重命名

只要记住这一句：**撤销已暂存的重命名，最简单的方法就是反向重命名回去。**

假设我们刚重命名完，处于下面这个状态：

```text
$ git mv foo.txt bar.txt   # 把 foo.txt 重命名为 bar.txt
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        renamed:    foo.txt -> bar.txt
```

撤销这一改动最简单的办法就是这样做：

```text
$ git mv bar.txt foo.txt   # 把它重命名回 foo.txt
$ git status
On branch main
nothing to commit, working tree clean
```

瞧，搞定了。

总结一下，重命名文件的方法是：

- **未修改** → `git mv foo.txt bar.txt` → **已暂存**
- **已暂存** → `git commit` → **未修改**

而撤销已暂存的重命名，就是把它重命名回原来的样子：

- **已暂存** → `git mv bar.txt foo.txt` → **未修改**

## 删除文件

你当然可以用操作系统的删除命令来删文件，但如果它们在 Git 仓库里，最好用 `git rm`，这样 Git 才能完全掌握情况。

不过接下来发生的事可能看起来有点奇怪。

假设我们有一个已经提交过的 `foo.txt` 文件，现在我们决定把它删掉：

```text
$ git rm foo.txt
rm 'foo.txt'        # 这是 Git 的输出
```

这会真的把文件删掉——如果你去目录里看，它已经不见了。

但我们来看看状态：

```text
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        deleted:    foo.txt
```

也就是说，这个刚被删掉的文件现在处于**已暂存**状态。仔细一想这也合情合理，因为工作树（文件已经没了）和暂存区（文件还在）之间现在有了“差异”。

如果此时我们做一次提交，文件就彻底删除了。搞定。

## 从暂存区撤销删除

但如果我们想撤销这个已删除文件的暂存状态呢？像往常一样，输出里提示了可以用 `git restore --staged` 把它弄回来。

我们来试试：

```text
$ git restore --staged foo.txt
$ git status
On branch main
Changes not staged for commit:
  (use "git add/rm <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working
  directory)
        deleted:    foo.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

嗯哼。“Changes not staged for commit（尚未暂存以备提交的变更）”代表的是处于**已修改**状态的文件。这意味着 `foo.txt` 被“修改”了——在这个语境下，“修改”其实是“删除”的一种更委婉的说法。

所以我们已经从已暂存状态退回到了已修改状态。可四下看看，文件还是不见踪影啊！我要把我的文件找回来！

我们需要把它变回**未修改**状态，而 Git 在状态信息里又一次贴心地提示了方法：`git restore`。我们来试试：

```text
$ git restore foo.txt
$ git status
On branch main
nothing to commit, working tree clean
```

Git 告诉我们这里已经没有已修改的文件了。我们来看看是不是真的：

```text
$ ls foo.txt
foo.txt
```

它就在那儿，安然无恙地回来了。

所以，删除一个已提交文件的流程，只是我们之前学过的流程的一个变体：

- **未修改** → `git rm foo.txt` → **已暂存**
- **已暂存** → `git commit` → 文件现在已经没了

而只要删除操作还没有提交，你就可以用撤销其他文件状态的同样方式来撤销删除：

- **已暂存** → `git restore --staged foo.txt` → **已修改**
- **已修改** → `git restore foo.txt` → **未修改**

## 从更早的提交中恢复已删除的文件

如果有一个文件是很久以前就被删掉的，现在你想把它找回来，怎么办？

1. 找到那个文件还存在时的提交哈希。
2. 从那次提交中恢复这个文件。

假设你还记得这个文件的名字；如果不记得，你就得用 `git log --name-only` 苦哈哈地翻日志，直到把它找出来为止。

不过假设你知道名字。这种情况下，你可以这样查看那个已删除文件的提交日志（假设我们要找的文件是 `foo.txt`）：

```text
$ git log -- foo.txt
commit 97bdb61727f7515d6953c965f56ef8329585f348
Author: User <user@example.com>
Date:   Sun Jan 12 11:08:33 2025 -0800

    Removed due to horrid commit messages

commit 1c9bf4514ee90a0e65fb9b0a916765bb6c78dee6
Author: User <user@example.com>
Date:   Sun Jan 12 11:08:33 2025 -0800

    Add the barfsplant

commit cc7a1940f13fca9092dbe9ce4a8e9012babd9314
Author: User <user@example.com>
Date:   Sun Jan 12 11:08:33 2025 -0800

    Initial splungification
```

这里我们看到了大名鼎鼎的 `foo.txt` 的全部历史。

我们看到它是在提交 `97bdb` 里被删掉的。所以从那次提交里恢复没有任何意义（到那时候它已经没了！）。但就在它**之前**的那次提交（`1c9bf`），保存着 `foo.txt` 被删掉之前的最新版本。那大概就是我们想要的。（当然，如果你想往更早的时间回溯，选更早的提交也行——没人规定不可以。）

恢复起来也很简单：

```text
$ git restore --source=1c9bf foo.txt
$ ls foo.txt
foo.txt
```

它回来啦！不过它现在处于什么状态呢？

```text
$ git status
On branch main
Untracked files:
  (use "git add <file>..." to include in what will be committed)
        foo.txt
```

它甚至还没被添加进暂存区。所以如果你想让它真正起死回生，就得像对待一个全新文件那样去添加并提交它。

## 关于删除机密信息的说明

我们已经看到，哪怕某个东西在提交后又被删掉了，也依然有可能把它复活回来。

现在，假设你提交了一段长这样的代码：

```text
MASTER_PASSWORD_FOR_THE_ENTIRE_COMPANY=pencil
```

然后你又犯下了把它推送出去的弥天大错。

这已经够糟的了，但假设情况更糟——你把它推到了 GitHub 上一个公开可见的仓库里。

现在全世界都知道你的密码了！你完蛋了！

“等等！我赶紧把它删掉再推一次，肯定没人注意到！”

不行。公司可冒不起这个险。任何人都可以克隆这个仓库，然后翻看历史记录把删掉的文件找出来。唯一的补救办法就是立刻修改那个密码——全公司范围都得改。这是****必须****要做的。你的老板此刻可一点都笑不出来。

> **千万、千万不要把机密信息提交到 Git 里。**用 dot-env[^22]文件，或者随便用什么别的办法，总之千万别把机密提交进去。

我们把这次事故的严重程度稍微调低一点。假设你推送到了 GitHub，但那是一个私有仓库。这依然挺糟糕的。你得指望所有拥有访问权限的人都靠得住，还得指望这个仓库的任何克隆副本永远不会落到公司外部人员或者任何心怀不满的员工手里。唯一的补救办法还是修改那个密码。

好吧，我们再把严重程度调低一点。假设你把密码提交到了自己的本地仓库，**但还没有推送出去**。

这下我们就有办法补救了，因为除了你之外根本不可能有别人看过这段代码。你没推送，所以别人不可能拉取过。不过我们不在这里展开讲；如何在推送之前修复这个文件，请参阅“修补提交（Amending Commits）”那一章。

# 跨分支协作

假设你在一个程序员团队里，大家都能访问同一个 GitHub 仓库。（团队里某个人拥有这个仓库，并把你们所有人都添加成了协作者[^23]。）

> 我会用**协作者**（collaborator）这个词来指代“被你授予了仓库写入权限的人”。

你们该如何安排工作流程，才能尽可能减少冲突呢？

有好几种做法。

- 每个人都是这个仓库的协作者，并且：
  - 所有人都使用同一个分支，通常是 `main`，或者
  - 每个人使用自己的远程跟踪分支，并定期与 `main` 分支合并，或者
  - 每个人使用自己的远程跟踪分支，并定期与一个开发分支合并，而开发分支本身则会在每次正式发布时定期合并进 `main`。
- 或者每个人都有自己的仓库（彼此不是同一个仓库的协作者），并且：
  - 每个人使用**拉取请求**（pull request）或其他同步方式，把各自仓库里的改动合并进其他开发者的仓库。

我们会在本章先看前面几种方式，至于拉取请求，我们留到后面再聊。

在 Git 团队协作这件事上，没有放之四海而皆准的唯一方案，下面介绍的方法完全可以与本地主题分支、单人多条远程跟踪分支等任意混搭。很多时候，管理层会有他们想采用的协作方式——可能是本节提到的某一种，也可能是某种变体，甚至可能是完全不同的方案。

不管怎样，作为学习者，最好的策略就是先熟练掌握各种工具（分支、合并、解决冲突、推送、拉取、远程跟踪分支），然后在最合适的地方灵活运用它们。

刚开始的时候，你对“什么地方最合适”的直觉可能不会百发百中，但这通常不至于致命，你会在实战的摸爬滚打中慢慢悟出经验来的。

> “好极了，又是一次他×的‘学习经历’。”
> — 我老妈的原话

最后说明一下，下面所有例子我都会用 GitHub，但你完全可以换成其他任何服务器或托管服务作为远程仓库。

## 沟通与分工

Git 救不了糟糕的沟通。在共享项目中尽量减少冲突的唯一办法，就是与团队充分沟通，并以互不冲突的方式把不同任务清晰地分配给不同的人。

一般来说，不应该让两个人同时编辑同一个文件的同一部分，甚至最好连同一个文件的任何部分都别同时编辑。这更像是一条指导原则而非死规定，但只要你遵守它，你就永远不会遇到合并冲突。

正如我们之前看到的，遇到合并冲突并不是世界末日，但能直接避免的话，日子肯定舒坦得多。

核心要点：如果团队里没有良好的沟通和合理的任务分配，你们就完蛋了。制定一个谁也不会踩到谁脚趾的计划，并严格执行下去。

## 方案：所有人共用一个分支

这种方式非常简单。每个人都拥有仓库的推送权限，并且所有的工作都在 `main` 分支上进行。

优点：

- 搭建起来超级简单。
- 概念上没什么需要费心记住的东西。
- 只要一推送，所有协作者立刻就能看到全部改动。

缺点：

- 更容易发生合并冲突。
- 除非你使用变基（后面会详细讲），否则历史里会冒出一大堆合并提交。
- 你不能把还不能运行的代码推送上去，因为那会把所有人的环境都搞崩。

初始配置：

- 由一个人创建 GitHub 仓库。
- 仓库所有者把所有团队成员都添加为协作者。
- 每个人克隆这个仓库。

工作流程：

- 将任务分配给各位协作者，任务之间应尽量互不重叠。
- 每个人定期拉取 `main`，并解决可能出现的合并冲突。
- 每个人把自己的工作推送到 `main`。

在现实中，这种做法大概只适用于非常小的团队，比如最多三个人，且成员之间沟通频繁又顺畅。如果你在学校里做小型团队项目，这种方式可能完全够用了，但我还是建议尝试一下其他方案，权当积累经验。

其他方案也没复杂多少，但能给你大得多的灵活性。

## 方案：每个人使用自己的分支

在这种场景下，我们把 `main` 视为可正常运行的稳定代码，把各位贡献者的个人分支视为干活的地方。当某位贡献者把自己的代码调通后，再把它合并回 `main`。

优点：

- 你可以在自己的分支上安心干活，不用担心搞乱别人的工作。
- 你可以提交尚未完工、还跑不起来的代码，因为别人看不到。（比如一天快下班了，你想把写了一半的代码推送上去做个备份。）
- 合并冲突的可能性更小，因为合并的频率比所有人直接往 `main` 提交要低得多。

缺点：

- 如果你的分支偏离 `main` 太远，合并起来可能会很痛苦。
- 除非你使用变基和压缩（squash），否则你在分支上的零碎进度提交可能会用一大堆小提交“污染” `main` 的提交历史。

初始配置：

- 由一个人创建 GitHub 仓库。
- 仓库所有者把所有团队成员都添加为协作者。
- 每个人克隆这个仓库。
- 每个人创建自己的分支，可以直接用自己的名字命名。
- 每个人把自己的分支推送到 GitHub，使其成为远程跟踪分支。（这样做是为了在推送时把你的工作有效备份到 GitHub 上。）

工作流程：

- 将任务分配给各位协作者，任务之间应尽量互不重叠。
- 当协作者完成自己的任务后，他们会：
  - 在自己的分支上把所有东西都测试一遍。
  - 把最新的 `main` 合并进自己的分支；先拉取一下，确保拿到的是最新版本。（如果期间没有其他人合并过 `main`，该协作者手里可能本来就是最新的 `main`，Git 会提示无事可做，这很正常。）
  - 再次测试所有内容，必要时进行修复。
  - 把能正常工作的分支合并进 `main`。
  - 推送。
    - 如果在你测试期间有别人修改了 `main`，Git 会抱怨你必须先拉取才能推送。如果此时发生冲突，你必须先解决冲突、重新测试，再推送。同时你还需要把 `main` 合并回自己的分支，让个人分支保持最新。

一开始的分支结构看起来会像图 14.1 这样，所有协作者都从 `main` 上拉出了自己的分支。

![协作者们从 `main` 分出各自的分支。](images/bggit/fig_14_1.png)

假设 Chris（在 `chris` 分支上）完成了工作，想让其他贡献者看到这些改动。这时候就可以合并进 `main` 了，如图 14.2 所示。

![Chris 将分支合并回 `main`。](images/bggit/fig_14_2.png)

之后，其他贡献者只要拉取 `main`，就能看到这些改动了。

## 方案：所有人都合并到 `dev` 分支

在这种场景下，我们把 `main` 当作对外分发的正式发布代码，通常会打上发布版本号标签；而把一个 `dev` 分支当作可运行但尚未发布的代码。和前一种方案一样，每个开发者都有各自用于开发的分支。

核心思路其实就是维护两个可运行版本的代码：

1. 位于 `main` 上的公开正式发布版。
1. 位于 `dev` 上的私有内部开发版。

当然，除此之外，每位协作者还有各自的分支。

另一种理解方式是：我们在 `dev` 上维护一个适合用来测试的内部构建版本，等一切准备就绪后，我们就给它“开光加冕”，合并进 `main`。

因此，来自各个开发者分支的改动会频繁合并到 `dev` 中，而每隔一段时间，就会有一次从 `dev` 到 `main` 的合并。

**开发者永远不要直接往 `main` 合并！**这项操作通常由承担管理角色的人来执行。

![在 `dev` 分支上开展工作。](images/bggit/fig_14_3.png)

整体流程如图 14.3 所示。这张图信息量有点大，但请注意看：Bob 和 Alice 只会把他们的工作合并到 `dev` 分支，然后每隔一段时间，他们的经理会把 `dev` 分支合并到 `main`，并给那个提交打上发布版本号标签。

优点：

- 拥有“每人一个分支”方案的所有优点。
- 你有一条内部开发分支，可以随时从上面打出完整的构建包，供内部或外部测试使用。

缺点：

- 复杂度和管理成本稍微高一点。
- 如果你的分支偏离 `dev` 太远，合并起来可能会很痛苦。
- 如果 `dev` 分支偏离 `main` 太远，合并起来也可能会很痛苦。
- 除非你使用变基，否则你在分支上的零碎进度提交可能会用一大堆小提交“污染” `dev` 和 `main` 的提交历史。

初始配置：

- 由一个人创建 GitHub 仓库。
- 仓库所有者把所有团队成员都添加为协作者。
- 所有者创建 `dev` 分支。
- 每个人克隆这个仓库。
- 每个人创建自己的分支，可以直接用自己的名字命名。
- 每个人把自己的分支推送到 GitHub，使其成为远程跟踪分支。（这样做是为了在推送时把你的工作有效备份到 GitHub 上。）

工作流程：

- 将任务分配给各位协作者，任务之间应尽量互不重叠。
- 当协作者完成自己的任务后，他们会：
  - 在自己的分支上把所有东西都测试一遍。
  - 把最新的 `dev` 合并进自己的分支；先拉取一下，确保拿到的是最新版本。（如果期间没有其他人合并过 `dev`，该协作者手里可能本来就是最新的 `dev`，Git 会提示无事可做，这很正常。）
  - 再次测试所有内容，必要时进行修复。
  - 把能正常工作的分支合并进 `dev`。
  - 推送。
    - 如果在你测试期间有别人修改了 `dev`，Git 会抱怨你必须先拉取才能推送。如果此时发生冲突，你必须先解决冲突、重新测试，再推送。同时你还需要把 `dev` 合并回自己的分支，让个人分支保持最新。

管理者工作流程：

- 协调所有开发者，把 `dev` 上的候选发布版本测试完毕、准备就绪。
- 将该候选发布版本（某个提交）从 `dev` 合并到 `main`。
- 可选地给 `main` 上的这个提交打上版本号标签。

# 变基：移动提交

我要先从变基的第一铁律说起：**永远不要对已经推送出去的内容执行变基。**也就是说，只对别人还没见过的本地改动做变基。变基完成之后再推送就没问题。

这更像是一条指导原则而非死规矩——只要你**完全明白后果**，其实也可以对已经推送的内容做变基。不过那通常不是什么美妙的局面，所以一般还是尽量避免为好。

原因在于，变基会**重写历史**。这会让你的提交历史与那些已经克隆了旧历史的其他开发者脱节，后续同步起来会相当折腾。

Git 里还有其他一些命令也会重写历史。通用的原则是：对于任何已经推送出去的内容，永远不要重写历史——除非你真的清楚自己在干什么。

## 与合并的对比

在我们兴致勃勃地大谈变基之前，先快速复习一下合并。这里把之前的一个例子稍作变体，如图 15.1 所示，我们有两条分叉的分支。假设你正在 `topic` 分支上工作。

![两条分叉的分支。](images/bggit/fig_15_1.png)

这时你听说有人在 `main` 上做了改动，你想把那些改动同步到自己的 `topic` 分支里，但暂时还不打算把你的改动合进 `main`。

此时，如果我们想把 `main` 的改动整合进 `topic`，使用合并的做法是再创建一个新提交，即**合并提交**（merge commit）。这个合并提交包含来自两个父提交的改动（在这个例子里，标记为 `(2)` 和 `(4)` 的提交就是它的两个父提交），并把它们合成为一个新的提交，即图 15.2 中标记为 `(5)` 的那个提交。

如果此时查看日志，我们就能在 `topic` 分支上看到图中所有其他提交的改动。

到这一步就已经搞定了。它行得通，也达到了我们的目的。合并完全是解决这个问题的正当方案。

![合并后的两条分叉分支。](images/bggit/fig_15_2.png)

不过，用合并也有几个小缺点。你看，我们本来只是想把 `main` 上最新的东西拿到自己分支里用一下，并不真想多制造一个提交。可结果却多出了一个大家都能看到的新提交。

不仅如此，现在提交图里出现了一个环路，提交历史看起来比我们期望的稍微绕了一点。

要是能直接把 `topic` 上的提交 `(3)` 和 `(4)` 拎出来，以某种方式把它们的改动直接应用到 `main` 的 `(2)` 上面，那该多好啊！也就是说，我们能不能假装 `topic` 一开始不是从 `(1)` 分出来的，而是从 `(2)` 分出来的呢？

毕竟，如果当初就是从 `(2)` 分出来的，那我们自然就已经拥有想要的 `main` 改动了。

我们需要的，是一种把我们的提交倒回分叉点 `(1)`，再重新应用到提交 `(2)` 上的方法。换句话说，我们 `topic` 分支的基底（base）原本是提交 `(1)`，现在需要把它换到另一个基底——提交 `(2)`。我们要把它**变基**（rebase）到提交 `(2)` 上！

## 它是如何运作的

那就照这么做吧。我们把在提交 `(3)` 中做的改动取出来，应用到 `main` 的提交 `(2)` 上。这会创建一个全新的提交，同时包含提交 `(2)` 和提交 `(3)` 的改动。（重要的是，这个提交以前并不存在；之前从来没有任何提交同时包含 `(2)` 和 `(3)` 的改动。）我们把这个新提交称为 `(3')`（读作“three prime”），因为它包含了我们在 `(3)` 中所做的改动。

接着，我们对提交 `(4)` 做同样的事。把旧提交 `(4)` 的改动应用到 `(3')` 上，生成一个新提交 `(4')`。

这样操作之后，我们就得到了图 15.3。

![将 `topic` 分支变基到 `main` 上。](images/bggit/fig_15_3.png)

看，`(3')` 和 `(4')` 现在都已经变基到 `main` 上面了！而且 `topic` 分支现在也包含了来自 `main` 分支的提交 `(2)`！

再强调一次，这两个新提交包含的改动与你原本在提交 `(3)` 和 `(4)` 里做的一模一样，只不过现在它们被应用到了 `main` 的提交 `(2)` 之上。因此代码内容必然有所不同，因为它现在融合了 `main` 的改动。这意味着你的旧提交 `(3)` 和 `(4)` 实际上已经没了，变基用两个包含相同改动、但基底不同的新提交替换了它们。

> **我们刚刚改写了历史。**本章开头提到“重写历史”时，指的就是这件事。试想一下，如果另一个开发者手里拿着你旧的提交 `(3)` 和 `(4)`，并基于它们做了自己的新提交，结果你这边一变基，相当于把 `(3)` 和 `(4)` 给抹掉了。现在你的提交历史跟那个开发者的对不上了，接下来收拾烂摊子的时候可就有各种“乐趣™”等着你们了。
>
>
>   只要你只对尚未推送的提交做变基，就永远不会惹出麻烦。但如果其他开发者已经拿到了你的提交副本（因为你早就推送了，而他们也拉取了），就千万别对那些提交做变基！

## 什么时候该用变基？

这事没有死规定。有些团队会定下规矩，要求大家一律用变基，这样提交历史看起来更干净利落（没有合并提交，没有分叉环路）。

另一些团队则会要求一律用合并，以保留完整的历史原貌。

## 拉取并变基

如果你还记得很早以前讲过的内容，拉取（pull）实际上包含两个操作：**获取**（fetch）和**合并**（merge）。

fetch 会从远程仓库下载所有新数据，但不会把任何内容合并到你的分支或工作树中。所以执行 fetch 之后，你本地看不到任何变化。

而 pull 紧接着会执行一次标准合并，这样你就能在本地分支里看到远程跟踪分支上的改动了。

所以，假设一切都已经配置好，且你当前位于 `main` 分支，当你执行：

```text
$ git pull
```

Git 实际上干的事差不多是这样的：

```text
git fetch                # Get all the information from origin
git merge origin/main    # Merge origin/main into main
```

（回忆一下，`origin/main` 是你的远程跟踪分支——它代表 `origin` 上的 `main` 版本，而不是你本地机器上的 `main`。）

不过合并并不是这里唯一的选择。既然这章讲的是变基，你八成已经猜到了：我们可以让它改做变基。

做法如下：

```text
$ git pull --rebase
```

这会触发下面两步操作：

```text
git fetch                # Get all the information from origin
git rebase origin/main   # Rebase main onto origin/main
```

如果你想把这设为当前仓库的默认行为，只需运行一次这条命令：

```text
$ git config pull.rebase true
```

如果你想把这设为所有仓库的默认行为，可以运行：

```text
$ git config --global pull.rebase true
```

如果你已经把仓库配置为拉取时总是变基，但某次想临时覆盖它、强制执行合并，可以这样：

```text
$ git pull --no-rebase   # Do a merge instead of a rebase
```

## 冲突

做合并的时候，你的改动有可能跟另一条分支上的改动撞车，需要你去解决冲突，这点我们已经见过了。

变基的时候也会遇到同样的事吗？

当然会！如果你要变基过去的目标提交跟你的提交有冲突，你会遇到和合并时一模一样的麻烦。

好在 Git 让你解决冲突的方式跟合并时非常相似。

我们来看一个简单的例子。我准备了一个文本文件，里面写着：

```text
The magic number is 1.
```

我们把它提交到 `main` 分支上。

然后在那里创建一个新的 `topic` 分支。

接着在 `main` 分支上把数字改成 `2` 并提交。

再在 `topic` 分支上把数字改成 `3` 并提交。

于是我们就得到了图 15.4 所示的局面。

![准备触发冲突的分支。](images/bggit/fig_15_4.png)

最后，我们尝试把 `topic` 变基到 `main` 上。

这时 Git 就犯迷糊了。它知道 `main` 的最新提交里是 `2`，而 `topic` 并不知道这事（因为它是在那次改动之前分出来的）；同时它又知道 `topic` 的最新提交里是 `3`。那到底哪个才是对的呢？

让我们在 `topic` 分支上试着执行变基，看看会发生什么。

```text
$ git rebase main
Auto-merging magic.txt
CONFLICT (content): Merge conflict in magic.txt
error: could not apply 9f19221... Update to 3
hint: Resolve all conflicts manually, mark them as resolved with
hint: "git add/rm <conflicted_files>", then run "git rebase
hint: --continue".
hint: You can instead skip this commit: run "git rebase --skip".
hint: To abort and get back to the state before "git rebase", run
hint: "git rebase --abort".
hint: Disable this message with "git config advice.mergeConflict
hint: false"
Could not apply 9f19221... Update to 3
```

哎呀妈呀。好吧，Git 搞不定了。它说我们需要“手动解决所有冲突”（Resolve all conflicts manually），然后把文件暂存（add），再带着 `--continue` 标志重新运行 rebase 以继续变基。

> **如果你接着往下读那些提示，**会发现里面还有别的好东西。注意，如果眼下这个冲突太棘手、你暂时不想处理，可以直接运行：
>
>
>   ```text
>   $ git rebase --abort
>   ```
>
>
>   假装你压根就没开始过这次变基。
>
>
>   而 `--skip` 也很有意思。如果你决定不再需要某个特定提交里的改动（不管是它引发了冲突还是出于其他原因），你可以运行 `git commit --skip`[^24]，Git 就会直接跳过这个提交，不把它的改动应用到变基结果中。实际上，这个提交就相当于被丢弃了。（不过你仍然可以通过 reflog 找到它，或者如果你在那里打过标签、建过分支也能找回。）

听起来是不是有点耳熟？这跟我们处理合并冲突时的流程基本一模一样：

1. 编辑冲突文件，把它改**正确**。
1. 用 `git add` 暂存它。
1. 继续变基。

那我们就照做吧。在编辑器里打开 `magic.txt`，我看到的内容是这样的：

```c
<<<<<<< HEAD
The magic number is 2
=======
The magic number is 3
>>>>>>> 9f19221 (Update to 3)
```

这跟合并冲突一模一样——Git 把这一行的两个候选版本都摆了出来。于是我们跟团队商量好文件里到底该写什么，把所有不该留下的东西删掉，把它改**正确**。

```text
The magic number is 3
```

然后保存文件。

那么，到这一步接下来该干嘛来着？忘了也没关系，运行一下 `git status` 看看我们现在处于什么状态。

```text
$ git status
interactive rebase in progress; onto 6ceeefb
Last command done (1 command done):
   pick 9f19221 Update to 3
No commands remaining.
You are currently rebasing branch 'topic' on '6ceeefb'.
  (fix conflicts and then run "git rebase --continue")
  (use "git rebase --skip" to skip this patch)
  (use "git rebase --abort" to check out the original branch)

Unmerged paths:
  (use "git restore --staged <file>..." to unstage)
  (use "git add <file>..." to mark resolution)
        both modified:   magic.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

哦对了！执行 `--continue`，对吧？

```text
$ git rebase --continue
magic.txt: needs merge
You must edit all merge conflicts and then
mark them as resolved using git add
```

啥？哦，我们刚才应该把状态提示多看两行的。它明明写了要用 `git add` 来标记 `magic.txt` 的冲突已解决。来吧。

```text
$ git add magic.txt
$ git status
interactive rebase in progress; onto 6ceeefb
Last command done (1 command done):
   pick 9f19221 Update to 3
No commands remaining.
You are currently rebasing branch 'topic' on '6ceeefb'.
  (all conflicts fixed: run "git rebase --continue")

Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   magic.txt
```

这下状态看起来顺眼多了。（不过请注意，Git 现在处于一种特殊的“变基”状态，就像合并时进入特殊的“合并”状态一样。我们必须要么中止，要么继续完成，之后才能正常使用 Git。）

现在执行 `--continue`。

```text
$ git rebase --continue
```

这会弹出编辑器，让我编辑提交信息。如果原提交信息已经不能准确反映现在的改动，这就是你修改它的机会。（也就是说，如果你在解决冲突时把这个提交改得面目全非了，你可能就需要改一下提交信息。）按需编辑后保存退出即可。

Git 会输出：

```text
[detached HEAD 443fa53] Update to 3
 1 file changed, 1 insertion(+), 1 deletion(-)
Successfully rebased and updated refs/heads/topic.
```

再用 `git status` 检查，一切干净清爽。

折腾完这一通，我们新的提交图就变成了图 15.5 这样。

![变基冲突解决之后。](images/bggit/fig_15_5.png)

最后补充一点：如果你发现自己每次拉取变基时都在一遍又一遍地解决一模一样的冲突，不妨去了解一下 `git rerere`[^25]，它能帮你把这件事自动化。

## 压缩提交

这个概念与保持整洁的提交历史息息相关。

假设你领到一个任务，要实现一个功能：当存储空间超出限制时弹出一个提示框。

小菜一碟。你写好代码并提交，提交信息写着“Added feature #121”。（注意，此时你还没有推送。）

```text
alert("Strrage limit exceeeded");
```

提交完之后，你发现有个拼写错误。哎呀。

于是你改好它，再提交一次，信息写着“Fixed typo”。

```text
alert("Storage limit exceeeded");
```

搞定。

等等！居然还有另一个拼写错误！逗我呢吧？

于是你又改了一次：

```text
alert("Storage limit exceeded");
```

并又加了一条提交，写着“Fixed another typo”。

现在你的本地提交历史长这样：

```text
Fixed another typo
Fixed a typo
Added feature #121
```

看起来不太体面，对吧？这本来应该就是实现功能 #121 的那**一条**提交。

幸好你还没推送，这意味着你仍然可以自由地重写这段历史！

你可以借助变基的一个特性——**压缩**（squashing）——来搞定这件事。

你要做的，就是把那两条修拼写错误的提交压缩进前面那条你最初实现功能的提交里。

首先，我们来看一下日志。

```text
$ git log
commit c1820e6d0da19013208b389d264310162477b099 (HEAD -> main)
Author: User <user@example.com>
Date:   Wed Jul 17 11:53:10 2024 -0700

    Fixed another typo

commit c62c0db7b82e6b415d36bd0f00d568fd503164b7
Author: User <user@example.com>
Date:   Wed Jul 17 11:53:10 2024 -0700

    Fixed typo

commit ab84a428b8baae0078ee0647a67b34a89a6abed8
Author: User <user@example.com>
Date:   Wed Jul 17 11:53:10 2024 -0700

    Added feature #121

commit a95854659e31d203e2325eee61d892c9cdad767c
Author: User <user@example.com>
Date:   Wed Jul 17 11:53:10 2024 -0700

    Added
```

既然是变基，我们就得选一个目标基底——也就是“Added feature”那条提交**之前**的提交，即 ID 以 `a9585` 开头的那条。

而且我们希望**交互式**（interactively）地进行变基——这是一种特殊的变基模式，可以让我们执行压缩操作，只需加上 `-i` 标志即可进入。

```text
$ git rebase -i a9585
```

这会打开一个编辑器，里面有下面这些内容，下方还有一大段写满说明的注释块。

```c
pick ab84a42 Added feature #121
pick c62c0db Fixed typo
pick c1820e6 Fixed another typo
```

注意，它们在这里是按时间正序排列的，而不是我们习惯的日志倒序。

看看下方注释块里列出的所有选项（本书里没全贴出来）！pick、reword、edit、squash、fixup……花样繁多。你大概能想象得到，我们现在身处一个极其强大的历史重写模式中。

不过眼下，我们只看“squash”和“fixup”，它们俩几乎是一回事。

先说“squash”。我想把那两条修拼写错误的提交揉进“Added feature”提交里。用 squash 模式就能办到。

我把文件内容改成这样：

```c
pick ab84a42 Added feature #121
squash c62c0db Fixed typo
squash c1820e6 Fixed another typo
```

这样就会把“Fixed another typo”压缩进“Fixed typo”，再把结果压缩进“Added feature #121”。

而 `pick` 的意思就是“原样采用这个提交”。

> **这些命令全都有简写形式。**我完全可以用 `s` 来代替 `squash`。

保存并退出文件后，Git 立刻又为我打开了另一个编辑器，里面写着：

```c
# This is a combination of 3 commits.
# This is the 1st commit message:

Added feature #121

# This is the commit message #2:

Fixed typo

# This is the commit message #3:

Fixed another typo
```

我们正在把三条提交压缩成一条新的变基提交，因此需要为它写一条新的提交信息。Git 很贴心地把三条提交信息都列出来了。我们把多余的砍掉，只保留想要的那一句：

```c
Added feature #121
```

保存退出后，终端会打印出结果信息：

```text
[detached HEAD 4bc6bca] Added feature #121
 Date: Wed Jul 17 11:53:10 2024 -0700
 1 file changed, 1 insertion(+)
 create mode 100644 foo.js
Successfully rebased and updated refs/heads/main.
```

成功真是件好事。我喜欢成功。

> **那个 detached HEAD（分离头指针）是怎么回事？**Git 在执行变基时会短暂地把 `HEAD` 分离出来。别担心——完事后它会自动帮你重新挂回去的。

现在我的提交历史干干净净了：

```text
commit 4bc6bca6870d124b3eebc9afd32486a5a23189fc (HEAD -> main)
Author: User <user@example.com>
Date:   Wed Jul 17 11:53:10 2024 -0700

    Added feature #121

commit a95854659e31d203e2325eee61d892c9cdad767c
Author: User <user@example.com>
Date:   Wed Jul 17 11:53:10 2024 -0700

    Added
```

如果你对照一下刚才的日志，就会发现“Added feature”的提交 ID 已经变了。毕竟我们做了变基，所以旧的提交都没了，取而代之的是全新的提交。

最后，做完这一切，**现在**你就可以推送了。请永远牢记：因为这是重写历史，千万别在推送之后再这么干。

### 压缩（Squash）与修正（Fixup）的对比

这里顺带提一下 `fixup` 和 `squash` 的区别。两者的作用完全一样，唯一的区别是 `fixup` 默认只保留被压缩进去的那个目标提交的信息。所以如果我写成这样：

```c
pick fbc1075 Added feature #121
fixup fd4ca42 Fixed typo
fixup 6a10e97 Fixed another typo
```

Git 会直接返回：

```text
Successfully rebased and updated refs/heads/main.
```

然后 `git log` 里就只剩下“Added feature #121”这一条提交。使用 `fixup` 时，Git 会自动丢弃被压缩掉的那些提交的信息。

## 变基过程中的多重冲突

当你用合并提交来合并分支时，如果存在多处冲突，你是在一个大合并提交里一次性把它们全解决掉，然后就大功告成了——用一条 `git commit` 收尾。

变基则有点不一样。因为变基是把你的提交**逐个**“重放”（replay）到新基底上的，每一次重放都有可能触发一次合并冲突。这意味着**在变基过程中，你可能需要接连解决多次冲突**。

举个例子：假设你在 `topic` 分支上做了一个修改 `foo.txt` 的提交，接着又做了**另一个**修改 `bar.txt` 的提交。

可你不知道的是，`main` 分支上也有人修改了这两个文件，所以变基的时候肯定会冲突。

于是你开始执行 `git rebase main`，一上来就栽了跟头：Git 告诉你 `foo.txt` 冲突了。

你把冲突修好，运行 `git rebase --continue`，编辑提交信息，继续往前走。

结果这一步只是把进度推进到了你的**下一个**提交——修改 `bar.txt` 的那个——并尝试对它变基。然后它也冲突了！

于是你再修好冲突，运行 `git rebase --continue`，编辑提交信息，继续往前走。又来一遍。

最后，你终于看到了成功提示：

```text
[detached HEAD 31c3947] topic change bar
 1 file changed, 1 insertion(+)
Successfully rebased and updated refs/heads/topic.
```

这就是为什么合并只需要用一次简单的提交就能结束，而变基却必须反复运行 `git rebase --continue`，直到所有提交都干干净净地变基完成。

这到底是好事还是坏事呢？往好处想，它让你有机会把每个提交隔离开来逐一合并，可能更容易理清思路、避免出错；但与此同时，要走完的流程也更费劲些。

老规矩：选最趁手的工具来干活！

# 储藏：暂时把改动放到一边

假设你正在忙活手头上的某个功能，突然想要从远程仓库拉取最新改动。

但你还没准备好提交，因为你的代码现在还是彻头彻尾的半成品，一团糟。

这时候，`git stash`（储藏）就是你的好朋友。它会把你当前的工作暂存到一边，同时把工作树恢复到上一次提交时的干净状态。乍一看你的改动好像消失了，其实它们正安安稳稳地躺在储藏区里。

接着你就可以放心地拉取远程的新改动，然后再把储藏的改动“取消储藏”（unstash）并重新应用到最新代码之上。从精神上讲，这有点像一次迷你版的变基。

## 示例

假设我先拉取了最新的仓库代码：

```text
$ git pull
```

然后我开始在 `foo.rs` 里大刀阔斧地写代码。

就在这时，隔壁工位的 Chris 冲我喊了一嗓子：“嘿，等一下——我刚往 `main` 上推了一个紧急修复，你得用上它才行！”

但我现在不想提交我的改动，因为它们根本还没写完，乱七八糟的。但我又不能在工作树不干净的情况下直接拉取（否则可能会和我的本地修改撞车）。

所以我先保存好编辑器里的文件，然后执行储藏命令，把当前改动暂时收起来：

```text
$ git stash
Saved working directory and index state WIP on main: c72c245
                                      some very descriptive commit message
```

（在终端里，上面这两行其实是同一行；这里是为了排进书页才折成两行的。）

此时，编辑器里打开的 `foo.rs` 会立刻变回我修改之前的样子。如果我运行 `git status`，会看到：

```text
$ git status
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
```

工作树现在一尘不染！我可以顺利把 Chris 的紧急修复拉下来了：

```text
$ git pull
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects: 100% (3/3), done.
From /home/beej/tmp/origin
   10a8ad6..e286011  main       -> origin/main
Updating 10a8ad6..e286011
Fast-forward
 foo.rs | 1 +
 1 file changed, 1 insertion(+)
```

好极了！新代码已经拉回来了。现在，我可以用 `pop` 子命令把刚才储藏起来的改动取回来，重新应用到最新代码上：

```text
$ git stash pop
Auto-merging foo.rs
On branch main
Your branch is up to date with 'origin/main'.

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   foo.rs

no changes added to commit (use "git add" and/or "git commit -a")
Dropped refs/stash@{0} (046ac112f8c02c3dc02984ad71d353a3e5be9a7a)
```

看，`foo.rs` 已经自动合并好了，我的修改回来了，Chris 的紧急修复也在里面，而且 Git 还顺手把那条储藏记录给清理掉了。搞定！

## 储藏栈

你其实可以不止储藏一次——你可以连续储藏好多次。Git 会把所有储藏记录保存在一个称为**栈**（stack）[^26]的数据结构里，遵循“后进先出”（LIFO）的原则。

以下是几个最常用的储藏栈操作命令：

- `git stash`：将当前未提交的改动压入栈顶。
- `git stash pop`：弹出栈顶的储藏记录，并将这些改动应用到当前工作树。
- `git stash list`：列出储藏栈中的所有记录。
- `git stash drop`：删除栈顶（或指定）的某条储藏记录，且不应用其改动。

举个例子，运行 `git stash list` 可能会看到类似下面的输出：

```text
$ git stash list
stash@{0}: WIP on main: 659b132 added repo1 another line
stash@{1}: WIP on main: 659b132 added repo1 another line
```

栈顶始终是 `stash@{0}`（索引号为 `0`）。如果你不加参数直接运行 `git stash pop`，弹出的就是 `stash@{0}`。

但你也可以从栈中间直接弹出某一条指定的储藏记录，只需要把它的名字或索引传给命令就行（注意在命令行里给花括号加上单引号，防止 Shell 把它吃掉）：

```text
$ git stash pop 'stash@{1}'
$ git stash pop --index 1       # 效果完全一样
```

类似地，`git stash drop` 默认会弹出栈顶记录，但**不会**应用其中的改动——也就是说，它会直接把那份储藏丢弃掉。同样地，你也可以传名字或索引给它来删掉特定的某一条记录。

## 冲突

如果 Chris 修改的代码行，正好也是我刚才储藏起来的那几行，会发生什么呢？

当你运行 `git stash pop` 时，就会触发合并冲突：

```text
$ git stash pop
Auto-merging foo.rs
CONFLICT (content): Merge conflict in foo.rs
On branch main
Your branch is up to date with 'origin/main'.

Unmerged paths:
  (use "git restore --staged <file>..." to unstage)
  (use "git add <file>..." to mark resolution)
        both modified:   foo.rs

no changes added to commit (use "git add" and/or "git commit -a")
The stash entry is kept in case you need it again.
```

打开 `foo.rs`，你会看到熟悉的冲突标记：

```c
fn main() {
<<<<<<< Updated upstream
    println!("This is critically fixed");
=======
    println!("This is sorta working");
>>>>>>> Stashed changes
}
```

像往常一样，编辑这个文件，把它改成**正确**的样子，然后保存。

此时如果你运行 `git status`，Git 还是会报告 `Unmerged paths` 和 `both modified: foo.rs`，因为它还不知道你已经解决冲突了。你需要运行 `git add foo.rs` 来告诉 Git 冲突已解决。

执行 `git add` 之后，会出现两种可能的结果：

1. 如果你在解决冲突时完全采纳了刚刚拉取下来的上游版本（也就是说你的文件现在和最新提交一模一样），`git status` 会报告工作树是干净的，没有任何待提交的改动。
2. 如果你保留了自己的修改或做成了两者的融合版本，`git status` 会报告 `foo.rs` 已被修改并处于暂存状态。如果你还没准备好提交，记得用 `git restore --staged foo.rs` 把它撤出暂存区。

**注意：无论上面哪种情况，一旦 `git stash pop` 发生冲突，那条储藏记录依然会留在储藏栈里！**（前面命令输出的最后一行也提醒了你：`The stash entry is kept in case you need it again.`）等你确认冲突已经彻底解决、不再需要它之后，别忘了手动运行 `git stash drop` 把它删掉清理干净。

## 储藏新文件

如果你新建了一个文件，而且从来没有用 `git add` 追踪过它，会发生什么？

默认情况下，`git stash` 是“看不见”未追踪的新文件的，不会把它储藏起来。

解决办法很简单：先对这个新文件运行 `git add`（注意：千万别 `commit`！），然后再运行 `git stash`。这样一来，Git 就会把这个新文件一并收进储藏区，它也会从你的工作树里暂时消失，直到你之后 `git stash pop` 把它放回来。

# GitHub：复刻（Fork）与拉取请求（Pull Request）

如果你是某个 GitHub 仓库的协作者（collaborator），那么你拥有直接推送代码的权限，可以按前面的章节那样拉分支、推送、合并。

但如果你在 GitHub 上逛着逛着，发现了一个别人的开源项目，想帮它修个 Bug 或加个新功能，却没有这个仓库的写入权限，该怎么办呢？

这就轮到**复刻**（fork）、**上游仓库**（upstream）和**拉取请求**（pull request，简称 PR）登场了：

- **Fork（复刻）**：在 GitHub 上把别人的仓库完整复制一份到你自己的账号下。你对自己名下的这份 Fork 拥有完全的读写权限。
- **Upstream（上游仓库）**：按照惯例，指的是你当初从中 Fork 出来的那个原始仓库。（顺带一提，这个词和 Git 里的“上游追踪分支”容易撞车，在不同语境下意思略有区别，这里指的就是原始仓库。）
- **Pull Request（拉取请求，PR）**：你在 GitHub 上向原始仓库的维护者发出的请求，意思是：“嘿，我在我的 Fork 里做了一些超棒的改动，请把它们拉取（pull）并合并到你的上游仓库里吧！”

> **Fork 和 Pull Request 是 GitHub 的功能，而不是 Git 本身的功能。**
>
>
>   它们是 GitHub 在自家网站上额外实现的一套协作机制，用来围绕 Git 提供更方便的代码审查与贡献流程。

整个贡献流程通常包含以下 7 个步骤：

1. 在 GitHub 上将目标仓库 Fork 到你自己的账号下。
2. 把你账号下的这个 Fork 克隆（`git clone`）到本地电脑。
3. 在本地修改代码并做好充分测试。
4. 把你的改动推送（`git push`）回你在 GitHub 上的 Fork。
5. 在 GitHub 网页上，从你的 Fork 向上游仓库发起一个拉取请求（PR）。
6. 上游仓库的所有者审查你的 PR，然后决定是合并它、留言让你继续修改，还是直接关闭拒绝。
7. （可选）如果不再需要，把你账号下的 Fork 删掉。

如果你想拿一个真实仓库练手，完全可以放心地去 Fork 我的示例仓库并给我发 PR。只不过我会直接把它们删掉或关掉——别往心里去，纯粹是我实在没时间一一处理大家的练习 PR。

## 创建 Fork

我们先打开我的测试仓库[^27]，然后按以下步骤操作：

- 点击页面右上角的“Fork”按钮。
- 在“Owner”（所有者）下拉菜单中选择你自己的 GitHub 用户名。
- 在“Repository name”（仓库名）一栏保留默认名称，或者起一个你喜欢的新名字。
- 如果你想把原始仓库的所有分支都复制过来，可以取消勾选“Copy the `main` branch only”（仅复制 `main` 分支）；否则保持勾选即可。
- 点击绿色的“Create fork”按钮。

> **这一步可以完全放开手脚随便做，不会产生任何不良后果。**
>
>
>   原始仓库的所有者甚至不会收到通知，你之后随时可以把自己的 Fork 删掉，对原仓库毫发无损。

几秒钟后，GitHub 就会把你带到你自己的新仓库页面。在仓库标题下方的小字里，你会看到一行提示：“forked from `beejjorgensen/git-example-repo`”，标明它的出处。

## 进行修改

现在，把你刚创建好的 Fork 克隆到本地（记得把下面的 `user` 换成你自己的 GitHub 用户名）：

```text
$ git clone git@github.com:user/git-example-repo.git
Cloning into 'git-example-repo'...
remote: Enumerating objects: 4, done.
remote: Counting objects: 100% (4/4), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 4 (delta 0), reused 0 (delta 0), pack-reused 0
Receiving objects: 100% (4/4), done.
```

进入仓库目录看看里面有什么：

```text
$ cd git-example-repo
$ ls
hello.py  README.md
```

我们来编辑一下 `hello.py`，在末尾加上第 5 行：

```c
#!/usr/bin/env python

print("Hello, world!")
print("This is my program!")
print("This is my modification")
```

保存文件后，暂存、提交，然后推送到你的 GitHub Fork：

```text
$ git add hello.py
$ git commit -m "modified"
[main 5d3fe49] modified
 1 file changed, 1 insertion(+)
$ git push
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Delta compression using up to 8 threads
Compressing objects: 100% (3/3), done.
Writing objects: 100% (3/3), done.
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
To github.com:user/git-example-repo.git
   4332527..5d3fe49  main -> main
```

## 将上游仓库同步到你的 Fork

在你埋头修改代码的这段时间里，原始的上游仓库可能已经有了新的提交。在发起 PR 之前，最好先把上游的最新改动同步到你的 Fork 里，确保你的代码是基于最新状态的。

打开你 GitHub 上 Fork 的主页，点击“Sync fork”按钮。GitHub 会根据当前状态给你显示以下三种情况之一：

- **“This branch is not behind the upstream”**（该分支没有落后于上游）：太好了！你已经是最新的了，可以直接去发起 PR。
- **“This branch is out-of-date”**（该分支已过期）：下面会出现一个“Update branch”按钮。点它就能把上游的新提交合并进你的 Fork。（旁边可能还有个“Discard commits”按钮——千万别手滑点它，除非你真的想把自己的改动全部扔掉！）
- **“This branch has conflicts that must be resolved”**（该分支存在必须解决的冲突）：这说明你改的地方和上游改的地方撞车了。此时你有三个选择：
  - 先发起 PR，然后在 GitHub 网页内置的编辑器里解决冲突。
  - 直接放弃你的改动（太惨了）。
  - 在本地命令行里把上游仓库拉取下来并手动合并（详见后面的“在命令行中同步上游仓库”一节）。

## 发起拉取请求

> **维护者可能还没准备好接受你的 PR！**
>
>
>   很多开源项目都是维护者在业余时间靠爱发电的。如果对方没有立刻回复、没有合并你的 PR，或者让你按项目规范返工修改，千万别往心里去，这在开源世界里再正常不过了。

准备好之后，回到你在 GitHub 上的 Fork 页面，按以下步骤操作：

- 点击“Contribute”（贡献）下拉按钮，然后点击“Open pull request”（打开拉取请求）。
- 留意页面上方是否提示“This branch has conflicts that must be resolved”（存在冲突）。如果出现冲突，你有两个选择：
  - 退回去，先按前面的方法同步上游并解决冲突，推送后再来发 PR。
  - 直接先创建 PR，再在 PR 页面里点击“Resolve conflicts”按钮在线解决冲突。
- 给你的 PR 起一个清晰明了的标题。
- 写一段详尽、有帮助的说明，解释你改了什么、为什么这么改。
- 点击“Create pull request”按钮，大功告成！

## 另一面：合并拉取请求

现在我们换个角度，假设你就是那个上游仓库的所有者，刚刚收到别人发来的 PR。

你会收到一封通知邮件，同时 GitHub 页面右上角的通知铃铛也会亮起来。进入你的仓库主页，你会看到顶部的“Pull requests”标签页旁边多了一个数字。

- 点击“Pull requests”标签页。
- 点击对应 PR 的标题进入详情页。

首先，仔细阅读对方的 PR 说明；但**最最关键的是**，一定要逐行审查对方提交的代码！

> **你即将把一个大概率素昧平生的人写的代码合进你的项目里。**
>
>
>   互联网上不乏恶意分子（业内专业术语叫**混蛋**，英文原词 **a--holes**），他们会处心积虑地试图往开源项目里塞入恶意后门代码。哪怕某个贡献者已经在你的社区里活跃了一整年，也有可能是在放长线钓大鱼——不信的话，去查查 2024 年轰动全球的 XZ Utils 后门事件[^28]就知道了。

在 PR 页面里，你可以点击提交信息来查看代码差异（diff）：带 `+` 号的绿色行是新增的，带 `-` 号的红色行是被删除的。如果想看修改后的完整文件，可以点击文件右上角的 `...` 菜单并选择“View file”。如果你觉得代码大体不错、只想顺手改两个小错别字，还可以点“Edit file”，直接在网页上往这个 PR 里追加新的提交。

如果页面底部显示“This branch has no conflicts with the base branch”以及“Merging can be performed automatically”，说明没有冲突，你可以直接点击绿色的“Merge pull request”按钮把代码合进来。别忘了在评论区留句话，感谢对方的贡献！

> **关闭（Close）一个 PR 并不会删除这个 PR。**
>
>
>   如果你决定不合并某个 PR 而把它关掉了，它依然会留在历史记录里，而且日后随时可以重新打开（Reopen）。

如果这个 PR 存在合并冲突，GitHub 会提示你。你可以自己点击“Resolve conflicts”在线解决，也可以直接拒掉（或留言），请贡献者在他们自己的 Fork 里解决完冲突再推上来。

## 使用分支发起多个拉取请求

有一个细节特别容易让人踩坑：**一个 PR 会把你那个分支上的所有提交全部打包进去。**

假如你一直在自己的 `main` 分支上干活，发了一个 PR 之后，还没等维护者合并，你又在 `main` 上开始写第二个不相关的新功能并推了上去——结果第二个功能的提交会自动被塞进第一个 PR 里，把事情彻底搅浑！

所以，正确的做法是：**为每一个想发起的 PR 单独创建一个本地分支。**

例如，我们新建一个名为 `feature1` 的分支，做完改动并提交：

```text
$ git switch -c feature1
$ vim readme.txt
$ git add readme.txt
$ git commit -m "feature 1"
[feature1 1ad9e92] feature 1
 1 file changed, 1 insertion(+)
```

然后把这个新分支推送到你的 Fork，并用 `-u` 建立追踪关系：

```text
$ git push -u origin feature1
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Delta compression using up to 8 threads
Compressing objects: 100% (2/2), done.
Writing objects: 100% (3/3), done.
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
remote:
remote: Create a pull request for 'feature1' on GitHub by visiting:
remote:      https://github.com/user/fork/pull/new/feature1
remote:
To github.com:user/fork.git
 * [new branch]      feature1 -> feature1
branch 'feature1' set up to track 'origin/feature1'.
```

回到 GitHub 上你的 Fork 页面，顶部通常会弹出一个黄色提示条，写着“`feature1` had recent pushes 4 minutes ago”，旁边配着一个绿色的“Compare & pull request”按钮，点它就能直接发 PR。如果提示条没出现，你也可以在左上角的分支下拉菜单里把“main”切换成“feature1”，再点“Contribute”来发起 PR。

**在 PR 被正式合并之前，千万不要删除这个分支！**合并完成之后，GitHub 页面上会出现一个方便的“Delete branch”按钮，可以帮你删掉 GitHub 上的远程分支；回到本地命令行后，别忘了也把本地的 `feature1` 分支以及对应的远程追踪分支 `origin/feature1` 清理掉。

## 删除拉取请求

简单回答：你删不掉。

详细回答：你删得掉。

（真是讽刺，简单回答的字数居然还比详细回答多……算了，规矩又不是我定的。）

言归正传，真正的详细回答是这样的：只有当你**是上游仓库的所有者**，并且这个 PR 里意外泄露了敏感信息（比如你的社会安全号码 `078-05-1120`[^29]、密码或密钥）时，才能申请彻底删除。

满足条件的话，上游仓库的所有者可以访问 GitHub 官方的拉取请求删除支持页面[^30]，通过虚拟助手提交删除请求。如果你只是发起 PR 的那个人（Fork 的拥有者），那你就只能去联系上游仓库的所有者，恳求对方帮你提交删除申请了。

当然了，如果你真的不小心把密码或密钥推到了公开的 PR 里，别指望删 PR 能高枕无忧——**立刻、马上把泄露的密码和密钥改掉！**

## 在命令行中同步上游仓库

如果网页上的“Sync fork”按钮因为冲突而罢工了，或者你就是更喜欢在命令行里掌控一切，可以按下面这 6 步把上游仓库的改动同步到本地：

1. 把原始仓库添加为一个新的远程仓库，按惯例命名为 `upstream`。
2. 从 `upstream` 抓取（`git fetch`）最新数据。
3. 把 `upstream` 的对应分支合并（或变基）到你的本地分支。
4. 如果出现冲突，手动解决它们。
5. 把更新后的分支推送（`git push`）回你自己在 GitHub 上的 Fork（`origin`）。
6. 回到 GitHub 网页发起（或更新）PR。

来实际演练一遍。首先，添加名为 `upstream` 的远程仓库（地址填原始仓库的 URL）：

```text
$ git remote add upstream https://github.com/other/orig-repo.git
```

接着抓取上游数据，切回你的 `main` 分支，然后把 `upstream/main` 合并进来：

```text
$ git fetch upstream
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects: 100% (3/3), done.
From https://github.com/other/upstream
 * [new branch]      main       -> upstream/main

$ git switch main
$ git merge upstream/main
Auto-merging readme.txt
CONFLICT (content): Merge conflict in readme.txt
Automatic merge failed; fix conflicts and then commit the result.
```

（如果你更喜欢保持线性历史，这里用 `git rebase upstream/main` 代替 `git merge` 也是完全可以的。）

按常规流程解决 `readme.txt` 里的冲突，`git add` 并完成提交，然后把结果推送到你的 Fork：

```text
$ git push
Enumerating objects: 10, done.
Counting objects: 100% (10/10), done.
Delta compression using up to 8 threads
Compressing objects: 100% (6/6), done.
Writing objects: 100% (6/6), done.
Total 6 (delta 1), reused 0 (delta 0), pack-reused 0
To github.com:user/orig-repo.git
   8b2476c..c8a7e0a  main -> main
```

现在再回到 GitHub 网页上看，冲突提示已经消失，取而代之的是令人舒心的绿字：“These branches can be automatically merged”（这些分支可以自动合并）。

以后每次想要再次同步上游仓库，都不需要重新添加 `upstream` 了，直接运行 `git fetch upstream`，然后再执行合并或变基就行。

# 还原：撤销提交

有时候你会发现，自己之前做的某次提交压根就是个错误，你想把它彻底撤回。

当然，你可以用一种特别“土”的办法：先分离头指针切到旧提交，把文件复制一份存到别处，再切回 `main`，把旧文件覆盖回去，最后提交。但这招既笨拙，还容易把后来别人的正常修改也一并抹掉。

真正优雅的办法是使用 `git revert`（还原）。假设你已经连续做了 30 次提交，突然发现第 4 次提交引了个大麻烦——`git revert` 可以精准地把第 4 次提交所做的改动单独撤销掉，同时完好无损地保留其他 29 次提交。

更重要的是，`git revert` 是通过**创建一个全新的提交**来抵消旧提交的改动，它**不会重写提交历史**。这意味着，即便那次错误的提交早就被推送到了公共远程仓库，你也可以放心地用 `git revert` 来撤销它，完全不用担心坑到队友。

## 执行还原

假设我们先用 `git log` 查到了那次惹祸的提交：

```text
commit 9fef4fe6d42b91c12b5217829e8d98d738f84d61
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Fri Jul 26 16:59:44 2024 -0700

    Added Line 50
```

我们只需要把它的哈希值（前几位就够了）传给 `git revert`：

```text
$ git revert 9fef4
Auto-merging foo.txt
[main de415f4] Revert "Added Line 50"
 1 file changed, 1 deletion(-)
```

运行这条命令时，Git 会自动打开你的默认文本编辑器，里面已经帮你预填好了类似下面这样的提交信息：

```c
Revert "Added Line 50"

This reverts commit 9fef4fe6d42b91c12b5217829e8d98d738f84d61.
```

你可以直接保存退出，也可以补充说明一下为什么要撤销它。保存退出后，新的还原提交就生成了。再看一眼 `git log`：

```text
$ git log
commit de415f4f0cd645b1e551a6ac56e13f73850c88db (HEAD -> main)
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Fri Jul 26 17:01:54 2024 -0700

    Revert "Added Line 50"

    This reverts commit 9fef4fe6d42b91c12b5217829e8d98d738f84d61.
```

如果你过一会儿又反悔了，觉得其实不该撤销怎么办？很简单——对这个还原提交再来一次 `git revert`！把还原给还原回来！

那么，`git revert` 有可能会发生冲突吗？那当然了！

## 还原冲突

还原冲突的处理方式和前面讲过的变基冲突非常相似。

举个例子：你最近在某个提交里修改了文件的第 37 行，现在你又试图去 `git revert` 更早之前同样改过第 37 行的另一次提交。Git 不知道第 37 行最终该听谁的，于是就会报错并停下来：

```text
$ git revert 5af89a8985c001ec02409d77e093fb7be45495ff
Auto-merging foo.txt
CONFLICT (content): Merge conflict in foo.txt
error: could not revert 5af89a8... Added Line 69
hint: After resolving the conflicts, mark them with
hint: "git add/rm <pathspec>", then run
hint: "git revert --continue".
hint: You can instead skip this commit with "git revert --skip".
hint: To abort and get back to the state before "git revert",
hint: run "git revert --abort".
hint: Disable this message with "git config advice.mergeConflict false"
```

此时运行 `git status`，Git 会清楚地告诉你正处在还原中途：

```text
$ git status
On branch main
You are currently reverting commit 5af89a8.
  (fix conflicts and run "git revert --continue")
  (use "git revert --skip" to skip this patch)
  (use "git revert --abort" to cancel the revert operation)

Unmerged paths:
  (use "git restore --staged <file>..." to unstage)
  (use "git add <file>..." to mark resolution)
        both modified:   foo.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

和变基冲突一样，你有三条路可选：

- 打开冲突文件手动修好，运行 `git add foo.txt` 标记已解决，然后运行 `git revert --continue` 完成还原提交。
- 运行 `git revert --abort` 彻底取消本次还原操作，一切退回原状。
- 运行 `git revert --skip` 跳过当前这个提交（在一次性还原多个提交时尤其有用）。

## 还原多个提交

你可以在一条 `git revert` 命令后面同时列出多个提交的哈希值，Git 会依次为每一个提交生成一个对应的还原提交：

```text
$ git revert 4c0b3 81d2a
[main ab3169d] Revert "Added Line 50"
 1 file changed, 1 deletion(-)
[main b63f003] Revert "Added Line 10"
 1 file changed, 1 deletion(-)
```

你也可以直接指定一个提交范围。注意范围必须按照**从旧到新**的顺序写（如果写反了，Git 会提示 `empty commit set passed`），而且要用 `^` 把起始提交本身也包含进来：

```text
$ git revert 4c0b3^..81d2a
[main ab3169d] Revert "Added Line 50"
 1 file changed, 1 deletion(-)
[main b63f003] Revert "Added Line 10"
 1 file changed, 1 deletion(-)
```

如果不想为每一个被还原的提交都单独生成一条提交记录，可以加上 `-n`（意思是“no commit”，先不提交）选项：

```text
$ git revert -n ee71e 123e8
```

Git 会把这两次提交的撤销改动全都放进暂存区，而不会自动提交。接着你只需要自己运行一次 `git commit`，就能把它们合并成一条干干净净的还原提交。

# 重置：四处移动分支

接下来我们要认识一个非常强大、但也相当危险的命令：`git reset`（重置）。

先打个预防针：`git reset` 会**重写提交历史**。所以请牢记那条黄金准则——**不要对已经推送到远程共享仓库的分支使用重置！**（当然，这是一条指导原则，不是不可逾越的铁律；如果真的非改不可，后面我们会讲怎么跟团队打好招呼一起处理。）

从本质上讲，`git reset` 干的事情非常简单：它把 `HEAD` 以及你当前所在的分支指针，强行挪到历史中的另一个提交上。

![如果把 `main` 重置到提交 2，提交 3 和 4 最终将会丢失。](images/bggit/fig_19_1.png)

如图 19.1 所示，原本 `main` 指向提交 4，如果你把 `main` 重置到提交 2，那么提交 3 和提交 4 就会变成无家可归的孤儿，最终彻底丢失。[^31]

好了，分支指针已经挪过去了，但问题来了：原来的工作树内容和新的目标提交之间存在差异，这些差异该怎么处理呢？

Git 为此提供了三种模式：**软重置**（soft reset）、**混合重置**（mixed reset）和**硬重置**（hard reset）。

在把这三种模式讲透之前，我们先建立一个极其有用的心智模型：

> **我希望你把 Git 里的**所有**文件都想象成：在任何时刻都同时存在于三个地方——工作树、暂存区和某次提交。**
>
>
>   当你的工作树是干净的时候，这三个地方保存的文件内容完全一模一样。[^32]
>
>
>   当你编辑了一个文件但还没暂存时，工作树里的版本变了，而暂存区和提交里依然是旧版本。
>
>
>   当你运行 `git add` 把它暂存后，工作树和暂存区里就都是新版本了，只有提交里还是旧版本。
>
>
>   如果你在提交之前又改了一遍这个文件，那么现在三个地方各不相同：提交里是最老的版本，暂存区里是第一次修改后的版本，工作树里则是最新修改的版本！

有了这个心智模型，再来看 `git reset` 的三种模式就一目了然了。为了方便表述，我们把重置前分支指向的提交叫做“旧提交”，把重置后分支要挪过去的提交叫做“新提交”。这三种模式都会把当前分支指针移动到新提交，区别仅在于它们对**暂存区**和**工作树**做了什么：

- **软重置（`--soft`）**
  - 暂存区：保持旧提交的状态不变。
  - 工作树：保持原样不变。
  - 结果：从新提交到旧提交之间的所有改动，全部保留在暂存区里，随时可以直接重新提交。
- **混合重置（`--mixed`，默认模式）**
  - 暂存区：重置为新提交的状态。
  - 工作树：保持原样不变。
  - 结果：从新提交到旧提交之间的所有改动，依然保留在工作树里，但都处于未暂存状态。
- **硬重置（`--hard`）**
  - 暂存区：重置为新提交的状态。
  - 工作树：重置为新提交的状态。
  - 结果：从新提交到旧提交之间的所有改动（包括你当前未提交的修改），全部灰飞烟灭！

## 软重置

软重置的命令是 `git reset --soft`。

它最经典的使用场景是：你吭哧吭哧写完一个功能，结果提交历史里堆满了一堆羞于见人的碎提交：

```text
commit 555 (HEAD -> main) Fixed another typo again
commit 444 Fixed another typo
commit 333 Fixed typo
commit 222 Working on feature
commit 111 Added
```

你想把 `222` 到 `555` 这四个提交全部捏成一条体面的提交。用软重置退回 `111`：

```text
$ git reset --soft 111
```

此时 `main` 已经指回了 `commit 111 (HEAD -> main)`，而从 `111` 到 `555` 的所有代码改动都完好无损地躺在暂存区里，直接等着你提交！你只需要运行：

```text
$ git commit -m "Implemented feature"
```

提交历史瞬间就清爽了：

```text
commit 222 (HEAD -> main) Implemented feature
commit 111 Added
```

> **再次强调，我们这里重写了提交历史。**
>
>
>   如果之前那些乱七八糟的提交已经被推送到远程共享仓库了，千万别这么干。

## 混合重置

在旧版 Git 时代，混合重置最主要的用途其实是“取消暂存”（在现代 Git 里，我们更推荐用专门的 `git restore --staged`）。

混合重置的命令是 `git reset --mixed`[^33]。它会把当前分支和暂存区都重置到目标提交，但完全不动你的工作树。

这也解释了为什么老手们经常敲一句看起来很神秘的命令：`git reset HEAD`。把当前分支重置到它自己所在的 `HEAD` 看似什么也没动，但因为默认是混合重置，它会把暂存区重置成 `HEAD` 的样子，同时保留工作树里的改动——效果恰好就是把所有已暂存的文件撤出暂存区！

## 硬重置

硬重置（`git reset --hard`）是最彻底、也最“六亲不认”的模式：它会把分支指针、暂存区和工作树统统重置到目标提交。

目标提交之后的所有提交、暂存区的改动以及工作树里还没来得及保存提交的修改，都会彻底消失。重置完之后，运行 `git status` 会发现工作树干干净净，仿佛那些改动从来没发生过一样。

再唠叨一句：同样只应该在尚未推送到远程的本地分支上使用！

## 重置到分叉的分支

`git reset` 并不局限于沿着当前分支的历史往回退——你完全可以把当前分支重置到另一个完全分叉出去的分支上的某个提交。

背后的规则完全相同：分支指针直接跳到那个目标提交上，然后按照 `--soft`、`--mixed` 或 `--hard` 的规则分别决定暂存区和工作树的去留。

## 重置单个文件

你也可以只对特定文件运行 `git reset`，不过此时**只有混合重置有效**（不支持 `--soft` 和 `--hard`）。

假设当前有两个文件都在暂存区里：

```text
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   bar.txt
        modified:   foo.txt
```

> 再提醒一遍，在现代 Git 中，取消暂存更推荐直接用 `git restore --staged`。这里只是为了让你看懂老教程和旧习惯里为什么会出现 `git reset <file>`。

我们可以把 `foo.txt` 从暂存区撤出来：

```text
$ git reset foo.txt
Unstaged changes after reset:
M       foo.txt
```

再看一下状态，`bar.txt` 还在暂存区里，而 `foo.txt` 已经回到未暂存状态了：

```text
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   bar.txt

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   foo.txt
```

## 将分支的重置结果推送到远程仓库

前面反复警告过不要重写已经推送到远程的历史。但万一真的出了什么天大的事，非得把远程分支强行重置回去不可呢？

**第一步，也是最重要的一步：和团队做好充分沟通！**[^34]

> **除非你百分之百清楚自己为什么要这么做，否则绝对不要执行强制推送（forced push）。**

如果你确实和所有队友都商量妥当了，整个操作分为两端：

我们自己这边（2 步）：

1. 在本地把分支重置到目标提交。
2. 使用强制推送把改写后的历史推到远程仓库。

你的队友们那边（6 步）：

1. 运行 `git fetch` 抓取远程的新状态。
2. 把自己手头未提交的工作储藏（`git stash`）起来，或者先提交掉。
3. （可选）在当前旧的提交点上新建一个备份分支（比如 `oldmain`），以防日后需要找回自己原本写好的提交。
4. 运行 `git reset --hard origin/main`，强行与重写后的远程分支对齐。
5. 如果第 2 步做了储藏，现在用 `git stash pop` 把改动恢复回来。
6. 如果队友原本有一些还没来得及推上去的本地提交在刚才被抹掉了，再把它们重新应用回来。[^35]

### 强制推送

强制推送有两种写法：

1. `git push --force`：简单粗暴的“管他什么鱼雷，全速前进”[^36]模式。无论远程仓库上现在有什么，统统覆盖掉！如果就在你推送前一秒，有个队友刚推了一个新提交上去，你的 `--force` 会悄无声息地把人家的工作彻底蒸发掉。
2. `git push --force-with-lease`：安全得多的强制推送。它会先检查远程仓库的当前状态是否和你上次 `fetch`/`pull` 时看到的一致。如果中途有人推了新东西进去，它会拒绝推送并报错，保住队友的心血：

```text
 ! [rejected]        main -> main (stale info)
error: failed to push some refs to 'git@github.com:user/repo.git'
```

所以，只要需要强制推送，请永远优先使用 `--force-with-lease`！

### 示例：重写公开历史

假设我们已经通知了全组同事，现在要把本地和远程的 `main` 都硬重置回 `4849e6`：

```text
$ git reset --hard 4849e6
HEAD is now at 4849e65 added line 3

$ git push --force-with-lease
Total 0 (delta 0), reused 0 (delta 0), pack-reused 0
To github.com:user/repo.git
 + a2b7ac3...ce44516 main -> main (forced update)
```

注意输出里的那个 `+` 号和 `(forced update)`，这就是强制更新成功的标志。

### 示例：接收重写后的历史

现在换成你队友的视角。他收到你的通知，准备把本地仓库同步到你刚刚重写好的远程历史。

首先，他要把手头正在改的文件安顿好——要么先提交：

```text
$ git add [所有修改的文件]
$ git commit -m "last commit before public reset"
```

要么先储藏起来：

```text
$ git stash
```

为了保险起见，他先在当前位置打一个备份分支 `oldmain`，把旧历史留个底：

```text
$ git branch oldmain
```

接着抓取远程最新状态，并用硬重置与 `origin/main` 对齐：

```text
$ git fetch origin
From github.com:user/repo
 + e7b133a...521a873 main       -> origin/main  (forced update)

$ git reset --hard origin/main
```

如果前面做了储藏，现在可以把改动弹回来：

```text
$ git stash pop
```

如果他在旧历史里还有自己独有的提交，现在随时可以参照 `oldmain` 分支，用后面要学的 `git cherry-pick` 把那些提交一个个挑回来。

## 在不移动 `HEAD` 的情况下重置分支

有时候，你正在 `topic1` 分支上干活，但想把另一个分支（比如 `main`）强行挪到当前位置，同时不想切来切去、也不想挪动 `HEAD`。

注意，你不能用 `git branch` 直接强制移动**当前检出的**分支；你必须先切到别的分支，或者进入分离头指针状态。

假设我们先切到了 `topic1`，看看日志：

```text
$ git switch topic1
$ git log
commit 97c4da49eda8de7b273003515a660945c (HEAD -> topic1)
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Thu Aug 1 14:22:39 2024 -0700

    fix a third typo
```

现在，用 `git branch --force` 就能直接把 `main` 指针强行拽到 `HEAD` 所在的位置：

```text
$ git branch --force main
```

再看一眼 `git log`，`main` 已经乖乖挪过来了：

```text
$ git log
commit 97c4da49eda8de7b273003515a660945c (HEAD -> topic1, main)
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Thu Aug 1 14:22:39 2024 -0700

    fix a third typo
```

如果你想把 `main` 挪到别的任意提交（而不一定是当前 `HEAD`），只需要把目标提交的哈希值或引用作为第二个参数传给 `git branch --force main <目标提交>` 就可以了。

## 用重置来清除泄露的凭据

哎呀！你不小心把一个绝密密码或 API 密钥写进代码里，还给 `git commit` 了！能用 `git reset` 把它彻底抹掉吗？

分两种情况：

- **已经推送到远程仓库了吗？** **不行！** 就算你用 `git reset` 加强制推送把远程历史改写了，也绝对不能保证没有自动化爬虫或某位同事在刚才那几秒里已经把它抓走了。唯一正确的做法是：**立刻去修改密码或吊销密钥！**
- **还没推送到远程仓库？** **可以。** 你可以用 `git reset` 退回到提交密码之前的状态，抹掉那次提交，然后把密码删干净再重新提交。（顺带一提，那次被抛弃的提交在 Git 自动执行垃圾回收之前，其实还会暂时残留在你本地的 `.git` 目录里，但至少它不会被推到公共仓库去。）

另外，如果你想更精细地只重置某个文件里的某几行改动，可以使用 `git reset -p`（补丁模式），这个高级玩法我们会在后面的章节中详细介绍。

# 引用日志（“reflog”）

一直以来，你都在不停地提交、切分支、折腾各种操作。而 Git 就像老大哥一样，一直在暗中观察你、监听你，把你干的每一件事都记在了小本本上。

而且，你完全可以把这笔账拿来为自己所用。

假设你刚刚做了一次硬重置（hard reset），因为你打算放弃当前所在的那个分支。

但紧接着——等等！你其实还需要刚才被重置跳过、已经不见了的某个提交里的东西！还有办法找回来吗？那儿已经没有分支指向它了，你也不记得它的提交 ID。而且因为它不再是任何东西的祖先，所以 `git log` 也帮不了你。

怎么把它找回来呢？

有请 `git reflog` 闪亮登场！

引用日志（reflog）记录了你做过的各种操作以及对应的提交 ID，并且会保留 90 天[^37]。超过这个时间后，孤立提交（也就是上方没有任何分支指向的提交）就会被垃圾回收掉。

## 我们能拿它来做什么？

它的用途可多了：

- 查看孤立提交（orphan commit）
- 重建已经删除的分支
- 从一次糟糕的重置（reset）中恢复过来
- 追溯仓库里各项操作的先后顺序，哪怕这些操作发生在其他分支上
- 还有更多用法！

说白了，它给了你一种回看仓库线性操作历史的方式，并且沿途把每个提交的哈希值都列给你看。

这意味着，如果你想把仓库硬重置回之前的某个状态，完全可以先在引用日志里查出那个早期的提交[^38]。

## 回头查看孤立提交

我们来跑一个例子，依次完成下面这些步骤：

1. 在 `main` 分支上提交一个文件 `foo.txt`。
1. 创建一个新分支 `topic1`。
1. 在这个新分支上，添加另一个文件 `bar.txt` 并提交。
1. 修改 `bar.txt` 并提交这次修改。
1. 到这一步，你决定放弃 `topic1` 了。切回 `main` 分支，然后强制删除 `topic1`。
1. 接着，你突然又决定：出于某种原因，你其实需要回头看看 `topic1` 里的那个提交。可你已经把分支删了。哎呀。
1. 在引用日志里找到 `topic1` 上你想要的那个提交。
1. 切换到那个提交（使 `HEAD` 进入分离状态）。

下面是在 Git 中执行的过程，至少先把前五步做完：

```text
$ echo 'Line 1' > foo.txt              # Create foo.txt
$ git add foo.txt
$ git commit -m 'added foo.txt'
[main (root-commit) 90bd7cc] added foo.txt
 1 file changed, 1 insertion($)
 create mode 100644 foo.txt
$ git switch -c topic1                 # Switch to topic1
Switched to a new branch 'topic1'
$ echo 'Line 1' > bar.txt              # Create bar.txt
$ git add bar.txt
$ git commit -m 'added bar.txt'
[topic1 4219f83] added bar.txt
 1 file changed, 1 insertion($)
 create mode 100644 bar.txt
$ echo 'Line 2' >> bar.txt             # Modify bar.txt
$ git add bar.txt
$ git commit -m 'appended to bar.txt'
[topic1 bf8b8cf] appended to bar.txt
 1 file changed, 1 insertion($)
$ git switch -                         # Switch back to main
Switched to branch 'main'
$ git branch -D topic1                 # Delete topic1
Deleted branch topic1 (was bf8b8cf).
```

此时，假设我们想回头看看在 `bar.txt` 上做过的那些提交。祝你用 `git log` 好运吧！

```text
$ git log
commit 90bd7cc6c3c530798872827ba02cb7db4fd422c2 (HEAD -> main)
Author: User <user@example.com>
Date:   Fri Oct 4 16:24:56 2024 -0700

    added foo.txt
```

就这？跟 `bar.txt` 有关的东西都跑哪儿去了？嗯，它们都在 `topic1` 的提交里，而那些提交是当前这个提交 `90bd7` 的后代。因为 `git log` 只显示祖先提交，所以我们根本看不到任何关于 `bar.txt` 的改动。

于是，我们终于迎来了本章的主角：引用日志（reflog）。来瞄一眼吧：

```text
$ git reflog
90bd7cc (HEAD -> main) HEAD@{0}: checkout: moving from topic1 to
                                 main
bf8b8cf HEAD@{1}: commit: appended to bar.txt
4219f83 HEAD@{2}: commit: added bar.txt
90bd7cc (HEAD -> main) HEAD@{3}: checkout: moving from main to
                                 topic1
90bd7cc (HEAD -> main) HEAD@{4}: commit (initial): added foo.txt
```

嘿，这还差不多！我看到自己对 `bar.txt` 做的修改全在里头了！而且左边还有对应的提交哈希！这就意味着我可以直接切换到那个提交！

```text
$ git switch --detach bf8b8cf
HEAD is now at bf8b8cf appended to bar.txt
$ git log
commit bf8b8cf826bbf667cdd088cfcecbc1086c24de3b (HEAD)
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Fri Oct 4 16:24:56 2024 -0700

    appended to bar.txt

commit 4219f83f22f8a90cb8d57128501facb58b292003
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Fri Oct 4 16:24:56 2024 -0700

    added bar.txt

commit 90bd7cc6c3c530798872827ba02cb7db4fd422c2 (main)
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Fri Oct 4 16:24:56 2024 -0700

    added foo.txt
```

日志有了……那文件内容还在吗？

```text
$ cat bar.txt
Line 1
Line 2
```

妥妥的！

我们再切回 `main`，看看会发生什么：

```text
$ git switch -
Warning: you are leaving 2 commits behind, not connected to
any of your branches:

  bf8b8cf appended to bar.txt
  4219f83 added bar.txt

If you want to keep them by creating a new branch, this may be a
good time to do so with:

 git branch <new-branch-name> bf8b8cf

Switched to branch 'main'
```

Git 这是在提醒我们：“嘿，等 90 天一到，我就把这两个提交给垃圾回收了。如果你想留着它们，就给它们挂个分支。”

而且它还贴心地告诉了我们具体怎么操作。

所以，哪怕我们之前强制删除了 `topic1`，要是事后反悔了，现在也能轻轻松松把它重建回来。来试试吧：

```text
$ git branch topic1 bf8b8cf
$ git switch topic1
Switched to branch 'topic1'
$ cat bar.txt
Line 1
Line 2
```

你看，当你以为提交彻底丢了的时候，引用日志能把你从各种坑里捞出来。

## 引用日志选择器

我们再看一遍刚才那段引用日志的输出：

```text
$ git reflog
598c84e (HEAD -> main) HEAD@{0}: checkout: moving from topic1 to
                                 main
dc3d6a3 HEAD@{1}: commit: appended to bar.txt
0789880 HEAD@{2}: commit: added bar.txt
598c84e (HEAD -> main) HEAD@{3}: checkout: moving from main to
                                 topic1
598c84e (HEAD -> main) HEAD@{4}: commit (initial): added foo.txt
```

看到里面像 `HEAD@{3}` 这样的玩意儿了吗？你可以直接用它们来检出特定的提交（而不用输入提交哈希）。

注意，`HEAD@{3}` **并不**表示“`HEAD` 之前的第 3 个提交”。但它确实是一个标识符，你可以用它来切换到某个特定的提交：

```text
$ git switch --detach HEAD@{1}
HEAD is now at dc3d6a3 appended to bar.txt
```

就是这么简单。

# 补丁模式：应用部分修改

很多 Git 命令都支持 `-p` 开关，它会让命令进入**补丁模式**（patch mode）。这是一个非常强大的模式，可以让你只挑选**一部分**修改来执行某个命令，而不是**全部**修改。

支持 `-p` 的命令包括 `add`、`reset`、`stash`、`restore`、`commit` 等等。

基本上，每当你对文件做了一堆修改，心里想着“我只想对其中**一部分**改动做点什么”的时候，补丁模式就能派上用场。

先来点术语：Git 把一组靠得很近的修改称作一个**变更块**（hunk）。举个例子，如果你修改了函数 `foo()` 添了几行，又修改了函数 `bar()` 添了几行，那么你很可能会得到两个变更块，每组修改各占一个。

补丁模式允许你自主选择要对哪些变更块进行操作。

## 在补丁模式下添加文件

假设你在一次提交里往某个文件添加了 `Line 1` 到 `Line 8`：

```text
Line 1
Line 2
Line 3
Line 4
Line 5
Line 6
Line 7
Line 8
```

然后我们做了两处修改，在文件的开头和末尾各加了一行：

```text
Line BEGIN
Line 1
Line 2
Line 3
Line 4
Line 5
Line 6
Line 7
Line 8
Line END
```

接着我正准备添加并提交，突然意识到：我现在只想添加 `Line BEGIN`，不想添加 `Line END`。

如果我用普通的 `git add`，它会把两处修改一股脑全放到暂存区。但如果我用 `git add -p`，就能二选一。来试试吧。

先看看我们的 diff：

```text
$ git diff
diff --git a/foo.txt b/foo.txt
index a982fdc..125f6ac 100644
--- a/foo.txt
+++ b/foo.txt
@@ -1,3 +1,4 @@
+Line BEGIN
 Line 1
 Line 2
 Line 3
@@ -6,3 +7,4 @@ Line 5
 Line 6
 Line 7
 Line 8
+Line END
```

仔细端详一下，你可以看到我们在顶部加了 `Line BEGIN`，在底部加了 `Line END`。（还记得吧，diff 里前面带 `+` 的行表示新增的内容。）

现在我们来用补丁模式添加：

```text
$ git add -p
diff --git a/foo.txt b/foo.txt
index a982fdc..125f6ac 100644
--- a/foo.txt
+++ b/foo.txt
@@ -1,3 +1,4 @@
+Line BEGIN
 Line 1
 Line 2
 Line 3
(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]?
```

哇，选项可真多！最容易记的是 `y` 表示“是（yes）”，`n` 表示“否（no）”。另外你也可以输入 `?` 来获取更详细的帮助说明。

同时我们看到这是总共 2 个变更块里的第 1 个（1/2），这很合理，因为我们在文件顶部和底部各有一处修改。

在当前这个例子里，我们确实想保留第一个变更块，所以回答 `y`。

然后就轮到第 2 个变更块（2/2）了：

```text
(1/2) Stage this hunk [y,n,q,a,d,j,J,g,/,e,p,?]? y
@@ -6,3 +7,4 @@ Line 5
 Line 6
 Line 7
 Line 8
+Line END
(2/2) Stage this hunk [y,n,q,a,d,K,g,/,e,p,?]?
```

对于这一块，我打算输入 `n` 不暂存它。随后我们就回到 shell 提示符了。

接下来我要输入 `git status` 看看当前的状态，但在此之前，我想让你先猜猜它会告诉我们什么。

我们现在有一处修改已经暂存，另一处修改还没有暂存。当文件有未暂存的修改时它处于什么状态？有已暂存的修改时又处于什么状态？我们现在两种情况同时都有，对吧？

```text
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   foo.txt

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working
  directory)
        modified:   foo.txt
```

果不其然！因为我们只对文件里的修改做了部分添加，已添加的修改进了暂存区，没添加的修改则还留在工作目录里。它**必然**如此，因为我们并没有暂存**所有**修改嘛！

现在，我们就可以直接把暂存区里这部分已添加的修改提交出去了。

## 在补丁模式下重置文件

某种程度上，`git add -p` 的反面就是 `git reset -p`。你可以用 `reset -p` 来有选择地修改**暂存区上**的变更块。

最后那半句话听起来可能有点怪，但你可以这样理解：`add -p` 是有选择地把工作树里的变更块添加到暂存区，而 `reset -p` 则是相对于某个特定提交，有选择地把暂存区里的变更块移除掉。

也就是说，我可以重置回之前的某个提交，但自己挑选要重置哪些变更块。

> **这既不是硬重置，也不是软重置，也不是混合重置。** 它自成一派。如果你在使用 `-p` 的同时试图指定某一种重置类型，Git 会直接报错。按理说这根本应该做成另一个独立的命令，但这就是 Git 嘛！

假设我有两个提交。第一个提交里，我添加了 `Line 1` 到 `Line 8`；第二个提交里，我添加了 `Line BEGIN` 和 `Line END`，跟前面的例子一样。

但现在我决定把 `Line END` 重置掉，可它跟其他改动混在同一个提交里。我可以用 `git reset -p` 把它单独拆出来。来动手吧。

这是我的日志：

```text
commit d2d5899a253d5ce277d4d5981d03a43e68da6677 (HEAD -> main)
Author: User Name <user@example.com>
Date:   Fri Oct 11 16:12:26 2024 -0700

    updated

commit aae754f46130b6d86680e74caa98642becc88d6e
Author: User Name <user@example.com>
Date:   Fri Oct 11 16:12:04 2024 -0700

    added
```

我想针对较早的提交 `aae75` 做一次部分重置。对第一个变更块我会回答“否”（不想重置它），对第二个变更块回答“是”（想重置它）。过程如下：

```text
$ git reset -p aae75
diff --git b/foo.txt a/foo.txt
index 125f6ac..a982fdc 100644
--- b/foo.txt
+++ a/foo.txt
@@ -1,4 +1,3 @@
-Line BEGIN
 Line 1
 Line 2
 Line 3
(1/2) Apply this hunk to index [y,n,q,a,d,j,J,g,/,e,p,?]? n
@@ -7,4 +6,3 @@ Line 5
 Line 6
 Line 7
 Line 8
-Line END
(2/2) Apply this hunk to index [y,n,q,a,d,K,g,/,e,p,?]? y
```

第一个问题在问：“你要移除 `Line BEGIN` 吗？”我说“否（`n`）”。第二个问题在问：“你要移除 `Line END` 吗？”我说“是（`y`）”。

现在我们处于什么状态？

```text
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   foo.txt

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working
  directory)
        modified:   foo.txt
```

嗯，来看看暂存区和 `HEAD` 之间的差异吧：

```text
$ git diff --staged
diff --git a/foo.txt b/foo.txt
index 125f6ac..e0e1d89 100644
--- a/foo.txt
+++ b/foo.txt
@@ -7,4 +7,3 @@ Line 5
 Line 6
 Line 7
 Line 8
-Line END
```

这告诉我们，与 `HEAD` 相比，暂存区里已经移除了 `Line END`。太棒了，这正是我们用 `reset -p` 想要的效果。所以一切都在正轨上。

那为什么 `foo.txt` 同时又显示为已修改（modified）呢？来看看：

```text
$ git diff
diff --git a/foo.txt b/foo.txt
index e0e1d89..125f6ac 100644
--- a/foo.txt
+++ b/foo.txt
@@ -7,3 +7,4 @@ Line 5
 Line 6
 Line 7
 Line 8
+Line END
```

这告诉我们，与暂存区相比，工作树在末尾多出了 `Line END`。

果不其然，如果我们查看工作树里的 `foo.txt` 文件，**里面依然留着 `Line END`**。

```text
$ cat foo.txt
Line BEGIN
Line 1
Line 2
Line 3
Line 4
Line 5
Line 6
Line 7
Line 8
Line END
```

这到底意味着什么呢？意思是说，`reset -p` 只动了暂存区，并没有动工作树。我们的工作树还和上一次提交时一模一样（运行 `git diff HEAD` 不会显示任何差异）。

诚然，这很可能并不是你最终想要的。你可能想把那个变更块重置掉，并且让工作树也一并同步成去掉那个变更块的样子。

不过我们依然能做到！别忘了，被重置的那个变更块此刻正乖乖待在暂存区里等着提交呢！来提交吧：

```text
$ git commit -m "remove END"
[main 46badfe] remove END
 1 file changed, 1 deletion(-)
```

好了。现在暂存区和 `HEAD` 一致了，两者都去掉了 `Line END`。但就像 `status` 告诉我们的那样，`Line END` 依然留在工作树里：

```text
$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working
  directory)
        modified:   foo.txt
```

那怎样把这次重置的改动同步回工作树呢？答案就在上面的提示里：

```text
$ git restore foo.txt
```

搞定。现在各方终于步调一致，`Line END` 被彻底移除了。

> **在补丁重置期间，还有另一种方法可以同步暂存区和工作树。** 执行完 `reset -p` 后，你可以用下面这条命令把 `foo.txt` 从暂存区复制到工作树：
>
>
>   ```text
>   git checkout -- foo.txt
>   ```
>
>
>   这样暂存区和工作树就保持一致了，等你完成提交时，所有地方也都会步调一致。

## 其他支持补丁模式的命令

你还可以把 `-p` 用在 `stash`、`restore`、`commit` 以及其他命令上。交互界面和上面介绍的基本相同。想了解某个具体命令的详细用法，请查阅它的手册页（manual page）。

# 拣选（Cherry-Pick）：引入特定的提交

假设你正在 `branch1` 上干活，同时在 `branch2` 上修了一个 bug。你还不打算把 `branch2` 上的**所有**改动都合进 `branch1`，但你又非常想先把那个 bug 修了。

好在真有办法做到！你可以用 `git cherry-pick` 把单个提交合并到当前分支里。你只需要告诉它要把哪个提交拉进来就行。

## 拣选示例

假设我们在 `main` 分支上有一个叫 `foo.txt` 的文件，初始提交里存着以下内容：

```text
Line 1
Line 2
Line 3
Line 4
Line 5
Line 6
Line 7
Line 8
Line 9
Line 10
```

真是个激动人心的文件啊。

现在我们切换到另一个分支，极具创意地把它叫做 `branch`。

在这个分支上，我们做点事情。首先，在末尾加上两行并提交：

```text
Line 1
Line 2
Line 3
Line 4
Line 5
Line 6
Line 7
Line 8
Line 9
Line 10
Branch: Line 101
Branch: Line 102
```

接着，我们在中间插入一行，再次提交：

```text
Line 1
Line 2
Line 3
Line 4
BRANCH: INSERTED LINE 5
Line 5
Line 6
Line 7
Line 8
Line 9
Line 10
Branch: Line 101
Branch: Line 102
```

另外，我们顺手在这里建一个叫 `checkpoint` 的分支，让接下来的演示省事一点。你并**不是非得**这么做，只是这样一来我们就能用分支名而不是提交哈希来拣选这个提交。当然，你也可以跳过这一步，直接用哈希。

```text
$ git branch checkpoint
```

> **这并不会切换分支。** 它只是在当前提交上新建一个分支。`HEAD` 仍然像之前一样指向 `branch`。

最后，我们在末尾再加两行，做最后一次提交。

于是，现在 `branch` 上的文件内容是这样的：

```text
Line 1
Line 2
Line 3
Line 4
BRANCH: INSERTED LINE 5
Line 5
Line 6
Line 7
Line 8
Line 9
Line 10
Branch: Line 101
Branch: Line 102
Branch: Line 103
Branch: Line 104
```

来看看日志，确认一下我们现在手头都有什么：

```text
commit 9336292f73b4ace717644336f72458681c1bb761 (HEAD -> branch)
Author: Branch User Name <branch-user@example.com>
Date:   Sun Oct 20 13:08:30 2024 -0700

    branch: added line 103-104

commit 407f212f12f79902818431a174706cfdc30d509b (checkpoint)
Author: Branch User Name <branch-user@example.com>
Date:   Sun Oct 20 13:08:30 2024 -0700

    branch: inserted line 5

commit 9533e0bdd5cba7d65401c3180b34b01700a7906e
Author: Branch User Name <branch-user@example.com>
Date:   Sun Oct 20 13:08:30 2024 -0700

    branch: added line 101-102

commit d6953bd746c813f5ba545cf0fd6044fd78e2c617 (main)
Author: User Name <user@example.com>
Date:   Sun Oct 20 13:08:30 2024 -0700

    added
```

好——演示的准备工作就绪。现在该拣选（cherry-pick）了！

接下来我们要切回 `main`，然后把中间插入第 5 行的那一个提交拣选过来。你随时都可以用它的提交哈希（`407f2`）来操作，不过既然我们刚才在那里留了个 `checkpoint` 分支，就直接用分支名吧。

来吧：

```text
$ git switch main
Switched to branch 'main'

$ git cherry-pick checkpoint
Auto-merging foo.txt
[main 9254663] branch: inserted line 5
 Date: Sun Oct 20 13:08:30 2024 -0700
 1 file changed, 1 insertion(+)
```

这**应该**只把新插入的第 5 行带了过来，而没有带入其他任何改动。我们来看看 `main` 上的 `foo.txt`：

```text
Line 1
Line 2
Line 3
Line 4
BRANCH: INSERTED LINE 5
Line 5
Line 6
Line 7
Line 8
Line 9
Line 10
```

它就在那儿！

> **等等——这不就是一次合并（merge）吗？** 还真不是！注意我们在 `branch` 上是**先**添加了第 101–102 行，才插入第 5 行的。然而那个更早的提交并没有出现在 `main` 里。我们是从一连串提交中，把包含第 5 行的那单个提交给**拣选**了出来，忽略了它前面和后面的其他提交！

现在再看看 `main` 上的 `git log`：

```text
commit 92546636d05fa85218ca18a0cd705ddc14fa8b64 (HEAD -> main)
Author: Branch User Name <branch-user@example.com>
Date:   Sun Oct 20 13:08:30 2024 -0700

    branch: inserted line 5

commit d6953bd746c813f5ba545cf0fd6044fd78e2c617
Author: User Name <user@example.com>
Date:   Sun Oct 20 13:08:30 2024 -0700

    added
```

这里有两件非常神奇的事值得注意：

1. 日志里保留了原作者的信息。注意作者是 `branch-user@example.com`，而不是 `user@example.com`，尽管执行拣选操作的是后者。这倒不算太让人意外，只不过……
1. 拣选过来的提交在 `main` 里的哈希值和在 `branch` 里不一样！在 `branch` 里它是 `407f2`，到了这里却变成了 `92546`。不过这也**必须**如此，因为它的完整内容是全新的。也就是说，整个提交图里再没有别的提交让 `foo.txt` 长成现在这副模样，所以它必须拥有一个独一无二的提交哈希[^39]。

不过，并非每次拣选都能这么一帆风顺！

## 拣选冲突

没错，拣选当然也可能引发冲突。这可能是因为你改动了和被拣选提交相同的行，也可能是因为被拣选提交依赖的某些上下文代码行在你这边并不存在。

不管怎样，解决冲突的流程和 `merge` 或 `rebase` 大同小异。如果有需要，可以回去复习一下那两章的内容。

不过到这会儿，我希望你对这套流程已经驾轻就熟了。首先，把文件改**对**（Right），然后 `add` 它，接着（就像 `rebase` 一样）用 `git cherry-pick --continue` 来**继续**。一路重复，直到所有内容都干干净净地合进来。

# 这段代码该怪谁？（Blame）

假设你在共享代码库里发现了某段明显写错的代码。或者客气点说，你发现了某段“**耐人寻味**”的代码。

而你想知道，这堪称**鬼斧神工**的代码到底该怪谁。

这时，一条简单的 Git 命令就能为你指点迷津。

下面是一段截断过的示例输出（为了能塞进书页边距里）：

```text
$ git blame --date=short foo.py
8c96991f (Alice 2024-10-08  4) def encode_data(message, value):
8c96991f (Alice 2024-10-08  5)     encoded_message = message.enco
8c96991f (Alice 2024-10-08  6)     encoded_value = value.to_bytes
3b0b0e76 (Chris 2024-10-09  7)     length = len(encoded_message)
3b0b0e76 (Chris 2024-10-09  8)     encoded_length = length.to_byt
8c96991f (Alice 2024-10-08  9)
8c96991f (Alice 2024-10-08 10)     data = encoded_length + encode
8c96991f (Alice 2024-10-08 11)
8c96991f (Alice 2024-10-08 12)     return data
```

我加了 `--date=short` 开关来进一步压缩输出，好让它能放进书里。否则它会显示完整的时间戳。

在这个编出来的例子里，我们看到这个函数的大部分代码都是 Alice 提交的，但第二天 Chris 过来修改或添加了中间那几行。

现在真相大白了。

## 更花哨的追溯用法

你可以加上 `--color-lines` 开关来获得彩色输出，不同提交之间会交替配色。非常带感。如果你想让它一直生效，可以设置 `color.blame.repeatedLines` 配置项。

前面我们已经见过用 `--date=short` 把日期缩短一点。

你可以用 `-e` 或 `--show-email` 来显示贡献者的电子邮箱地址。

用 `-M` 可以可靠地检测同一文件内被移动或复制的代码行。用 `-C` 则可以跨多个文件做同样的检测。

最后，你的 IDE（比如 VS Code）可能原生或通过扩展支持 blame 功能。有些人甚至一直开着这个功能。

# 配置

很久很久以前，在这本书刚开头的时候，我们做过一点 Git 配置。当时我们运行了：

```text
$ git config set --global user.name "Your Name"
$ git config set --global user.email "your-email@example.com"
```

我们执行那两条命令时，Git 把配置信息写进了一个文件，里面的设置会对你系统上所有的 Git 仓库生效。

当然，除非你在本地配置里把它们覆盖掉。不过这事儿咱们稍后再聊。

> **有些人可能会说：“嘿，我用 `git config` 设置变量时从来没写过 `set` 呀！”** 你说得没错。但那是 `git config` 的旧式、已弃用写法。如果你用的 Git 版本比较老，那种已弃用的写法可能还是唯一能用的方式。所以如果你用新写法报错了，请看后面的“较旧版本的 Git”一节。

我们再来仔细看看其中一行：

```text
$ git config set --global user.name "Your Name"
                              ↑          ↑
                           variable    value
```

这一行里有两个主要部分：

1. 一个**变量**（variable），也就是我们要设置值的那个配置项。
1. 一个**值**（value），也就是我们要赋给那个变量的值。

在上面这个例子里，变量是 `user.name`，值是 `"Your Name"`。

> **`user.name` 和 `user.email` 这两个变量的作用**，是设置会写进你提交记录里的名字和邮箱！这就是你提交时的身份！顺带一提，只要把别人的名字和邮箱填进去，就轻而易举能冒充世界上任何一个人。为了缓解这个问题，一种办法是对你的提交进行数字签名[^40]，我们在“切换身份”那一章会多聊一点。

如果本章里的命令让你遇到了报错，请查看后面的“较旧版本的 Git”一节。

## 本地配置

在上面的 `git config` 命令里，你可能注意到了 `--global` 开关：

```text
$ git config set --global user.name "Your Name"
```

除非你明确加上 `--global`，否则 Git 会默认你指的都是本地配置。

什么是本地配置？就是只对你当前所在的这个仓库生效、对其他仓库不起作用的配置。

**本地配置里的选项会覆盖全局配置！**

举个实际例子说明为什么会这么做。假设你有一个个人邮箱用来折腾好玩的项目，还有一个外包工作邮箱用来接活干。但因为你是自由职业者，所有这些项目都在同一台电脑上。

不过，你希望接活的项目用你的职业身份（名字和邮箱），而自己玩的项目用你的黑客身份。

一种做法是在全局这样配置：

```text
$ git config set --global user.name "HAx0rBYnit3"
$ git config set --global user.email "l333T@example.com"
```

这样它就会成为你所有仓库的默认配置。然后你为某份工作新建了一个仓库：

```text
$ git init corporate_job_12
Initialized empty Git repository in /user/corporate_job_12/.git/
```

我们钻进这个目录，专门为这个仓库设置本地配置（因为没加 `--global`，所以是本地的）：

```text
$ cd corporate_job_12
$ git config set user.name "Professional Name"
$ git config set user.email "professional@example.com"
```

现在，只有在 `corporate_job_12` 目录里提交时，才会使用我们的职业姓名和邮箱。在其他所有地方，我们依然用着炫酷的黑客大名。

你可以通过指定本地配置，按仓库逐一覆盖任何全局配置项。

最后，每个仓库的本地配置都保存在仓库根目录下的 `.git/config` 文件里。

## 列出当前配置

你可以用 `git config list` 查看当前配置。如果只想看全局配置，加上 `--global` 标志即可。

```text
$ git config list
user.name=HAx0rBYnit3
user.email=l333T@example.com
init.defaultbranch=main
core.repositoryformatversion=0
core.filemode=true
core.bare=false
core.logallrefupdates=true
user.name=Professional Name
user.email=professional@example.com
```

可以看到里面 `user.name` 和 `user.email` 各出现了两次。前面那组来自全局配置，后面那组来自本地配置，会把前面的值覆盖掉。

## 获取、设置与删除变量

“获取（get）”示例：

```text
$ git config get user.name
Professional Name
```

注意它只返回当前生效的值（在这个例子里是本地值），尽管我们刚才用 `git config list` 看到全局值和本地值都在里面。

“设置（set）”我们已经见过了：

```text
$ git config set user.name "Harvey Manfrengensenton"
```

这里的双引号是为了让 shell 把这个名字当作一整个参数传进去。通常 shell 会按空格拆分所有参数。你也可以用单引号，如果值里面包含特殊 shell 字符的话单引号会很有用。给各位 shell 发烧友道个歉，这里给一条粗暴简化的规则：只要值里面有空格，就拿引号把它括起来。

`set` 会覆盖 `user.name` 变量之前已有的任何值。

最后但同样重要的是，我们可以用 `unset` 删除一个变量：

```text
$ git config unset user.name
```

## 一些常用变量

想知道有哪些变量可以设置，可以去查阅对应命令的手册页。通常在你最喜欢的搜索引擎里搜 `man git 某某命令`，点第一条结果就能找到。比如想找 `git pull` 的配置变量，搜 `man git pull` 点第一条就行。

话虽如此，`git config` 的手册页里也有一长串变量清单可供翻阅[^41]。

下面列出一些好玩又常用的变量：

| 变量 | 说明 |
| --- | --- |
| `user.name` | 你的名字 |
| `user.email` | 你的电子邮箱 |
| `pull.rebase` | 设为 `true` 时，pull 会尝试变基（rebase）；设为 `false` 时，会尝试合并（merge）。 |
| `core.editor` | 用于编辑提交信息等的默认编辑器。可以设为 `vim`、`nano`、`code`、`emacs` 或随便什么你喜欢的编辑器。 |
| `merge.tool` | 你的默认合并工具，例如 `meld` 等。 |
| `diff.tool` | 你的默认差异比较工具，例如 `vimdiff`。 |
| `difftool.prompt` | 设为 `false` 可以让 Git 别老是问你要不要启动 difftool。 |
| `color.ui` | 设为 `true` 可获得更丰富多彩的 Git 输出。 |
| `core.autocrlf` | 如果你在 Windows 上**且不在 WSL 中**，同时远程仓库使用 Unix 风格换行符，而你希望在工作目录中使用 Windows 风格换行符，就设为 `true`。在其他系统上设为 `input`。这全都是为了应付 Windows 古老的换行符。 |
| `commit.gpgsign` | 如果你配置了 GPG 提交签名并且希望每次提交都自动签名，就设为 `true`。 |
| `help.autocorrect` | 设为 `0` 时，如果你拼错了命令，Git 会提示它猜测你想打的命令；设为 `immediate` 会立刻执行纠正后的命令；设为 `prompt` 会先询问你是否要执行。 |

再强调一次，类似的配置变量还有**一大堆**。想了解更多请去翻阅官方文档。

## 直接编辑配置文件

你可以直接启动编辑器（由 `core.editor` 变量指定的那个）来编辑配置文件。有些人可能会觉得这样更方便。

我可以这样启动编辑器：

```text
$ git config edit
```

加上 `--global` 标志就能编辑全局配置文件。

进入编辑器后，你会看到类似下面这样的配置文件：

```c
[core]
	repositoryformatversion = 0
	filemode = true
	bare = false
	logallrefupdates = true

[user]
	name = Your Name
	email = user@example.com
```

仔细看，你能找到 `user.name` 和 `user.email` 落在哪儿了。配置文件就是这么组织的。

于是你可以直接在这里修改并保存。有些人可能会觉得这比在命令行里增改变量更顺手。

> **如果你手滑把配置文件改坏了，那接下来可有得玩了。** 你将无法再运行 `git config edit`，只能用你喜欢的文本编辑器手动去修这个配置文件。
>
>
>   本地配置文件位于对应仓库根目录下的 `.git/config`。
>
>
>   全局配置文件在 Unix 类系统上位于 `~/.gitconfig`，在 Windows 上位于 `C:\Users\YourName\.gitconfig`。
>
>
>   在编辑器里打开对应的文件，修好错误并保存，之后 `git config edit` 就又能正常工作了。

## 条件配置

这部分内容其实有点超出我想讲的范围，但它挺酷的，值得一提。

在 Git 配置文件中，你可以**包含**（include）其他配置文件。如果你的配置文件已经庞大得离谱，这能帮你按逻辑把它们拆分开。

你还可以做**条件包含**（conditional include）。也就是说，你可以根据某个条件是否成立，来决定要不要包含某个配置文件。

可检测的条件包括：

- 当前仓库位于哪个目录
- 你当前是否处在某个特定分支上
- 是否配置了某个特定的远程仓库

这给了你极大的灵活度。就我个人而言，这些功能远远超出了我的需求，我从来没用过，但这只是我个人习惯罢了。

更多信息和示例可以查阅官方文档[^42]。

## 较旧版本的 Git

我默认你安装的是较新版本的 Git。但如果不是，这些命令的写法可能会有所不同。

`git config` 的 Git 手册页里有一份完整的变更汇总[^43]。

下面是我们在本章中使用的现代命令写法：

```text
git config get user.email                        # Get
git config set user.email "user@example.com"     # Set
git config unset user.email                      # Delete
git config list                                  # List
git config edit                                  # Edit
```

下面是对应的旧版等效写法：

```text
git config user.email                            # Get
git config user.email "user@example.com"         # Set
git config --unset user.email                    # Delete
git config --list                                # List
git config --edit                                # Edit
```

能用新写法的话，尽量用新写法！

# Git 别名

有些 Git 命令敲起来可能挺费劲的。到目前为止，我们还没干过什么**太**复杂的活儿，但迟早会遇上的。

比如说，你想在 `git log` 里顺便看看每次提交改了哪些文件名。这没问题，告诉它一声就行：

```text
$ git log --name-only
```

这完全能行。

但假设（就拿它举个例子）你发现自己**经常**要敲这条命令。那敲多了就会很烦人。

要是能自己造个新命令，比如 `git logn`，让它干一模一样的事，岂不是省事多了？

这就是别名（alias）的用武之地。

本章假设你已经读过“配置”一章。特别提醒：如果下面这些命令报错，请回去看看“较旧版本的 Git”那一节。

## 创建别名

别名是通过配置接口来创建的。本质上，你只需要设置一个名为 `alias.myname` 的变量，其中 `myname` 就是新命令的名字。

假设你想把 `git logn` 设成 `git log --name-only` 的别名，可以这样做：

```text
$ git config set --global alias.logn 'log --name-only'
```

从现在起，你就可以直接运行：

```text
$ git logn
```

它就会作为 `git log --name-only` 的别名，实际执行那条命令。

我猜 Git 内部有一堆内置命令（比如 `log` 和 `push`），当你让它运行一个不是内置命令的东西时，它就会去查有没有对应的 `alias` 变量；如果有，就把它替换过去执行。我有 99% 的把握，底层就是这么干的。

既然别名本身就是普通的配置变量，那么获取、设置和删除它们的方法就跟“配置”一章里讲的完全一样。

## 查看别名

既然别名就是配置变量，直接获取它们就能看到内容：

```text
$ git config get alias.logx
```

如果想一口气查看所有别名，可以运行这条命令：

```text
$ git config get --all --show-names --regexp '^alias\.'
```

这命令长得超烦人。我建议你给它也起个别名。芜湖！

> **较旧版本的 Git** 请改用下面这条命令：
>
>
>   ```text
>   $ git config --get-regexp ^alias\.
>   ```

## 一些实用的别名示例

下面有些命令为了适应书页宽度拆成了多行。你可以把它们写在一行里，也可以原样照敲——行尾的 `\` 转义符会告诉 shell 这条命令延续到下一行。

**添加所有已修改的文件**，用 `git adda`。用这个要小心，因为你可能会把不想加的文件也加进去！

```text
$ git config set alias.adda "add --all"
```

**更紧凑的日志**，附带提交图，用 `git logc`。

```text
$ git config set alias.logc "log --oneline --graph --decorate"
```

**对比暂存区与仓库的差异**，用 `git diffs`。

```text
$ git config set alias.diffs "diff --staged"
```

**让 `git aliases` 显示所有别名**，用 `git aliases`。

```text
$ git config set alias.aliases \
  "config get --all --show-names --regexp '^alias\.'"
```

**非常多彩且高度定制的日志**，用 `git lol`。

（复制粘贴时请务必一字不差地保留里面的空格，否则 shell 和/或 Git 会不高兴的。）

```text
$ git config set alias.lol "log --graph"\
" --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s"\
" %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"
```

最后这条别名重度用到了 `--pretty` 格式化选项，它能让你对输出样式拥有极高的控制权。更多信息请查阅 `git log` 手册页中的“Pretty Formats”一节[^44]。

## 查看 Git 的别名展开过程

假设你添了个别名，但它跑不起来。一运行就报个错，你又看不太明白到底哪儿出了问题：

```text
$ git logx
fatal: unrecognized argument: --foobar
```

你可以在命令行开头加上 `GIT_TRACE=1`，让 Git 吐出更多调试信息。

> **这会把环境变量 `GIT_TRACE` 设为 `1`**，但仅对这一次命令生效，不会持久化保存。Git 知道去检查 `GIT_TRACE`，一旦发现它就会改变自身行为。

下面是一段示例输出：

```text
$ GIT_TRACE=1 git logx
14:09:28.502707 git.c:758               trace: exec: git-logx
14:09:28.502750 run-command.c:666       trace: run_command: git-l
14:09:28.502905 git.c:416               trace: alias expansion: l
14:09:28.502913 git.c:816               trace: exec: git log --fo
14:09:28.502916 run-command.c:666       trace: run_command: git l
14:09:28.502926 run-command.c:758       trace: start_command: /us
14:09:28.504192 git.c:472               trace: built-in: git log
fatal: unrecognized argument: --foobar
```

遗憾的是，为了塞进纸质书的版面，我不得不把右边截断了一部分，偏偏右边才是我们真正想看的内容。别急，马上就看。

先看左边。我们看到的是时间戳，以及 Git 源码里是哪个部分输出了这条追踪信息。最后以我们的报错收尾。

现在往右滚动，只看 `trace:` 后面的部分：

```text
trace: exec: git-logx
trace: run_command: git-logx
trace: alias expansion: logx => log --foobar
trace: exec: git log --foobar
trace: run_command: git log --foobar
trace: start_command: /usr/lib/git-core/git log --foobar
trace: built-in: git log --foobar
```

可能得稍微筛一下，我们只挑包含 `run_command` 和 `alias expansion` 的那几行来看：

```text
trace: run_command: git-logx
trace: alias expansion: logx => log --foobar
trace: run_command: git log --foobar
```

这下我们清清楚楚地看到什么被展开成了什么，调试起来会方便很多。

对这么简单的例子来说，这招可能有点杀鸡用牛刀，但碰到某些极其复杂的别名时，这个技巧就能帮上大忙了。

# 切换身份

在使用 Git 干活时，有几种方式用来标识你的身份。

它们分别存放在：

- `user.name` 和 `user.email` 配置变量中
- 你用来向 GitHub 等远程服务器进行身份验证的 SSH 密钥中
- 你用来给提交签名的 GPG 密钥中（较少见）

如果你永远只用一套身份，那当然省心；但有时候你可能会想切换不同的身份。比如，平时自己折腾好玩的项目时你用一套个人身份和 SSH 密钥，结果接了份外包合同，你想改用职业邮箱，还得用另一把 SSH 密钥去连另一台服务器。

我们来看看这些信息的默认设置是什么，以及如何按单个仓库来修改它们。

## 修改用户配置变量

假设你有些仓库是工作用的，有些是自己玩的，或者你想针对不同仓库使用不同的工作邮箱或个人邮箱，这时就需要修改用户配置变量。

> **所有人——包括我在内——都会告诫你：千万别用公司配发的工作电脑干私活**，尤其是如果你的“私活”还是给别人做外包，那就更万万使不得。话虽如此，自由职业者常常同时接好几个项目（而且用的是自己的电脑），有时候自己写着玩的项目也想按项目用不同的邮箱。

我们在“配置”那一章已经讲过这事了，修改随每次提交附带的本地身份其实很简单：把 `user.name` 和 `user.email` 改成你想要的就行。

在目标仓库里，设置本地配置来覆盖全局配置：

```text
$ git config set user.name "My Alter Ego User Name"
$ git config set user.email "alterego@example.com"
```

这样一来，以后在这个仓库里做提交时，附带的就是这个身份。其他仓库里的提交依然会遵循你的全局用户名和邮箱（除非你在那些仓库里也做了覆盖）。

## 更换 SSH 身份验证密钥

如果你要连接某个人的私有远程仓库（比如他们自己搭了个 Gitea 站点之类的），需要专门配一把不同的 SSH 密钥来访问那个站点，同时又想继续用原来的 SSH 密钥访问个人 GitHub，那就要用到这一节的内容了。怎么让所有其他仓库继续用 GitHub 那把密钥，只让这一个仓库用备用 SSH 密钥呢？

这稍微复杂一点，有好几种实现方式[^45]，这里我分享我最喜欢的一种。

先补充点背景知识。运行 `ssh` 命令时，它需要知道自己以什么身份连接。除非你另行指定，否则它会使用默认身份（存放在 `~/.ssh/id_something` 这样的文件里，比如 `id_ed25519`）。

你可以在命令行里用 `ssh` 的 `-i` 开关来指定密钥。

假设你的 `.ssh` 目录里有两把私钥：`id_ed25519` 和 `id_alterego_ed25519`。第一把是 SSH 默认使用的密钥。但如果我们想用另一把，可以这样指定：

```text
$ ssh -i ~/.ssh/id_alterego_ed25519 example.com
```

老实说，每次这么敲挺折磨人的，所以有些人会在 SSH 配置文件里按主机名指定对应的密钥。但我们今天不走那条路。

相反，我们可以为当前仓库在本地设置 `core.sshCommand` 变量，直接告诉 Git 使用特定的身份。这个变量保存的就是 Git 用来建立连接的 SSH 命令（默认就是 `ssh`）。我们来覆盖它：

```text
$ git config set core.sshCommand \
    "ssh -i ~/.ssh/id_alterego_ed25519 -F none"
```

（上面这条命令为了适应页边距拆成了两行——平时写在一行就行，行尾的 `\` 是 Bash 的续行符。）

等等——后面那个 `-F none` 是干嘛的？那是个保险措施，用来告诉 SSH 忽略它的默认配置文件。还记得我前面说过有人会在 SSH 配置里按域名指定身份吗？加上 `-F none` 就能把它覆盖掉，毕竟我们这里本来就是为了覆盖默认行为。

我之所以喜欢这种做法，是因为它可以轻松地按仓库单独配置，而且配置信息就跟着仓库走（而不是塞在环境变量里，或者放在跟仓库八竿子打不着的 SSH 配置文件里）。

## 更换 GPG 签名密钥

如果你用 GPG 密钥[^46]来签名，只要拿到密钥的指纹（或者邮箱，抑或其他能被 GPG 识别的唯一标识符），就能指定具体使用哪把密钥。

抱歉，配置 GPG 密钥对超出了本书的范围。不过在 Git 这边，一次性配置看起来是这样的：

```text
$ git config gpg.format gpg
$ git config commit.gpgsign true
```

先找出你想要的那把私钥：

```text
$ gpg --list-secret-keys --keyid-format LONG
/user/.gnupg/pubring.kbx
------------------------------
sec   rsa4096/0123456789ABCDEF 2022-01-01 [SC] [expires: 2025-01-
      9993456789ABCDEF0123456789ABCDEF01234567
uid                 [ultimate] Personal User Name <personal@example.com>
ssb   rsa4096/9993456789ABCDEF 2022-01-01 [E] [expires: 2025-01-0
sec   ed25519/ABCDEF0123456789 2022-01-01 [SC] [expires: 2025-01-
      FFFDEF0123456789ABCDEF0123456789ABCDEF01
uid                 [ultimate] Professional User Name <professional@example.c
ssb   rsa4096/FFFDEF0123456789 2022-12-06 [E] [expires: 2024-12-0
```

（为了塞进书页，输出右侧已经裁剪过。）

找到你想使用的身份。在这个例子里，假设我们要用“Professional User Name”。找到它上方对应的那一行 `sec`，把加密类型（通常是 `rsa4096` 或 `ed25519`）后面的那串字符复制下来。在这个编造的例子里，就是 `ABCDEF0123456789`。

然后我们在本地为这个仓库配置使用这把特定密钥：

```text
git config set user.signingkey ABCDEF0123456789
```

之后你给提交签名时，用的就是这把密钥了。

## 更换 SSH 签名密钥

除了 GPG 之外，你也可以用 SSH 密钥来给提交签名。可以用 `ssh-keygen` 生成一把签名密钥：

```text
$ ssh-keygen -t ed25519
```

如果之前还没配过，需要做一下一次性配置。如果你想让它对所有仓库生效，就加上 `--global`。这会告诉 Git 使用 SSH 密钥，并且始终给提交签名：

```text
$ git config gpg.format ssh
$ git config commit.gpgsign true
```

接着就可以设置用来签名的密钥了。把下面命令里的路径改成指向你的公钥：

```text
$ git config user.signingkey ~/.ssh/id_ed25519_signing.pub
```

最后，我们还要把你的信息加到 `allowed_signers` 文件里。这个文件放哪儿都行；在这个例子里我们放在 `~/.ssh/` 下，不过你也可以按需给每个仓库单独配一个。

这最后一步的第一件事，是告诉 Git 你的 `allowed_signers` 文件在哪里：

```text
$ git config gpg.ssh.allowedSignersFile "~/.ssh/allowed_signers"
```

这个文件的内容至少应该包含两个字段：第一个是你提交时用的 `user.email` 配置变量里的电子邮箱地址；第二个是你的 `user.signingkey` 变量指向的公钥内容副本。注意，你要放进去的是那个公钥文件的**内容**，而不是文件名。

`allowed_signers` 文件里的一行示例如下（为了排版做了截断）：

```text
user@example.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAmaTS47vRmsKy
```

你可以在这个文件里写多行，用来配置多个身份。

# 修补提交

Git 赋予了你一种能力，让你能够相对轻松地修补（amend）最近一次提交。

> **注意！**本节涉及修改历史记录，别忘了那条“修改历史第一铁律”：凡是已经推送出去的内容，切不可篡改其历史，否则别人可能早就拉取了你之前的改动，导致双方的提交历史彻底脱节，随之而来的就是一阵鸡飞狗跳的咆哮。
>
>
>   简而言之，只要你已经把改动推送出去了，就默认别人已经拉取了它；此时再去修补提交（即改写历史），就会带来无穷无尽的麻烦。
>
>
>   更简而言之：只要推送了，就太晚了。别再修补那次提交了。

那么，这功能都有哪些使用场景呢？

- 也许你把提交信息写砸了，想重写一遍。
- 也许你忘了把某些文件加进去。

这种事儿咱们大伙儿肯定从来没干过，对吧？

## 修补提交信息

这个非常简单。来看一个我搞砸了的提交示例。注意，此时它已经完全提交完毕——我已经运行了 `git commit`。但最关键的是，我还没推送。

先看看状态和日志：

```text
$ git status
On branch main
nothing to commit, working tree clean
$ git log
commit d7fba6838a689c3de15a27e272e8e4123d7c2460 (HEAD -> main)
Author: User <user@example.com>
Date:   Thu Nov 21 20:39:04 2024 -0800

    addded
```

提交信息里多打了一个“d”。修正它就是这么简单：

```text
$ git commit --amend
```

这条命令会直接把你带进编辑器，在里面修改提交信息即可。

如果我不想打开编辑器，也可以直接在命令行搞定：

```text
$ git commit --amend -m "the new commit message"
```

注意，这样做会保留原提交的作者信息。（99.9999% 的情况下这正是你想要的，因为原本的作者八成就是你自己。）如果你想修改提交者身份，就需要先用 `git config` 重新配置身份信息，然后再运行：

```text
$ git commit --amend --reset-author
```

## 向提交中添加文件

呃啊！你刚做完提交，却发现漏加了一个文件！你把 `foo.c` 和 `bar.c` 都加进去了，唯独落下了 `baz.h`！

来看一眼：

```text
$ ls
bar.c  baz.h  foo.c
$ git log --name-only
commit b307686933dca3db718e6a3e3f8226be11e7e278 (HEAD -> main)
Author: User <user@example.com>
Date:   Thu Nov 21 20:47:08 2024 -0800

    added

bar.c
foo.c
```

好，那怎么把 `baz.h` 塞进去呢？按这两步来：

1. 运行 `git add baz.h` 将它添加到暂存区。
1. 运行 `git commit --amend` 将它并入这次提交。

这同样会打开编辑器让你修改提交信息。你可以原封不动直接保存退出，也可以在命令行用 `-m` 选项指定一条新的提交信息。

或者，如果你只是补加文件，可能压根不需要改提交信息。这种情况下，你只需运行：

```text
$ git commit --amend --no-edit
```

这会直接执行修补操作，完全不会动提交信息。

大功告成——你可以如此轻松地修补最近一次提交。只要务必确保在动手之前还没推送出去就行。

# 差异对比工具

平心而论，直接看 `diff` 的输出确实挺费劲的。不过我发誓，看多了你真的会习惯的。我自己就天天看。

话虽如此，能看到更**直观**的画面确实更舒服——比如旧版本在左边、新版本在右边，一眼就能看明白的那种。

> **如果你在使用 VS Code 或其他某些 IDE**，你本来就免费自带了挺好用的差异对比功能，不一定需要关注这一章。更多内容请参阅 VS Code 章节。

先说坏消息：Git 本身并不开箱即用地支持这种可视化对比。

好消息是：市面上有很多第三方工具支持，而且你可以超级轻松地把它们接入 Git，让它们无缝配合工作。

有多轻松呢？

一旦配置好，你只需要在命令行里把 `diff` 换成 `difftool` 就行了。例如：

```text
$ git difftool HEAD~3^!
```

那这能给你带来什么效果呢？就我而言，我用的是 Vim，并且把 Vimdiff 配置成了我的差异对比工具，运行后它会弹出如图 28.1 所示的界面。

![作为差异对比工具的 Vimdiff](images/bggit/fig_28_1.png)

在黑白印刷页上可能不太容易看清，但画面里左边是旧版本，右边是新版本。左侧带一排减号的行表示旧版本中不存在这些行，而右侧高亮显示的行则表示新版本中新增或改动的内容。

不过，如果你开箱直接运行 `git difftool`，它是不会工作的。你得先配置一下。

## 配置

首先，Git 默认会在启动第三方差异对比工具前向你弹出确认提示。这很烦人，所以我们先在全局关掉它：

```text
$ git config --global difftool.prompt false
```

其次，我们需要告诉 Git 该使用哪个工具：

```text
$ git config --global diff.tool vimdiff
```

到这儿可能就已经够了。如果 `vimdiff`（或者你选用的其他差异对比工具）位于你的 `PATH`[^47] 中，那就万事大吉，直接开用吧。

如果它不在你的 `PATH` 里（比如你是把它本地安装在了家目录树下的某个地方），你既可以把它加入 `PATH`（上网搜一下怎么做），也可以直接指定该差异对比工具的完整路径。下面以 `vimdiff` 为例——对我来说这一步其实多余，因为 `/usr/bin` 本来就在我的 `PATH` 里：

```text
$ git config --global difftool.vimdiff.path /usr/bin/vimdiff
```

如果你用的是 `vimdiff` 以外的其他差异对比工具，把配置行里的 `vimdiff` 换成对应命令的名称即可。

再次强调，只有当工具没有安装在标准路径下时，你才需要手动设置路径。

## 可用的差异对比工具

市面上有不少差异对比工具可供选择。下面是一份不完全清单，先声明一下：我自己只用过 Vimdiff。

- Araxis Merge[^48]
- Beyond Compare[^49]
- DiffMerge[^50]
- Kdiff3[^51]
- Kompare[^52]
- Meld[^53]
- P4Merge[^54]
- Vimdiff（随 Vim[^55] 附带）
- WinMerge[^56]

这些工具里有些是免费的，有些是收费的，还有些提供免费试用。

别忘了，VS Code 无需配置 `difftool` 就自带这项功能。

# 合并工具

你是不是讨厌透了 Git 在合并冲突时往文件里塞的那一堆 `>>>>>`、`=====` 和 `<<<<<`？

如果是的话，使用**合并工具**（merge tool）或许正合你意。合并工具会提供图形化界面，把你的改动、冲突的改动以及期望的合并结果清晰地展示出来，一目了然，非常容易消化。

> **就我个人而言，我不喜欢合并工具。**听起来可能有点疯，但听我解释一下。遇到合并冲突时，你唯一要做的就是编辑那些带着 `=====` 分隔符的文件，把它们改成**正确**的样子，还记得吗？你只需要把文件改对，顺手把那些分隔符删掉就行了。
>
>
>   整个过程只有你和文件本身，没别的。没有中间商在里面折腾你的文件内容。改完之后，你眼前看到的直接就是最终答案。
>
>
>   但合并工具天生就是个中间商。我们必须相信自己操作得没错，才能把活干好。而对我来说，哪怕我大概已经用对了，心里还是觉得必须再手动检查一遍结果，才能放心它真的是**正确**的。
>
>
>   我确实能看到合并工具的好处：它通常会给你提供一个左右并排的对比视图，而不是直接编辑冲突文件时那种上下排列的视图。当一个文件里有一堆大块冲突时，合并工具用起来确实会顺手些。
>
>
>   但在现实生活里，我从来不用合并工具。不过在现实生活里，**很多人**都在用。

## 合并工具的操作

合并工具是逐个文件工作的。也就是说，使用合并工具时，你每次处理的都是某一个特定的冲突文件。

它们通常至少会展示三个面板：

- 你的冲突改动
- 对方的冲突改动
- 最终**正确**的结果文件

而且它们通常都具备以下几项核心操作：

- **跳转到下一个冲突**——所有面板都会同步移动到下一个冲突处。
- **跳转到上一个冲突**
- **选择你的版本（Choose yours）**——将**你**的冲突改动复制到最终结果中，即以你的改动为**正确**版本。
- **选择对方的版本（Choose theirs）**——将**对方**的冲突改动复制到最终结果中，即以对方的改动为**正确**版本。

在具体使用上，假设合并工具启动时自动将光标停在第一个冲突处，我们的操作流程如下：

1. 在“你的”和“对方的”之间二选一，保留**正确**的改动。
1. 跳转到下一个冲突。
1. 从第 1 步开始重复，直到所有冲突都解决完毕。

把所有冲突都过一遍并做出选择后，确认最终结果是**正确**的，然后保存并结束合并。

合并工具会自动帮你把结果添加到暂存区，接下来你只需提交即可完成整个合并。

## 一些合并工具示例

市面上有很多合并工具，我在这里按字母顺序列出一些链接。除非另有注明，否则均为跨平台工具。

- Araxis Merge[^57]——Windows、Mac
- Beyond Compare[^58]
- Code Compare[^59]——Windows
- KDiff3[^60]
- Meld[^61]
- P4Merge[^62]
- Vimdiff[^63]
- WinMerge[^64]——Windows

此外，像 VS Code 和 IntelliJ 这样的 IDE 通常自带独立的内置合并工具（无需在 Git 中做任何配置）。

## 将 Vimdiff 用作合并工具

我们来快速走一遍用 Vimdiff 当合并工具的流程，因为它涵盖了所有基本要点，而且配置起来还稍微有点门道。其他第三方工具（VS Code 等内置合并功能的 IDE 除外）的配置方式也大同小异。至于具体工具的正确配置，上网搜一下就能找到。

> **这不是一篇 Vim 教程。**所以我默认你已经知道怎么保存文件和退出。不过我还是提一句：在 Vim 里切换窗口的方法是先按 `CTRL-W`，再按方向键，比如按 `CTRL-W` 再按 `h` 就能切到左边的窗口。

首先，我们来做好配置：

```text
$ git config --global set merge.tool vimdiff
$ git config --global set mergetool.vimdiff.cmd \
                            'vimdiff "$LOCAL" "$REMOTE" "$MERGED"'
$ git config --global set difftool.vimdiff.cmd \
                            'vimdiff "$LOCAL" "$REMOTE"'
```

（为了适应本书页边距，长命令拆成了两行——实际输入时可以写在一行里。）

注意最后一行是为了显式给 `vimdiff` 和 `difftool` 指定双面板视图。如果不设置这一行，`mergetool.vimdiff.cmd` 的配置会让 `difftool` 也变成三面板显示——这大概不是你想要的。

配置妥当后，假设现在我们遇到了一个合并冲突：

```text
$ git merge branch
Auto-merging foo.txt
CONFLICT (content): Merge conflict in foo.txt
Automatic merge failed; fix conflicts and then commit the result.
```

现在，我们正处在一个平平无奇的经典合并冲突中。

```text
$ git status
On branch main
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
        both modified:   foo.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

既然我们已经配置好了合并工具，那就用起来吧：

```text
$ git mergetool
```

> **如果 Git 弹出提示，问你是不是真的想运行合并工具**（你刚亲自敲了 `git mergetool`，你当然是想运行啦），可以用下面这条配置命令关掉这个“贴心功能”：
>
>
>   ```text
>   $ git config --global set mergetool.prompt false
>   ```

这会打开一个带有三个面板的 Vim 窗口。左边是你的本地改动，中间是仓库里现有的文件版本，右边则是合并后的结果。

我们的目标是让右边的窗口看起来是**正确**的。当然，你也可以直接动手改右边的文件，不过那样的话还费劲开合并工具干嘛呢？

所以我们还是按前面讲的步骤来。

刚运行 `git mergetool` 时，光标会直接落在第一个冲突处，位于左侧窗口。左侧窗口里显示的是我们做的改动。

在中间窗口里，我们会看到仓库中对应的改动。

而在右侧窗口里，我们看到的是处理完毕后将被暂存的内容。此时右侧窗口里还满是 `=====` 和 `<<<<<` 之类的标记，但我们马上就会把它们换掉。

**把光标移动到右侧窗口。**接下来的好戏都在这里上演。

确保光标停在高亮区域上（通常会用多种颜色标出）。这片高亮区域正是我们要替换的部分。

现在来选择保留哪边的改动。

如果你想保留自己的改动（丢弃仓库里的改动），使用这条 Vim 命令：

```text
:diffget LOCAL
```

如果你想放弃自己的改动（保留仓库里的改动），使用这条命令：

```text
:diffget REMOTE
```

运行其中任意一条后，你会看到右侧窗口的内容立刻变成了你想要的样子。

接着你可以按 `]c` 跳到下一个冲突（或按 `[c` 跳回上一个冲突）。

不断重复这一步，直到右侧窗口完全**正确**为止。注意，你也随时可以直接在右侧窗口里自由编辑。

全部搞定后，保存右侧窗口并退出所有窗口。

**重点来了：**你退出合并工具的那一瞬间，Git 就会自动把你在最右侧窗口保存的内容暂存起来。如果你不小心退出太早，还没改完就给暂存了，可以对那个文件运行 `git checkout --merge`，把它撤出暂存区并恢复到“both modified（双方均已修改）”状态。

如果有多个冲突文件，Git 会再次启动合并工具，依次处理下一个文件。

全部处理完毕后，改动就绪，像往常一样做一次提交即可完成合并。

等等——那个之前不存在的 `.orig` 文件是怎么回事？继续往下看！

## 备份原始文件

默认情况下，使用合并工具时，Git 会在合并工具修改文件之前保留一份原始备份。你会看到它们带有 `.orig` 扩展名，就像这样：

```text
foo.txt.orig
bar.txt.orig
```

如果你愿意，可以把它们加进 `.gitignore` 里；或者也可以通过下面这个配置变量，从一开始就不让 Git 生成这些备份文件：

```text
$ git config --global set mergetool.keepBackup false
```

# 子模块

你其实没法把一个 Git 仓库直接塞进另一个 Git 仓库里。我的意思是，你倒确实能建一个，但当你试图把它添加到外层仓库时，Git 会有一大堆话要对你唠叨：

```text
warning: adding embedded git repository: inner
hint: You've added another git repository inside your current
hint: repository. Clones of the outer repository will not contain
hint: the contents of the embedded repository and will not know how
hint: to obtain it. If you meant to add a submodule, use:
hint:
hint:   git submodule add <url> inner
hint:
hint: If you added this path by mistake, you can remove it from the
hint: index with:
hint:
hint:   git rm --cached inner
hint:
hint: See "git help submodule" for more information.
hint: Disable this message with "git config advice.addEmbeddedRepo
hint: false"
```

所以这八成不是你想要的，但 Git 给了个提示：也许你真正需要的是**子模块**（submodule）！

子模块能让你把一个完全独立的仓库嵌入到当前仓库的工作树中。不仅如此，它还允许当前工作树让该子模块目录固定呈现子模块的某一个特定提交。

最典型的一个用例，就是你的项目依赖某个你同时拥有源码的库。你可以把这个库的仓库作为子模块纳入你的主项目仓库中，并有效地将它固定（pin）在某个特定版本（准确地说是固定在某一个特定的提交上）。

举个例子，也许你的代码适配的是 FooLib 3.4.90 版本。于是你把 FooLib 作为子模块加进来，并确保它固定在那个版本。这样一来，就算另一个团队一直在更新 FooLib，你手里永远都有 3.4.90 版本可以用来构建。

等到以后你准备好了，再把子模块更新到最新版本（比如 4.0.1），并把它固定在那里就行。

有一点很重要：子模块本身就是一个普普通通的 Git 仓库，没什么特别的。唯一值得一提的地方，只是我们决定把它克隆到另一个仓库里面，并在逻辑上将两者关联起来。

## 使用包含子模块的仓库

我们先来看看，当你克隆一个已经使用了子模块的仓库时会发生什么。在这种情况下，别人已经替你把主仓库和它的子模块组装好了，但你在克隆时需要多费那么一点点心思，才能把所有子模块也一并拿下来。

稍后我们再讲如何向项目中添加子模块。

为了方便演示，我正好准备了一个已经包含子模块的仓库供你克隆。（如果你想往回推送，记得克隆前先 Fork 一份。）

假设你事先就知道要克隆的仓库带有子模块（因为有人告诉过你）。那你在克隆时就可以加上一个标志，告诉 Git：“麻烦把所有子模块仓库也一起给我拉下来。”这个标志就是 `--recurse-submodules`：

```text
$ git clone --recurse-submodules \
        git@github.com:beejjorgensen/git-example-submodule-repo.git
```

（为适应页面宽度，上述命令拆成了两行。）

这条命令会克隆目标仓库，同时也会克隆该仓库中列出的所有子模块仓库。尽管动手试试吧——这是一个真实存在的仓库，可以直接克隆。

运行完毕并进入该仓库目录后，你会看到里面有一个 `git-example-repo` 目录。这就是作为子模块嵌入其中的一个完全独立的仓库。你可以 `cd` 进去看看里面的文件！

> **你在子模块目录树中运行的任何 Git 命令都仅作用于该子模块！**在子模块目录树里做提交时要格外小心——子模块里的 `HEAD` 经常处于分离状态。这一点我们稍后会详谈。

不过，要是你忘了加 `--recurse-submodules`，或者压根不知道里面有子模块怎么办？别担心！事后照样能把它们拉下来。上面那条命令等价于下面这两条（或者说三条）命令：

```text
$ git clone \
        git@github.com:beejjorgensen/git-example-submodule-repo.git
$ cd git-example-submodule-repo
$ git submodule update --recursive --init
```

这样同样可以把子模块克隆下来。（`--recursive` 是为了应对“子模块里面还有子模块”的套娃情况（！！），而 `--init` 则是会在本地仓库里做一些必要的登记记录工作。怎么样，这解释够糊弄人的吧？）

到目前为止，这些可能已经足够你开工干活了！如果你构建现有项目只需要主仓库及其子模块，而且你并不负责维护子模块、只是构建时需要它们存在，那么现在你就可以开始工作了。

但如果你还需要更进一步的操作，请继续往下读！

## 创建子模块

假设你已经有一个主项目仓库了，现在决定把另一个仓库作为子模块包含进来。

同样，一个常见场景是你的主仓库项目在构建时依赖另一个项目（比如某个库），而你不想用它的二进制版本（或者根本没有二进制版本），必须从源码构建。

如果你不用子模块，任何想构建你项目的人都得自己再去克隆那个库的仓库，手动折腾一堆事。要是他们只需要在 `clone` 命令里加上 `--recurse-submodules` 标志，就能一键全部配好、直接开编，那岂不是美滋滋？

那就让我们一步步来看看，如何把一个子模块添加到现有仓库中。

你可以随意拿我的示例仓库当子模块，也可以用你自己的或者其他任何人的仓库。把别人的仓库加成子模块，对方是完全不会察觉的。

首先，新建一个测试仓库，顺便做一次提交热热身：

```text
$ git init test_repo
  Initialized empty Git repository in /frotz/test_repo/.git/
$ cd test_repo
$ echo Hello, world > foo.txt
$ git add foo.txt
$ git commit -m added
```

接下来，添加一个子模块！

```text
$ git submodule add \
          git@github.com:beejjorgensen/git-example-repo.git
Cloning into '/home/beej/tmp/test_repo/git-example-repo'...
remote: Enumerating objects: 4, done.
remote: Counting objects: 100% (4/4), done.
remote: Compressing objects: 100% (3/3), done.
remote: Total 4 (delta 0), reused 4 (delta 0), pack-reused 0
remote: (from 0)
Receiving objects: 100% (4/4), done.
```

搞定！嗯，至少差不多搞定了。先看看状态：

```text
$ git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        new file:   .gitmodules
        new file:   git-example-repo
```

暂存区里这两个东西是什么呢？其中 `git-example-repo` 就是子模块。看着有点怪，明明是个目录，Git 却管它叫“new file（新文件）”，但这正是子模块享受的特殊待遇之一。

里面还有另一个叫 `.gitmodules` 的文件，它保存了你添加的所有子模块的相关信息。

这两个文件（把 `git-example-repo` 当成文件看待）都应该提交到你的主仓库中，这样其他克隆你仓库的人才能拿到子模块的信息。

```text
$ git commit -m "added submodule"
[main cedea64] added submodule
 2 files changed, 4 insertions(+)
 create mode 100644 .gitmodules
 create mode 160000 git-example-repo
```

大功告成！现在任何克隆这个仓库的人都会获得这份子模块信息。

你甚至可以用自己的测试仓库来验证一下。切回测试仓库的上一级目录，然后克隆它：

```text
$ git clone --recurse-submodules test_repo test_repo2
```

之后你可以 `cd` 进 `test_repo2`，就能看到子模块乖乖待在里面了。

> **我能把本地仓库做成子模块吗？**不行！Git 禁止这么做，因为这存在某种安全风险——老实说我没太细读过具体细节。据说原本可以通过某个配置项来绕过限制（我本来觉得用来折腾演示子模块的工作原理还挺方便的），但截至 2024 年底，那个配置项似乎已经不管用了。所以你必须使用网络上的远程仓库来作为子模块。

## 为子模块指定提交

这一节的标题到底是什么意思？

是这样的：外层主仓库引用的是子模块内的**某一个特定提交**。也就是说，子模块总是会检出到外层主仓库所指定的那个提交上。（子模块的 `HEAD` 可能附着在某个分支上，但也非常有可能没有。）

这样做的结果是：当我们创建一个包含子模块的仓库时，由我们来拍板决定主仓库到底使用该子模块的哪一个确切提交。更重要的是，当别人克隆我们的仓库时，他们看到的子模块也会精确地停在与我们完全相同的提交上。

这让我们能够做到诸如“把某个库的特定版本作为子模块”之类的事情——无论那个子模块仓库在别处有没有被改过，所有克隆我们仓库的人拿到的都是完全相同的版本。就算别人把 `main` 分支挪到天涯海角去了，哪怕我们把新的 `main` 提交拉取进了子模块，我们依然会使用自己固定的那个提交。

这相当于我们把子模块“钉”在了某一个特定提交上。我们之所以想这么做，很可能是为了防止别人在旁边开发子模块时引入了什么改动，把我们主仓库的构建给搞崩了。

那具体该怎么操作呢？非常简单：

1. 进入子模块目录。
1. 切换到你想使用的提交。你可以用分支名、提交哈希、标签或 `git switch` 支持的任何标识来指定该提交。如果需要分离 `HEAD`，记得加上 `--detach`。
1. 返回外层主仓库目录。
1. 用 `git add` 添加该子模块目录。
1. 提交。

如果你想用我在 GitHub 上的测试仓库来动手折腾，记得先 Fork 一份，这样才有写入权限。

我们照着上一节的步骤先建好 `test_repo` 仓库。

然后把它克隆到 `test_repo2`，这样手里就有两个仓库方便演示了。（别忘了 `--recurse-submodules` 标志！）

> **我们正在克隆一个非裸仓库，这有点奇怪。**克隆它本身没问题——Git 警察不会找上门的。只不过你没法往里面推送罢了。拿来做这个演示完全够用，但平时正常开发你不会这么干。

> **还要注意克隆出来的子模块仓库中处于分离的 `HEAD` 状态！**如果你进入 `test_repo2/git-example-repo` 并运行 `git log`，第一行会看到这个：
>
>
>   ```text
>   (HEAD, origin/main, origin/HEAD, main)
>   ```
>
>
>   看见 `HEAD` 是怎么和 `main` 分离的了吗？
>
>
>   说实话，如果我声称自己完全清楚子模块里的 `HEAD` 到底在哪些确切规则下会进入分离状态，那我肯定是在撒谎——但这确实非常常见。事实上，你通常应该直接默认它就是分离的，需要的时候再手动附着到分支上。稍后会详细介绍。

现在回到 `test_repo`，我们进入子模块目录，检出子模块仓库的一个早期版本。在这个例子里，我们直接检出 `main` 的前一个提交。

```text
$ cd test_repo/git-example-repo
$ git log
commit cd1bf77d2ef08115b18d7f15a9c172dace1b2222
                            (HEAD -> main, origin/main, origin/HEAD)
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Fri Dec 6 15:07:43 2024 -0800

    very important clarification

commit d8481e125e6ef49e2fa8041b16b9dd3b8136b550
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Fri Dec 6 15:07:13 2024 -0800

    improve functionality

commit 433252748b7f9bf85e556a6a0196cdf38198fc43
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Fri Jan 26 13:30:08 2024 -0800

    Added
```

让我们把它切到更早的那个提交：

```text
$ git switch --detach d8481e
HEAD is now at d8481e1 improve functionality
```

目前为止一切顺利。现在我们 `cd` 回到外层主仓库，看看情况如何：

```text
$ cd ..
$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working
   directory)
        modified:   git-example-repo (new commits)

no changes added to commit (use "git add" and/or "git commit -a")
```

瞧见没！子模块目录被列为已修改（`modified`）。虽然它写着“new commits（新提交）”，但那只是在告诉你：“子模块里的状态已经和我之前固定的那个提交不一样了。”

那我们就把它添加到暂存区并提交吧：

```text
$ git add git-example-repo
$ git commit -m "update submodule commit"
[main dd69bb8] update submodule commit
 1 file changed, 1 insertion(+), 1 deletion(-)
```

现在我们在克隆出来的 `test_repo2` 里把这些改动拉取过来——注意拉取命令上的 `--recurse-submodules` 选项！

```text
$ cd ../test_repo2
$ git pull --recurse-submodules
Fetching submodule git-example-repo
Already up to date.
Submodule path 'git-example-repo': checked out 'd8481e125e6ef49e2fa8041b16b9dd3b8136b550'
```

现在我们在 `test_repo2` 中进入 `git-example-repo` 子模块，看看日志：

```text
$ git log
commit d8481e125e6ef49e2fa8041b16b9dd3b8136b550 (HEAD)
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Fri Dec 6 15:07:13 2024 -0800

    improve functionality

commit 433252748b7f9bf85e556a6a0196cdf38198fc43
Author: Brian "Beej Jorgensen" Hall <beej@beej.us>
Date:   Fri Jan 26 13:30:08 2024 -0800

    Added
```

可以看到 `HEAD` 正停在提交 `d8481e` 上，跟我们在 `test_repo` 里设置的一模一样。（另外我们也看不到 `main` 了，因为它是当前 `HEAD` 的子提交，所以不会出现在日志里。当然，如果你愿意，随时还是可以切回去的。）

我们刚才做到了什么？我们在一个仓库里修改了子模块所固定的提交，然后把这项改动顺利拉取到了另一个仓库里！

## 获取子模块的最新状态

假设别人在你们的仓库里更新了子模块固定的提交，而你想同步跟上最新进度。

只需要两步：

1. 在外层主仓库中运行 `git pull`。这会帮你拉取外层主仓库的最新版本，其中包含了子模块新的固定提交哈希。
1. （仍然）在外层主仓库中运行：

  ```text
  git submodule update --init --recursive
  ```

  这会拉取子模块的数据，并帮你把子模块指向正确的提交。

## 更新子模块本身

这话是什么意思呢？假设子模块里放着某个库，而你需要在这个库里修一个 bug，并且让所有把这个仓库当子模块（或者单独）使用的人都能拿到修复后的改动。

该怎么操作呢？

你既可以在一个独立的仓库里修改，也可以直接在子模块目录里**就地**（in situ）修改。

### 在别处修改子模块仓库

对我这颗渺小的人类大脑来说，最省心的办法是把子模块独立于其他任何仓库单独克隆一份——也就是说，就当它根本不是什么子模块一样去克隆。

然后你就可以随心所欲地推送、拉取、修改等等。

全部修好并推送后，再回到主项目的子模块目录里，运行一次 `git fetch` 把新提交拉取下来。

这时，运行下面这条命令会很方便：

```text
$ git log HEAD^..origin/main
```

它会列出从 `HEAD` 到 `origin/main` 之间的所有提交（包含两端），方便你看清都做了哪些改动。（前提是它们在同一条历史线上；如果分叉了，那你就得稍微动点脑筋了。）

然后挑出你想把 `HEAD` 固定上去的提交，切过去，再回到外层主仓库执行一次 `add` / `commit`，就像前面“为子模块指定提交”一节讲的那样。

### 在子模块目录中直接修改子模块仓库

等等！既然子模块本身就是一个完完整整的 Git 仓库，难道不能直接在子模块目录里编辑吗？

当然可以！完全没问题。

唯一有点别扭的地方是，子模块里的 `HEAD` 很可能处于分离状态，所以如果你打算走这条路线，务必先检出一个可以推送的分支。

例如：

```text
$ git switch main
```

接着做出你的修改，并（在子模块目录中）推送出去。

此时，外层主仓库依然固定在旧的提交上。所以别忘了回到外层主仓库执行一次 `add` / `commit`，就像前面“为子模块指定提交”一节讲的那样。

## 查看子模块状态

说到查看子模块当前固定在哪个提交上，有几条命令相当好用。

第一条是 `git submodule status`。它会告诉你子模块的 `HEAD` 当前位于何处。

例如，在外层主仓库中运行：

```text
$ git submodule status
 898650e74c18cf4b30bdd07297d638de4a6fc7dd mysubmod (heads/main)
```

这告诉我，`mysubmod` 目录里的 `HEAD` 当前在提交 `89865` 上。

但如果前面带了一个 `+` 号呢？

```text
$ git submodule status
+1c10d608190194b7f9fbb9a442abd5c63c74cdfa mysubmod (heads/main)
```

这个 `+` 号意味着：虽然子模块里的 `HEAD` 当前在提交 `1c10d`，但外层主仓库把该子模块固定在了另一个不同的提交上！当你拉取了子模块的新提交（从而移动了它的 `HEAD`），却还没更新外层主仓库来匹配它时，就可能会看到这个符号。

如果你看到了 `+` 号，`git status` 也会给你更多提示：

```text
$ git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working
   directory)
        modified:   mysubmod (new commits)

no changes added to commit (use "git add" and/or "git commit -a")
```

果不其然——我们改动了子模块里的 `HEAD`，所以它的目录显示为 `modified`。

想消掉这个加号，你既可以按前面“为子模块指定提交”的方法把外层仓库固定到新提交上，也可以把子模块的 `HEAD` 移回外层主仓库所期望的那个提交。

> **提交哈希前面也可能出现一个 `-`。**这表示该子模块尚未初始化或尚未下载。试试运行 `git submodule update --recursive --init`。

那怎么查出外层主仓库究竟期望子模块的 `HEAD` 停在哪个提交呢？用这条顺手的命令就行：

```text
$ git ls-tree HEAD mysubmod
160000 commit 898650e74c18cf4b30bdd07297d638de4a6fc7dd   mysubmod
```

## 幕后原理一瞥

其实也算不上什么“幕后”，我只是想介绍一下初始化子模块的传统步骤——之前我们是用几个命令行选项把这些步骤打包简化了。

比如，一开始克隆带子模块的仓库时，我们用的是：

```text
$ git clone --recurse-submodules \
        git@github.com:beejjorgensen/git-example-submodule-repo.git
```

那个 `--recurse-submodules` 替我们干了一大堆活，把子模块克隆下来并全部配好，拿来就能用。

我们也提到过，如果忘了加那个选项，照样有办法补救：

```text
$ git clone \
        git@github.com:beejjorgensen/git-example-submodule-repo.git
$ cd git-example-submodule-repo
$ git submodule update --recursive --init
```

可见 `--recurse-submodules` 其实就是替我们干了这些活。

但这兔子洞还能再往下挖一层！那个 `--init` 也替我们包办了不少事。让我们把它彻底拆解成纯手动流程。别慌——也就多出两步而已：

```text
$ git clone \
        git@github.com:beejjorgensen/git-example-submodule-repo.git
$ cd git-example-submodule-repo
$ git submodule init
$ git submodule update --recursive
```

所以，`git clone` 的 `--recurse-submodules` 选项在背后其实是帮我们依次跑了好几条命令。

简单拆解一下：

当你第一次克隆外层主仓库时，里面有一个 `.gitmodules` 文件，记录着子模块的目录名和远程仓库 URL。但光有这些还不够，你必须运行 `git submodule init`，让 Git 解析这个文件并完成内部登记配置。

在这之后，你才能运行 `git submodule update`，把子模块的数据拉取下来供你使用。

## 删除子模块

这个操作稍微有点笨拙，不过只要按步骤来也不算太糟。

所有操作都在外层主仓库中进行。假设在本例中我们要删除名为 `mysubmod` 的子模块——实际操作时请把下面命令里的名字替换成你自己的子模块名。

1. 取消初始化子模块。如果子模块的 `HEAD` 当前不在外层主仓库期望的提交上，可以加上 `-f` 强制执行。

  ```text
  $ git submodule deinit mysubmod
  ```

  这相当于撤销了 `git submodule init` 的一部分工作。

1. 删除外层主仓库 Git 内部保存的该子模块登记信息。

  ```text
  $ rm -rf .git/modules/mysubmod
  ```

  这相当于撤销了 `git submodule init` 剩下的工作。

1. 清理 `.gitmodules` 文件，移除该子模块对应的配置节。你既可以用编辑器手动删掉，也可以让 Git 帮你干：

  ```text
  $ git config -f .gitmodules --remove-section submodule.mysubmod
  ```

  这相当于撤销了 `git submodule add`。

1. 将修改后的 `.gitmodules` 文件添加到暂存区。

  ```text
  $ git add .gitmodules
  ```

1. 从 Git 中删除子模块目录树。这一步同时会把删除操作添加到暂存区。

  ```text
  git rm --cached mysubmod
  ```

  这有点像是在撤销 `git submodule update`。

1. 运行一次 `git status`，确认一切妥当。

  ```text
  $ git status
  On branch main
  Changes to be committed:
    (use "git restore --staged <file>..." to unstage)
          modified:   .gitmodules
          deleted:    mysubmod
  ```

  看起来很不错。

1. 提交并推送（如果需要的话）。

  ```text
  $ git commit -m "remove mysubmod submodule"
  $ git push
  ```

至此，这个子模块就彻底成为历史了。

# 标签

标签（tag）是一种用来给特定提交做标记的方式。你可以大致把它们想象成“不会移动的分支”。

一个非常常见的用法，就是给某个特定提交打上类似 `1.2.3` 这样的版本号标签。

我没找到关于标签名允许使用哪些字符的明文规定，但使用 ASCII 大小写字母、数字以及 `.`、`-`、`_` 等标点符号看起来都是安全的。

标签有两种类型：

- ****轻量标签（Lightweight）****：只是一个单纯的标签，例如 `v3.14`。
- ****附注标签（Annotated）****：同样是类似 `v3.14` 的标签，但像提交一样，还包含一条附注信息和作者信息。

除了不会移动之外，你基本可以像使用分支一样使用标签（比如做差异对比、切换过去等等）。

你也可以在日志里看到它们和其他分支信息一同显示出来：

```text
commit 4fa1199d17a97990a7721eb8a73a4ee50 (HEAD -> main, tag: v3.14)
Author: User <user@example.com>
Date:   Sat Jan 25 19:04:43 2025 -0800

    Update the stuff

commit c265e0371b3fc11588e4183b35e0b96e3 (tag: v3.10)
Author: User <user@example.com>
Date:   Sat Jan 25 18:59:58 2025 -0800

    Add the stuff
```

或者只需运行 `git tag`，就能列出所有标签。

## 轻量标签

添加轻量标签非常简单。先切换到你想打标签的提交，然后运行下面这条命令（假设你想把标签命名为 `tagname`）：

```text
$ git tag tagname       # 用 tagname 给 HEAD 提交打标签
```

你也可以直接给任意提交或任何指向提交的引用（比如分支，甚至另一个标签）打标签：

```text
$ git tag CPE1704TKS 4fa12   # 给提交 4fa12 打标签
$ git tag plover feature99   # 给分支 feature99 打标签
```

## 附注标签

添加附注标签也同样简单，加上表示“annotate（附注）”的 `-a` 选项即可。

由于附注标签更像一次提交，Git 会弹出编辑器提示你输入附注信息。当然，你也可以用 `-m` 直接在命令行指定。

```text
$ git tag -a v3490      # 用 v3490 给 HEAD 提交打标签
```

或者直接在命令行指定附注信息：

```text
$ git tag -a v3490 -m "tag message"
```

## 推送标签

默认情况下，即使你执行了常规的 `git push`，标签也只存在于你的本地仓库中。你必须显式地告诉 Git 你要推送标签。

如果你想推送所有新标签，可以运行：

```text
$ git push --tags
$ git push origin --tags  # 或者显式指定远程仓库
```

如果只想推送某一个标签，则必须指定远程仓库：

```text
$ git push origin tag3.14
```

标签推送上去后，其他协作者在拉取时会自动获取这些标签。

## 删除标签

你可以像这样删除本地仓库上的标签：

```text
$ git tag -d tagname
```

这倒挺简单的。但如果你之前已经把它推送到服务器上了，那下次拉取时这个标签又会跑回来。

所以你还得把远程仓库上的那个标签也删掉，而且同样必须显式指定远程仓库名：

```text
$ git push origin -d tagname
```

这样会删掉服务器上的标签，但**不会把别人本地克隆里的标签删掉**。事实上，并没有什么简单办法能做到这一点。

基本原则是：标签一旦创建，就不应该被删除。当然，如果你还没推送，那就随便你——想增想删想改都可以。可一旦推送出去（而且有人拉取过了），如果你需要更改标签，直接新建一个标签吧。

这并不是死规矩，更多只是一条推荐的准则。

# 工作树

假设你在一个窗口里开开心心地看着 `main` 分支的代码，突然灵机一动：“要是能顺手瞅一眼 `foobranch` 分支上的几个文件就好了。”

可你正在 `main` 上忙活到一半呢。于是你只好费劲巴拉地保存、储藏（stash）、切到 `foobranch`、看一眼需要的东西，再切回来、弹出储藏，然后继续编辑你的文件。

结果刚好过了 2.3 秒，你又发现自己得再看一眼 `foobranch`。崩溃。

你没法在同一个工作树里同时检出两个分支。那如果你想同时查看两个分支，该怎么办呢？

当然，你可以再克隆一份仓库，但如果仓库数据量很大，这么干的开销就太高了。你也可以做一次浅克隆……但那样总觉得像是在凑合着打补丁。

事实证明，**工作树**（worktree）给了我们一个更好的办法。借助 `git worktree`，你可以在不同的分支上创建另一个独立的工作树。之后想要同时查看两边，只需要 `cd` 一下，或者同时开两个终端窗口就行了。

## 工作树的规则与注意事项

动手之前，先快速记下几条基本规矩：

1. 同一个仓库下的任意两个工作树，不能同时指向同一个分支。也就是说，所有工作树必须对应不同的分支。如果你试图在两个工作树里同时切到 `main`，Git 会拦住你。
1. 你可以把新工作树放在任何地方。但我强烈建议你把它放在现有工作树的**外面**，作为同级目录。
1. 你可以在任何一个工作树里运行所有常规 Git 命令，包括提交、推送和拉取。
1. 工作树**不是**克隆。它只是同一个仓库的另一个视图。在一个工作树里做的提交，在另一个工作树里立刻就能看到（只是不会自动切换过去），因为这两个工作树指向的是同一个本地仓库！（不像克隆，两个克隆各自独立，只是关联到同一个**远程**仓库。）
1. 所有工作树中，只有一个是**真正的**本体（称为“主工作树”，跟 `main` 分支没关系）。其他工作树并没有一个正经的 `.git` 目录。千万别删掉主工作树，除非你想把所有 Git 元数据全搞丢！移除工作树时请务必始终使用 `git worktree remove`，因为万一你犯糊涂想删掉主工作树，它会直接拒绝。

把这些枯燥的条条框框交代完了，咱们赶紧动手练起来！

## 创建新的工作树

假设你现在正处于一个叫 `wumpus` 的仓库根目录中，当前在 `main` 分支上，而你想在一个新的工作树里查看另一个叫 `arrow` 的分支。

我们要用 `git worktree add`，并给它传两个参数：

1. 新工作树要存放的目录名。因为我打算在那里检出 `wumpus` 仓库的 `arrow` 分支，所以我干脆就叫它 `../wumpus-arrow`。不过叫什么名字都随你。

  另外注意前面的 `../`，这是为了回到上一级目录，好让 `wumpus-arrow` 成为 `wumpus` 的同级目录。

1. 我们还需要告诉它在这个工作树里要切换到哪个分支。再次强调，这个分支不能已经在其他任何工作树里被检出。

来试一下！

```text
$ git worktree add ../wumpus-arrow arrow
Preparing worktree (checking out 'arrow')
HEAD is now at 7da9b7f fix arrow flight
```

搞定！现在我们可以 `cd` 到那个目录里四处看看了：

```text
$ cd ../wumpus-arrow
$ git status
On branch arrow
nothing to commit, working tree clean
```

或者你可以开两个窗口：一个待在 `wumpus/` 目录里看 `main` 分支，另一个待在 `wumpus-arrow/` 目录里看 `arrow` 分支。

## 移除工作树

首先，确保那个即将被“处决”的工作树里没有任何未提交的修改。然后确认它的路径，最后删掉它。

假设我们现在处于上一个例子里的 `wumpus/` 目录中。在那里，我可以这样删除 `wumpus-arrow/` 工作树：

```text
$ git worktree remove ../wumpus-arrow
```

这样就完事了。

再次提醒，这并不会删除你在这个工作树里做过的任何提交；工作树只是指向主工作树所在同一仓库的一个视图，你在任何一个工作树里做提交的那一瞬间，提交就已经存入仓库了。

传给 `worktree remove` 的路径不需要跟当初传给 `worktree add` 的一字不差，只要指向的是同一个目录就行。

例如，假如我原本在 `wumpus/` 目录里，下面这样也能达到和第一个例子完全相同的效果：

```text
$ cd ..
$ git worktree remove wumpus-arrow
```

你甚至可以直接把自己当前正身处其中的工作树给端掉：

```text
$ git worktree remove .
```

最后，如果你试图移除主工作树，Git 警察就会出面拦住你：

```text
$ git worktree remove wumpus
fatal: 'wumpus' is a main working tree
```

## 列出工作树

你可以用 `worktree list` 命令查看所有工作树，并分辨哪一个是主工作树：

```text
$ git worktree list
/home/user/wumpus        30d669a [main]
/home/user/wumpus-arrow  7da9b7f [arrow]
```

这会列出所有工作树：左边是目录路径，中间是提交哈希，右边是分支名。

排在第一位的就是主工作树——也就是你不能删掉的那个。

## 工作树与分离的 `HEAD`

你没法在同一个仓库的两个工作树里检出同一个分支，因为那会导致两个工作树争抢同一个分支引用的位置。

不过，每个工作树都有各自独立的 `HEAD`！这并不冲突。所以你完全可以让一个工作树停在 `main` 分支上，而让另一个工作树以分离的 `HEAD` 状态停在和 `main` 相同的提交上。当然，在分离的 `HEAD` 上做的任何提交都不会移动 `main`，所以完全不会起冲突。

```text
$ cd ../wumpus-arrow

$ git switch --detach main
HEAD is now at 30d669a add drafts

$ git worktree list
/home/user/wumpus        30d669a [main]
/home/user/wumpus-arrow  30d669a (detached HEAD)
```

在这个例子里，我们看到两个工作树都指向了同一个提交 `30d669a`，但完全没问题，因为它们并没有检出在同一个分支上。

你也可以在创建新工作树时直接让它处于分离的 `HEAD` 状态，如下例所示，我们将新工作树的 `HEAD` 分离在 `main` 所在的提交上：

```text
$ git worktree add --detach ../wumpus-worktree main
```

最后，如果你在创建新工作树时指定的是提交哈希而非分支名，它会自动以分离的 `HEAD` 状态创建。

# 附录：搭建实验场

在编程圈里，**实验场**（playground）通常指的是一个供你折腾代码和技术、而完全不用担心把生产系统搞崩的地方。

网上确实有不少这类在线环境，但说到 Git，我觉得自己在本地建一个仓库一样轻松。

下面介绍如何在当前目录下新建一个名为 `playground` 的本地仓库。（此时你**不应该**正处于某个 Git 仓库目录内；请在其他已有仓库之外创建实验场。）

```text
$ git init playground
Initialized empty Git repository in /user/playground/.git/
```

`playground` 并不是什么特殊名称。你可以叫它 `foo` 或任何你喜欢的名字，这里只是拿它举例。

上面那条命令新建了一个名为 `playground` 的子目录，并在里面创建了一个 Git 仓库。

咱们先从“收尾”讲起：怎么删除这个仓库？直接把目录删掉就行了。

```text
$ rm -rf playground   # 删除 playground 仓库
```

然后再把它重新建出来：

```text
$ git init playground
```

一切尽在掌握！

> **这个仓库只存在于你的这台电脑上；**它没有远程仓库，也无法推送。如果你以后想加上远程，当然可以，但实验场通常只是用来随便试试各种操作的临时场地。

让我们走进实验场瞧瞧。

```text
$ cd playground
$ ls -la
total 4
drwxr-xr-x  3 user group   18 Jul 13 14:43 .
drwxr-xr-x 22 user group 4096 Jul 13 14:43 ..
drwxr-xr-x  7 user group  119 Jul 13 14:43 .git
```

里面有一个叫 `.git` 的目录，存放着所有元数据。

> **如果我们想把这个目录从 Git 仓库变回普通目录，**可以运行：
>
>
> ```text
> $ rm -rf .git        # 删除 .git 目录
> ```
>
>
> 再次感叹，一切尽在掌握！不过我们还是克制一下，先别这么干。

我们能拿它做什么？

不如问，有什么是我们**不能**做的？先建个文件，看看当前状态：

```text
$ echo "Hello, world" > hello.txt   # 创建一个文件

$ ls -l

total 4
-rw-r--r-- 1 user group 13 Jul 13 14:47 hello.txt

$ git status

On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        hello.txt

nothing added to commit but untracked files present (use "git
add" to track)
```

现在我们有了一个未跟踪的文件。

我们可以对它执行 `git add`、`git commit`，可以创建分支、合并分支、故意制造冲突再解决冲突，还可以玩 `git rebase`、`git reset` 等各种花样。

因为没有远程仓库，唯一做不了的就是推送和拉取。

不过话说回来，就连这事儿我们也能在本地搞定！来看看怎么做。

## 克隆裸仓库

**裸仓库**（bare repo）是没有工作树的仓库。你没法进到里面直接看到项目文件，因为从常规意义上讲，那些文件并不以普通形式存在。里面只有元数据和提交快照。

你可以对裸仓库进行克隆、推送和拉取。

让我们来创建一个裸仓库（同样，名字随便取），注意加上 `--bare` 命令行选项：

```text
$ git init --bare origin_repo
Initialized empty Git repository in /user/origin_repo/
```

如果你进去看一眼（说清楚啊，你其实没必要看），里面全都是元数据和子目录。

在使用它之前，我们最好先克隆它。为了方便，就在创建它的同一个目录里克隆：

```text
$ git clone origin_repo playground
Cloning into 'playground'...
warning: You appear to have cloned an empty repository.
done.
```

它当然是空的——我们还没做过任何提交呢。

现在这个目录里有两个仓库了：

- `origin_repo`：我们克隆的那个裸仓库，以及
- `playground`：我们从中克隆出来的仓库。

我们进去看看情况：

```text
$ cd playground
$ git remote -v
origin  /user/origin_repo (fetch)
origin  /user/origin_repo (push)
```

我们有远程仓库了！那当然，我们是克隆出来的，Git 会自动帮我们设置好 `origin` 远程。

记住，`origin` 不过是指向某个远程仓库的别名罢了。我们平时见惯了以 `https` 或 `ssh` 开头的远程地址，而这里就是一个直接指向你硬盘上另一个子目录的远程仓库示例。

来建个文件、提交一下，看看能不能推送！

```text
$ echo "Hello, world" > hello.txt
$ git add hello.txt

$ git commit -m added
[main (root-commit) 4a82a14] added
 1 file changed, 1 insertion(+)
 create mode 100644 hello.txt

$ git push
Enumerating objects: 3, done.
Counting objects: 100% (3/3), done.
Writing objects: 100% (3/3), 907 bytes | 907.00 KiB/s, done.
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
To /user/origin_repo
 * [new branch]      main -> main

$ git branch -va
* main                4a82a14 added
  remotes/origin/main 4a82a14 added
```

就这样，我们成功把文件推送到了 `origin`。

最后，咱们再克隆一份。先 `cd` 回到 `origin_repo` 所在的目录，再克隆一次，这次克隆到 `playground2`：

```text
$ git clone origin_repo playground2
Cloning into 'playground2'...
done.
```

我们 `cd` 进去看看里面有什么。既然它是同一个仓库的克隆，那应该能看到刚才从 `playground` 推送过去的 `hello.txt`。

```text
$ cd playground2

$ ls
hello.txt

$ cat hello.txt
Hello, world
```

**瞧！**果然在那儿！

既然 `playground` 和 `playground2` 都是同一个仓库的克隆，你就可以在一边推送、在另一边拉取来获取变更。

你甚至可以故意在两边做出冲突的修改，然后试试 `git pull` 或 `git pull --rebase`，亲眼看看会出什么状况，再练练怎么解决。

要是哪天彻底玩脱了，直接把目录删了重来就行。这就是实验场的意义！

## 自动化构建实验场

为了学习 Git 而一遍遍删掉仓库再重建，确实挺烦人的。我建议把你的命令写进一个 **Shell 脚本**里——它其实就是个包含一串待执行命令的纯文本文件。

假设你新建了一个名为 `buildrepo.sh` 的文本文件，把下面这些内容放进去：

```text
rm -rf playground                  # 删除旧的实验场
git init playground                # 创建一个新的
cd playground
echo "Hello, world!" > hello.txt   # 创建 hello.txt
echo "foobar" > foobar.txt         # 创建 foobar.txt
git add hello.txt foobar.txt
git commit -m added
echo "foobar again" >> foobar.txt  # 追加文本
git add foobar.txt
git commit -m updated
```

这不过是一堆普通的 Shell 命令。但妙就妙在：只要把 `buildrepo.sh` 作为参数传给 `sh`（Shell），它就会按顺序把这些命令全跑一遍！

```text
$ sh buildrepo.sh
Initialized empty Git repository in /user/playground/.git/
[main (root-commit) 2239237] added
 2 files changed, 2 insertions(+)
 create mode 100644 foobar.txt
 create mode 100644 hello.txt
[main 0533186] updated
 1 file changed, 1 insertion(+)
```

> **要调试 Shell 脚本，**可以这样运行：`sh -x buildrepo.sh`，它会把正在执行的每一条命令都打印出来。

跑完之后，我们可以 `cd` 进去看看发生了什么：

```text
$ cd playground
$ git log
commit 05331869d77973dfbac38a31c40a44f99225e85d
Author: User Name <user@example.com>
Date:   Sat Jul 13 15:19:42 2024 -0700

    updated

commit 2239237cc44d11e9479dcc610e5d02ad283766ce
Author: User Name <user@example.com>
Date:   Sat Jul 13 15:19:41 2024 -0700

    added

$ cat foobar.txt
foobar
foobar again
```

把初始化命令放进 Shell 脚本里，就跟游戏里的“存档”差不多了。任何时候想回到同一个实验场初始状态，重新跑一遍脚本即可。

# 附录：退出编辑器

如果你运行 `git commit` 时忘了用 `-m` 指定提交说明，或者 `git pull` 触发了非快进合并，又或者 `git merge` 触发了非快进合并且没带 `-m`，抑或是出于其他各种我敢打赌一定存在的原因，你都可能会被突然弹进一个文本编辑器里。

而你很可能根本不熟这个编辑器。

下面是脱身指南：

- **Nano**：如果编辑器左上角显示着“Nano”或“Pico”，那就编辑一下提交说明（如果你想改的话），然后按 `CTRL-X`，接着按 `Y` 保存，最后按 `ENTER` 接受默认文件名。
- **Vim**：如果屏幕左侧有一溜 `~` 字符，底部还有个长得奇奇怪怪的文件名，旁边可能还带着 `All` 字样，那你就是在 Vim 或某个 `vi`（读作“vee eye”）变体里了。先按 `i`，输入你的提交说明（如果想写的话），然后按键盘左上角的 `ESC` 键，接着连续输入两个大写的 `Z`，即 `ZZ`。这样就会保存并退出。

我非常喜欢 Vim，但爱上它确实花了我不少时间。如果你想多了解一点，可以看看后面的《够用就行的 Vim 指南》附录，里面有一份最简短的教程。呃，严格来说上面那一段才是最简短的，那后面那个就叫“第二简短的教程”吧。

# 附录：错误与吓人的提示信息

## 分离头指针

你是不是看到了这条听起来像上了断头台一样吓人的提示？

```text
You are in 'detached HEAD' state. You can look around, make
experimental changes and commit them, and you can discard any
commits you make in this state without impacting any branches by
switching back to a branch.

If you want to create a new branch to retain commits you create,
you may do so (now or later) by using -c with the switch command.
Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead
to false

HEAD is now at 0da5af9 line 1
```

这说明你直接检出了某个提交，而不是检出一个分支。也就是说，你的 `HEAD` 不再附着在任何分支上，而是处于“分离（detached）”状态。

要退出这个状态，你可以：

1. 撤销刚才导致分离的切换操作：

```text
git switch -
```

1. 直接切换到另一个分支：

```text
git switch main
```

1. 在当前位置新建一个分支并切换过去：

```text
git switch -c newbranch
```

现在你的 `HEAD` 就不再是分离状态了。

## 上游分支名称与当前分支不匹配

要是你本想运行：

```text
git switch -c newbranch
```

结果手滑敲成了：

```text
git branch -c newbranch
```

会怎样？这么干的话，你可能会撞上这条报错：

```text
fatal: The upstream branch of your current branch does not match
the name of your current branch.  To push to the upstream branch
on the remote, use

    git push origin HEAD:main

To push to the branch of the same name on the remote, use

    git push origin HEAD

To choose either option permanently, see push.default in 'git help
config'.

To avoid automatically configuring an upstream branch when its name
won't match the local branch, see option 'simple' of
branch.autoSetupMerge in 'git help config'.
```

我们查看一下分支名称，看看究竟发生了什么：

```text
$ git branch -vv
  main      fc645f2 [origin/main] line 2
* newbranch 7c21054 [origin/main: behind 1] line 1
```

这会列出我们的本地分支名，以及方括号中对应的远程跟踪分支。看出什么猫腻了吗？

`main` 对应的是 `origin/main`。

可 `newbranch` 居然**也**对应着 `origin/main`！怎么会这样？！

原因在于，当你执行 `git branch -c newbranch` 时，它会把当前分支（本例中是 `main`）**复制**成新分支，**连同它的远程跟踪分支一起复制**。这可不太妙，因为如果你真要跟踪远程的话，你希望 `newbranch` 对应的应该是 `origin/newbranch`。

你有几种解决办法：

1. 你想把 `newbranch` 推送到 `origin`，并让它跟踪 `origin/newbranch`。

  只要运行下面这条命令，就能在推送的同时修改远程跟踪分支的名称：

```text
$ git push -u origin newbranch
```

1. 你只想让它做个本地分支，不需要推送到远程。

  这种情况下，直接取消它的上游设置即可：

```text
$ git branch --unset-upstream newbranch
```

## 当前分支没有上游分支

推送时遇到了这条提示？

```text
fatal: The current branch topic1 has no upstream branch.
To push the current branch and set the remote as upstream, use

    git push --set-upstream origin topic1

To have this happen automatically for branches without a tracking
upstream, see 'push.autoSetupRemote' in 'git help config'
```

这只是说明 `topic1` 还没有对应的上游跟踪分支——它目前只是个本地分支。

如果你确实想推送这个分支，照着提示里的命令敲就行。

如果你是不小心在错误的分支上执行了推送，先切回正确的分支再说。

# 附录：够用就行的 Vim 指南

Vim[^65] 是一款安装极为普遍、但学习曲线很陡峭的编辑器。

本附录的目的，就是教你刚好够“惹祸”的那点 Vim 知识！

## 启动 Vim

你之所以突然掉进 Vim，很可能是因为提交时忘了用 `-m` 参数写提交说明。只要看到屏幕左边有一排 `~` 字符、底部还有某种状态栏，你就知道自己进 Vim 了。

当然，也可能是你自己手动启动它来编辑 `foo.c` 的：

```text
$ vim foo.c
```

## 模式化编辑

Vim 主要有两种模式：

- **插入模式**（Insert Mode）：在这个模式下，你按什么键，文档里就会出现对应的字符，跟普通编辑器完全一样。
- **普通模式**（Normal Mode）：这是 Vim 特有的模式，你在几乎所有其他编辑器里都不会碰到。在这个模式下，按键都有特殊含义。例如，`h` 键会把光标向左移动一个字符。

**编辑器启动时默认处于普通模式！**这就是为什么你刚掉进去的时候，按什么键都不按套路出牌。

Vim 的强大之处在于记住**大量**普通模式命令，这能让你以极快的速度移动光标和编辑文本。vimhelp 网站上有一份所有普通模式命令的参考手册[^66]，你可以大概感受一下它有多丰富。

刚开始的时候，你几乎不认识几个普通模式命令，模式化编辑看起来简直是在添乱。但等你越用越顺手，就会发现它其实是个极其强大的设计。

## 在模式间切换

两种主要模式之间的切换方法如下：

- 从**普通模式**进入**插入模式**，按 `i`。
- 从**插入模式**回到**普通模式**，按 `ESC`（键盘左上角的退出键）。

搞定！你已经学会了第一个普通模式命令：按 `i` 插入文本！

> **动手试试：**启动 Vim，按 `i`，输入 `hello world!`，然后按 `ESC` 回到普通模式。

## 移动光标

你大概率可以直接用方向键。事实上，你机器上的 Vim 版本甚至可能允许你在不离开插入模式的情况下直接用方向键。

不过，**真正的** Vim 用户在普通模式下是用下面这些键移动光标的：

- 上：`k`
- 下：`j`
- 左：`h`
- 右：`l`

用久了就会形成肌肉记忆。

在插入模式下，退格/删除键通常也会按你预期的方式工作。

## 更多模式

我刚才说 Vim 有两种主要模式，其实还不止。这里再附赠两种模式：

- 从**普通模式**进入**命令行模式**，按 `:`。下文会详细介绍。
- 从**普通模式**进入**搜索模式**，按 `/`，然后输入要搜索的字符串。

## 命令行模式

前面提到过，在普通模式下按 `:` 可以进入**命令行模式**。

这会把光标移到屏幕最底部，让你在那里输入命令。

因此，在本章接下来的内容里，当我写 `:q!` 这样的指令时，意思就是让你在普通模式下依次敲这三个字符。

如果你进了命令行模式，又想直接退回普通模式，什么都别输，直接按回车就行。

## 退出 Vim

退出 Vim 有好几种方法，全都必须从普通模式开始。（所以输完文字后先按 `ESC`，再尝试退出。）

- `ZZ` —— 退出，仅在有修改时才保存
- `:wq` —— 退出，无条件保存（“write, quit”）
- `:q` —— 退出，不保存
- `:q!` —— 强制退出，就算有修改也不保存！

还有一条对 Git 特别有用的命令：

- `:cq` —— 以非零（即错误）状态码退出

如果你在 Vim 里写提交说明时用了 `:cq`，Git 就会以为出了什么岔子，从而中止这次提交。所以，要是你在 Vim 里写提交说明写到一半突然想到“哎呀，我现在还不想提交呢！”，直接用 `:cq` 退出来就行。所有文件都会安然留在暂存区里。

## 深入学习

只要你装了 Vim，你就已经自带了 Vim Tutor！它其实就是一个自带指引的教程文件，会手把手带你使用和学习 Vim。

运行下面这条命令就能启动它：

```text
$ vimtutor
```

要是现在没心情折腾，直接 `:q!` 退出即可。

网上还有一个叫 OpenVim[^67] 的交互式在线教程，可以帮你迈出第一步。

最后，ChatGPT[^68] 或其他 AI 工具也很适合用来查新的普通模式命令和解答疑问。

> “这是你最后的机会。过了这一步就再无回头路。吃下蓝色药丸，故事就此结束：你会醒来，继续用你平常的编辑器，想怎么改文件就怎么改。吃下红色药丸，你就会留在 Vim 里，而我将带你看看这兔子洞究竟有多深。”
> — 向《黑客帝国》的墨菲斯致歉

# 附录：其他参考资料

“你的书太烂了。我还能看什么别的参考资料？”

这儿还有一大堆！都是我在网上搜 Git 书单找来的。我自己真正用过的其实只有手册页（man pages）和《Pro Git》。

- **手册页（man pages）**
  - 如果你的系统里装了手册页（历史上统称为“man pages”，而你十有八九装了），就可以直接在命令行里查看特定 Git 命令的帮助。

    比如，你想了解 `git config`，可以输入：

    ```text
    $ man git-config
    ```

    （“git”和“config”之间的短横线视系统而定，有时可省，但我从没见过加上短横线不能用的情况。）

    进去之后，方向键、空格键和上下翻页键通常都能用来浏览，按 `q` 或 `Escape` 通常可以退出，具体取决于你系统用的分页器。

    这些手册页非常全面，虽然读起来不算轻松，但所有信息都在里面！你也可以在下文的《Git 参考手册》网页版里看到同样的内容。

- **免费资源！**
  - **Pro Git**[^69]——权威圣经
  - **The Git Reference Manual**[^70]（Git 参考手册）
  - **The Git Community Book**[^71]（Git 社区指南）
  - **git cheat sheet**[^72]（Git 速查表）
  - **Oh Shit, Git!?!**[^73]
  - **Learn Git Branching**[^74]（交互式分支学习）
  - **GitHub Learning Lab**[^75]
  - **Learn Git and GitHub**[^76]
  - **Learn Git**[^77]
  - **Git Immersion**[^78]
  - **Git Internals**[^79]
  - **Post-Production Editing Using Git**[^80]

- **付费书籍**
  - **How Git Works**[^81]
  - **Oh Shit, Git**[^82]
  - **Learn Git in a Month of Lunches**[^83]
  - **Getting Started with GitHub**[^84]
  - **Git Pocket Guide**[^85]
  - **Version Control with Git**[^86]
  - **Git in Practice**[^87]
  - **Git for Teams**[^88]
  - **Pragmatic Version Control using Git**[^89]
  - **Mastering Git**[^90]

如果你还知道其他好资料，欢迎发邮件到 `beej@beej.us`。

# 快速参考

根据你想做的事情快速查找命令！事先声明：这份清单极度不完整！想了解更多请查阅你的手册页（man pages）！

在本参考章节中，我们使用以下占位符：

- `URL`：某个 URL，可以是 SSH、HTTP，甚至是本地文件路径，通常是你克隆仓库用的地址。
- `FILE`：文件路径，如 `foo/bar.txt` 等。
- `DIR`：目录路径，如 `foo/` 等。
- `PATH`：目录或文件的路径。
- `BRANCH`：某个分支名，如 `main` 等。
- `REMOTE`：远程仓库名，如 `origin`、`upstream` 等。
- `HASH`：某个提交哈希——你可以从 `git log` 或 `git reflog` 获取。
- `CMMT`：提交哈希、分支名等任何能指代一个提交的东西。官方术语叫 **tree-ish**，但字太多了我懒得反复敲。
- `VARIABLE`：Git 配置变量名，通常是由英文句点分隔的单词。
- `VALUE`：Git 配置的任意值。
- `TAG`：标签名。

另外，不要输入开头的 `$`——那只是 Shell 提示符。`#` 后面的所有内容都是注释。行尾的反斜杠 `\` 表示该命令延续到下一行。

## 术语表

- **克隆（Clone）**：远程仓库的副本（或制作该副本的动作），通常供本地使用。
- **提交（Commit）**：某个时间点上仓库中所有文件的快照。
- **复刻（Fork）**：GitHub 的一项机制，用于在你的 GitHub 账号下创建别人 GitHub 仓库的克隆。
- `HEAD`：当前检出／切换到的提交。
- **索引（Index）**：**暂存区**（stage）的另一个名称。
- `main`：创建首个分支时的常用名称。
- `master`：创建首个分支时的另一个常用名称。
- `origin`：克隆当前仓库时所源自远程仓库的默认名称。
- **拉取请求（Pull request）**：将你在复刻仓库中所做的修改提交回原仓库的一种方式。
- **远程仓库（Remote）**：指向另一个仓库 URL 的别名，通常是 HTTP 或 SSH 地址。
- **暂存区（Stage）**：用于收集准备打包进下一次提交的文件的地方。
- `upstream`：你所复刻的那个原仓库的约定俗成的远程名称，不会自动设置。
- **工作树（Working Tree）**：你能直接看到的文件集合，其中可能包含相对于 `HEAD` 所指提交的修改。
- **WT**：工作树（working tree）的简写。

## 文件状态

- **未跟踪（Untracked）** 转为：
  - **未修改（Unmodified）**：`git add FILE`
- **未修改（Unmodified）** 转为：
  - **已修改（Modified）**：用编辑器修改并保存
  - **未跟踪／已删除（Untracked/deleted）**：`git rm --cached FILE`
- **已修改（Modified）** 转为：
  - **已暂存（Staged）**：`git add FILE`
  - **未修改（Unmodified）**：`git restore FILE`（丢弃修改）
  - **未跟踪／已删除（Untracked/deleted）**：`git rm --cached FILE`
- **已暂存（Staged）** 转为：
  - **未修改（Unmodified）**：`git commit FILE`（完成提交）
  - **已修改（Modified）**：`git restore --staged FILE`（取消暂存）
  - **双方均修改（Both modified）**：`git checkout --merge FILE`（合并期间）

## 配置

对于所有 `git config` 命令，加上 `--global` 表示全局生效，省略则仅对当前仓库生效。

```text
$ git config get VARIABLE
$ git config set VARIABLE VALUE
$ git config unset VARIABLE
$ git config list
$ git config edit
```

旧版本 Git 的过时命令：

```text
git config user.email                      # 获取
git config user.email "user@example.com"   # 设置
git config --unset user.email              # 删除
git config --list                          # 列出
git config --edit                          # 编辑
```

### 设置身份

用户名与邮箱：

```text
$ git config set --global user.name "Your Name"
$ git config set --global user.email "your-email@example.com"
```

SSH 身份：

```text
$ git config set core.sshCommand \
    "ssh -i ~/.ssh/id_alterego_ed25519 -F none"
```

### 设置默认分支

这是新建仓库时创建的第一个分支的名称。

```text
$ git config set --global init.defaultBranch BRANCH
```

常见名称有 `main`、`master`、`trunk` 和 `development`。本指南统一使用 `main`。

### 将默认拉取行为设为合并或变基

```text
$ git config set --global pull.rebase false   # 合并
$ git config set --global pull.rebase true    # 变基
```

### 设置默认编辑器、差异工具和合并工具

将默认编辑器设为 Vim，将默认合并工具和差异工具设为 Vimdiff，关闭启动工具前的确认提示，并关闭合并工具的备份文件：

```text
$ git config set core.editor vim
$ git config set diff.tool vimdiff
$ git config set difftool.prompt false
$ git config set difftool.vimdiff.cmd 'vimdiff "$LOCAL" "$REMOTE"'
$ git config set merge.tool=vimdiff
$ git config set mergetool.vimdiff.cmd \
                         'vimdiff "$LOCAL" "$REMOTE" "$MERGED"'
$ git config --global set mergetool.keepBackup false
```

### 彩色 Git 输出

```text
$ git config set color.ui true   # 或 false
```

### 自动纠错

自动纠错会自动运行 Git 认为你本来想敲的命令。例如，如果你敲了 `git poush`，它会假定你本来想输入 `git push`。

```text
$ git config set help.autocorrect 0          # 提示“你是想输入……吗？”
$ git config set help.autocorrect 7          # 等待 0.7 秒后自动运行

$ git config set help.autocorrect immediate  # 直接猜完就跑
$ git config set help.autocorrect prompt     # 先询问再运行
$ git config set help.autocorrect never      # 关闭自动纠错
```

### 换行符转换

处理自动换行符转换。建议在原生 Windows（非 WSL）上设为 `true`，其他所有平台均设为 `false`。

```text
$ git config set core.autocrlf true   # Windows（非 WSL）
$ git config set core.autocrlf false  # WSL、Linux、Mac、C64 等
```

### 别名

设置别名的一些示例：

```text
$ git config set --global alias.logn 'log --name-only'
$ git config set alias.aa "add --all"
$ git config set alias.logc "log --oneline --graph --decorate"
$ git config set alias.diffs "diff --staged"
$ git config set alias.lol "log --graph"\
" --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s"\
" %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"
```

查看别名：

```text
$ git config get alias.logx
$ git config get --all --show-names --regexp '^alias\.'
$ git config set alias.aliases \
    "config get --all --show-names --regexp '^alias\.'"
```

追踪别名展开过程：

```text
$ GIT_TRACE=1 git logx
```

## 创建与克隆仓库

```text
$ git clone URL        # 克隆一个 URL
$ git clone URL DIR    # 将 URL 克隆到指定目录
$ git init DIR         # 在指定目录初始化仓库
$ git init .           # 在当前目录初始化仓库
```

## 添加、重命名、删除与提交

```text
$ git add PATH                # 将 PATH 添加到仓库（暂存区）
$ git mv FILE1 FILE2          # 重命名（“移动”）FILE1 为 FILE2
$ git mv FILE2 FILE1          # 撤销上面的重命名
$ git rm FILE                 # 删除（“移除”）FILE
$ git add -p FILE             # 以补丁模式添加文件

$ git commit                  # 提交暂存区中的文件
$ git commit -m "message"     # 带提交说明进行提交
```

修改提交——除非你清楚自己在干什么，否则千万别修改已经推送出去的提交！

```text
$ git commit --amend                # 修改上一次提交
$ git commit --amend -m "message"   # 修改提交并指定新说明
$ git commit --amend --no-edit      # 不修改提交说明
```

要恢复已暂存删除的文件，依次运行下面两条命令：

```text
$ git restore --staged FILE
$ git restore FILE
```

要恢复已经提交删除的文件，你可以从旧提交中手动找回，或者还原（revert）删除它的那次提交。

## 查看状态

```text
$ git status                # 显示当前文件状态
$ git log                   # 显示提交日志
$ git log --name-only       # 同时列出发生变更的文件
$ git log CMMT              # 显示特定分支／提交的日志
$ git log CMMT1 CMMT2       # 显示多个分支的日志

$ git log CMMT1..CMMT2      # 显示 CMMT2 自从与 CMMT1 分叉
                            # 以来的日志
$ git log CMMT1...CMMT2     # 显示 CMMT1 和 CMMT2 自从分叉
                            # 以来的日志
```

## 查看差异

```text
$ git diff                  # 比较工作树与暂存区之间的差异
$ git diff HEAD^            # 比较上一次提交与当前状态的差异
$ git diff HEAD^^           # 比较倒数第二次提交与当前状态的差异
$ git diff HEAD~3 HEAD~2    # 比较倒数第 3 次与倒数第 2 次提交的差异
$ git diff CMMT             # 比较 CMMT 与当前状态的差异
$ git diff CMMT1 CMMT2      # 比较两次提交之间的差异（旧的在前）

$ git diff CMMT1...CMMT2    # 比较 CMMT2 与 CMMT1、CMMT2 共同
                            # 祖先之间的差异

$ git diff HEAD~3^!         # 比较 HEAD~3 与其父提交之间的差异
$ git diff -- FILE          # 仅对特定文件运行差异比较
$ git diff HEAD^ -- FILE    # 仅对特定文件运行差异比较

$ git diff -U5              # 显示 5 行上下文
$ git diff -w               # 忽略空白字符
$ git diff --name-only      # 仅显示发生变更的文件名
$ git diff --staged         # 比较暂存区与仓库（HEAD）之间的差异
$ git difftool              # 使用已配置的差异工具查看差异
```

## 分支

本地分支长这样：`branchname`。远程跟踪分支长这样：`remote/branchname`。

```text
$ git switch BRANCH         # 切换到指定分支
$ git switch --detach HASH  # 将 HEAD 分离到指定提交
$ git switch -              # 切回上一个分支／提交
```

```text
$ git switch --detach HEAD^    # 切换到上一次提交
$ git switch --detach HEAD^^   # 切换到 2 次提交之前
$ git switch --detach HEAD~3   # 切换到 3 次提交之前
$ git switch --detach HEAD~99  # 切换到 99 次提交之前
```

```text
$ git switch main   # 将 HEAD 重新附着到 main
```

```text
$ git branch -v   # 列出所有本地分支
$ git branch -va  # 列出所有分支，包括远程跟踪分支
```

```text
$ git switch -c BRANCH        # 创建并切换到 BRANCH
$ git branch BRANCH           # 在 HEAD 处创建 BRANCH
$ git branch BRANCH1 BRANCH2  # 在 BRANCH2 处创建 BRANCH1
```

```text
$ git branch -d BRANCH   # 删除已完全合并的分支
$ git branch -D BRANCH   # 强制删除未合并的分支
```

过时写法（能用 `switch` 就尽量用 `switch`）：

```text
$ git checkout CMMT     # 将 HEAD 分离到指定提交
$ git checkout HEAD^    # 将 HEAD 分离到上一次提交
$ git checkout HEAD~2   # 将 HEAD 分离到倒数第二次提交
```

## 拉取、推送与获取

```text
$ git pull             # 从远程拉取并合并或变基
$ git pull --ff-only   # 仅允许快进合并
$ git pull --rebase    # 拉取时强制使用变基
$ git pull --no-rebase # 拉取时强制使用合并
```

```text
$ git push                   # 将当前分支推送到其远程仓库

$ git push REMOTE BRANCH     # 创建远程跟踪分支并推送到远程

$ git push -u REMOTE BRANCH  # 创建远程跟踪分支并推送到远程，
                             # 同时让该本地分支后续可直接
                             # 使用 `git push`

$ git push -u origin branch99  # 示例

$ git push --tags            # 将所有标签推送到 origin
$ git push REMOTE --tags     # 将所有标签推送到指定远程
$ git push REMOTE tag3.14    # 推送单个标签
```

```text
$ git fetch          # 从远程获取数据，但不合并也不变基
$ git fetch REMOTE   # 同上，针对指定远程仓库
```

## 合并

```text
$ git merge CMMT             # 将指定提交或分支合并到 HEAD
$ git merge --abort          # 回滚当前正在进行的合并
$ git mergetool              # 运行合并工具解决冲突

$ git checkout --merge FILE  # 将已解决冲突的文件移出暂存区
```

如果发生冲突，你随时都可以 `--abort` 放弃合并。否则按以下三步走：

1. 修复冲突。
1. 将修复后的文件 `git add` 到暂存区。
1. 执行 `git commit` 完成合并。

## 远程仓库

```text
$ git remote -v                     # 列出远程仓库
$ git remote set-url REMOTE URL     # 修改远程仓库的 URL
$ git remote add REMOTE URL         # 添加一个新的远程仓库
$ git remote rename REMOTE1 REMOTE2 # 将 REMOTE1 重命名为 REMOTE2
$ git remote remove REMOTE          # 删除 REMOTE
```

## 忽略文件

向仓库中添加一个 `.gitignore` 文件。它作用于所在目录及其下所有非子模块的子目录。在文件中填入要忽略的文件模式即可。允许在 `#` 后添加注释，空行会被忽略。

`.gitignore` 示例：

```text
foo.aux      # 忽略特定文件 "foo.aux"
foo.*        # 忽略所有以 "foo." 开头的文件
*.tmp        # 忽略所有以 ".tmp" 结尾的文件
frotz/       # 忽略 "frotz" 目录中的所有文件
foo[12].txt  # 忽略 "foo1.txt" 和 "foo2.txt"
foo?         # 忽略 "foo" 后跟任意单个字符的文件
frotz/bar    # 忽略 "frotz" 目录中的 "bar" 文件
*            # 忽略所有文件
```

对前面规则的例外（也可用于子目录中的 `.gitignore`，以覆盖父目录的规则）：

```text
*.txt      # 忽略所有文本文件
!keep.txt  # 但 "keep.txt" 除外
```

## 变基

```text
$ git rebase CMMT       # 将变更变基到指定提交上

$ git rebase -i CMMT    # 交互式变基（压缩提交等）

$ git rebase --continue # 解决冲突后继续处理
$ git rebase --skip     # 跳过发生冲突的提交
$ git rebase --abort    # 放弃变基
```

```text
$ git pull --rebase     # 拉取时强制变基
$ git pull --no-rebase  # 拉取时强制合并
```

## 贮藏

贮藏（stash）以栈的形式存储。

```text
$ git stash push        # 贮藏已修改的文件
$ git stash             # 效果等同于 "push"
$ git stash FILE        # 贮藏指定文件
$ git stash pop         # 将贮藏的修改重新应用到工作树并弹出
$ git stash list        # 列出所有贮藏条目

$ git stash pop 'stash@{1}'   # 弹出索引为 1 的贮藏
$ git stash pop --index 1     # 同上
$ git stash drop 'stash@{1}'  # 丢弃索引为 1 的贮藏
$ git stash drop --index 1    # 同上
```

## 还原

```text
$ git revert CMMT          # 还原指定提交
$ git revert -n CMMT       # 还原但暂不提交

$ git revert CMMT1 CMMT2   # 还原多个提交
$ git revert CMMT1^..CMMT2 # 还原一个范围的提交（最旧的在前）

$ git revert --continue    # 解决冲突后继续处理
$ git revert --skip        # 跳过发生冲突的提交
$ git revert --abort       # 放弃还原
```

## 重置

所有重置操作都会将 `HEAD` 和当前检出的分支移动到指定的提交。

```text
$ git reset --mixed CMMT  # 将暂存区设为 CMMT，不改动工作树（WT）
$ git reset CMMT          # 等同于 --mixed
$ git reset --soft CMMT   # 不改动暂存区，也不改动工作树
$ git reset --hard CMMT   # 将暂存区和工作树均设为 CMMT

$ git reset -p CMMT       # 以补丁模式重置文件
```

过时用法：

```text
$ git reset FILE  # 等同于 "git restore --staged FILE"
```

## 引用日志（Reflog）

```text
$ git reflog     # 查看引用日志
```

……我承认这一节确实可以再多写点东西。

## 拣选（Cherry-pick）

```text
$ git cherry-pick CMMT  # 拣选某个特定提交
```

## 追溯（Blame）

```text
$ git blame FILE              # 查看每一行是谁写的
$ git blame --date=short FILE # 同上，使用更短的日期格式
```

## 子模块

```text
$ git clone --recurse-submodules URL      # 连同子模块一起克隆
$ git submodule update --recursive --init # 克隆时忘了加参数后的补救

$ git submodule add URL                   # 添加子模块
$ git add DIR                             # 添加到主仓库

$ git pull --recurse-submodules           # 拉取并同步子模块

$ git submodule status                    # 查看子模块状态
$ git ls-tree HEAD DIR                    # 查看子模块固定的提交
$ git submodule init                      # 初始化内部登记信息
$ git submodule update                    # 拉取缺失的子模块内容
$ git submodule update --recursive        # 递归处理嵌套的子模块
```

删除子模块——请按顺序执行。在本例中，`DIR` 是子模块目录的名称。

```text
$ git submodule deinit DIR
$ rm -rf .git/modules/DIR
$ git config -f .gitmodules --remove-section submodule.DIR
$ git add .gitmodules
$ git rm --cached DIR
$ git commit -m "remove DIR submodule"
```

## 标签

```text
$ git tag     # 列出标签
$ git tag -l  # 列出标签
```

```text
$ git tag TAG                # 在 HEAD 上创建标签
$ git tag TAG CMMT           # 在指定提交上创建标签
$ git tag -a TAG             # 创建附注标签
$ git tag -a TAG CMMT        # 在指定提交上创建附注标签
$ git tag -a TAG -m "message" # 为标签附带说明信息
```

```text
$ git push --tags            # 将所有标签推送到 origin
$ git push REMOTE --tags     # 将所有标签推送到指定远程
$ git push REMOTE tag3.14    # 推送指定标签
```

```text
$ git tag -d tagname           # 删除本地标签
$ git push REMOTE -d tagname   # 删除远程标签
```

## 工作树

```text
$ git worktree list  # 列出所有工作树

$ git worktree add DIR CMMT            # 在 CMMT 处添加工作树
$ git worktree add --detach DIR CMMT   # 添加工作树并在 CMMT 处分离 HEAD
$ git worktree add DIR HASH            # 添加工作树并在 HASH 处分离 HEAD

$ git worktree remove DIR              # 删除工作树
$ git worktree remove --force DIR      # 强制删除（丢弃未提交的修改）
```

# 索引

    
  - `.git` 目录，8，38
    - 防止在主目录中创建，39
    - 删除，39
  - `.gitignore` 文件，40–43，170
    - 现成模板（Boilerplate），43
    - 放置位置，41
    - 取反规则，42
    - 通配符，42
    - 与子目录配合使用，41
  
  - Add（暂存添加），10–11，166
  - Alias（别名），121–123，165–166
    - 创建，121
    - 调试，122–123
    - 查看，122
    - 示例，122
  
  - Bare repo（裸仓库），150
  - Blame（代码追溯），115，171
    - 更丰富的输出，115
  - Branch（分支），25–32，167
    - 创建，29–30
    - 删除，32
    - 删除远程分支，50–51
    - 删除远程跟踪分支，50–51
    - 比较差异，见 Diff → 分支间比较
    - 分叉分支（Divergent），33
    - 列出分支，28–29
    - 列出远程跟踪分支，48
    - `main` 分支，25
    - 移动分支，99–100
    - GitHub 上的分支，见 GitHub → 分支
    - 远程仓库上的分支，47–48
    - 推送到远程仓库，49
    - 远程跟踪分支，47–52
    - 设置上游分支（Set upstream），49–50
    - 主题分支（Topic），32
  
  - Checkout（检出），22–23，169
  - Cherry-pick（拣选提交），111–114，171
    - 冲突处理，114
  - Clone（克隆），6–7，150，166
  - Collaboration（团队协作）
    - 跨分支协作，67–71
  - Commit（提交），4，11–12，166
    - 修补提交（Amending），127–128，166
    - 修改提交信息，127–128
    - 修补提交文件，128
  - Communication（团队沟通），67
  - Configuration（配置），7，116–119，164–166
    - 别名，见 Alias
    - 自动纠错（Autocorrect），165
    - 彩色输出，165
    - 常用配置变量，118–119
    - 条件配置，113
    - 默认分支，7，164
    - 删除配置，118
    - 已弃用用法，119
    - 差异对比工具（Difftool），165
    - 直接编辑配置文件，119
    - 编辑器（Editor），165
    - 读取配置（Get），118
    - GPG 签名密钥，125–126
    - 列出配置，117
    - 本地配置（Local），116–117
    - 合并工具（Mergetool），165
    - 姓名与邮箱，7，124，164
    - 换行符转换，165
    - Pull 变基行为，165
    - 设置配置（Set），118
    - SSH 身份，124–125，164
    - SSH 签名密钥，126
    - 取消设置（Unset），118
  
  - Detached HEAD（分离头指针），见 HEAD → 分离头指针
  - Diff（差异比较），10，56–61，167
    - 显示更多上下文，60
    - 分支间比较，61
    - 仅显示文件名，60
    - 忽略空白字符，60
    - 与其他分支比较，58
    - 与其他提交比较，58
    - 与父提交比较，59
    - 比较特定文件，60
    - 暂存区差异，57–58
    - 理解 Diff 输出，56–57
  - Difftool（差异对比工具），129–130
    - 配置，130
  
  - Errors（错误与提示），155–157
    - 分支名不匹配，156
    - 分离头指针（Detached HEAD），155
    - 未设置上游分支，157
  - Exiting editors（退出编辑器），154
  
  - Fast-forward（快进合并），见 Merge → 快进合并
  - Fetch（获取），27，52，74，91，98，99，140，169
    - 清理失效远程跟踪分支（Prune），51
  - File States（文件状态），53–55
    - 已修改（Modified），53
    - 多重状态，55
    - 已暂存（Staged），53
    - 未修改（Unmodified），53
    - 未跟踪（Untracked），53
  - Fork（复刻），86–91
    - 创建 Fork，87
    - 基本流程，86
    - 与上游仓库同步，88，90–91
  
  - `git add`，见 Add
  - `git add -p`，见 Patch mode
  - `git blame`，见 Blame
  - `git branch`，见 Branch
  - `git checkout`，见 Checkout
  - `git cherry-pick`，见 Cherry-pick
  - `git clone`，见 Clone
  - `git commit`，见 Commit
  - `git config`，见 Configuration
  - `git diff`，见 Diff
  - `git fetch`，见 Fetch
  - `git log`，见 Log
  - `git merge`，见 Merge
  - `git mv`，见 Move
  - `git pull`，见 Pull
  - `git push`，见 Push
  - `git push --set-upstream`，见 Branch → 设置上游分支
  - `git push -u`，见 Branch → 设置上游分支
  - `git rebase`，见 Rebase
  - `git reflog`，见 Reflog
  - `git remote`，见 Remote
  - `git rerere`，78
  - `git reset`，见 Reset
  - `git reset -p`，见 Patch mode
  - `git restore`，见 Restore
  - `git revert`，见 Revert
  - `git rm`，见 Remove
  - `git stash`，见 Stash
  - `git status`，见 Status
  - `git switch`，见 Switch
  - `git tag`，见 Tag
  - `git worktree`，见 Worktree
  - Gitea，5
  - GitHub，5，13–18
    - 创建账号，13
    - 添加协作者，18
    - 身份认证，14
    - 分支，50
    - 克隆仓库，17
    - 使用 GitHub CLI 克隆，17
    - 使用 SSH 克隆，17
    - GitHub CLI 配置，14
    - 创建仓库，13
    - SSH 配置，14
  - GitLab，5
  
  - `HEAD`，20–22
    - 相对于 `HEAD` 的提交，23
    - 分离头指针（Detached），20，22，27–28，148，155
    - 与分支的关系，27
  
  - Identity（身份切换），124–126
  - Ignoring files（忽略文件），见 `.gitignore` 文件
  - Index（索引），见 Stage
  
  - Log（提交日志），19–20，166
  
  - `main`，见 Branch → `main` 分支
  - `master`，见 Branch
  - Merge（合并），26，31–32，33–37，169
    - 与变基的对比，72–73
    - 合并冲突，34–37
    - 快进合并（Fast-forward），31–32
  - Mergetool（合并工具），131–134
    - 文件备份，134
    - 使用 Vimdiff，132–134
  - Move（移动/重命名），62–63，166
    - 还原移动，62
    - 取消暂存，62–63
  
  - `origin`，见 Remote → `origin`
  - `origin/main`，见 Branch → 远程跟踪分支
  
  - Patch mode（补丁模式），105–110
    - 暂存添加（Add），105–107
    - 重置（Reset），107–110
  - Playground（实验场），149–153
    - 自动化搭建，152–153
    - 克隆实验仓库，150
  - Pull（拉取），6，169
    - 强制变基或合并，27，170
  - Pull request（拉取请求），86–91
    - 创建 PR，84
    - 删除分支，90
    - 合并 PR，88–89
    - 配合分支使用，89–90
  - Pulling（在实验场拉取），152
  - Push（推送），6，12，18，169
    - 推送分支到远程仓库，49–50
    - 强制推送（Forced），98–99
    - 推送标签，145
  - Pushing（在实验场推送），151
  
  - Rebase（变基），72–81，170
    - 拉取并变基，74–75
    - 与合并的对比，72–73
    - 冲突处理，75–78，81
    - 修正提交（Fixup），81
    - 压缩提交（Squashing），78–81
    - 何时使用，74
  - Recursion（递归），见 Recursion
  - Reference Material（参考资料），161–162
    - 免费资料，161
    - man 手册页，161
    - 付费书籍，162
  - Reflog（引用日志），101–104，171
    - 找回孤立提交，101–104
    - 选择器语法，104
    - 用途，101
  - Remote（远程仓库），44–46，169
    - 添加远程仓库，45–46
    - 列出远程仓库，44
    - 多个远程仓库，51–52
    - `origin`，9，44
    - 远程分支表示法，44
    - 修改 URL，45
    - 与上游同步，46
    - `upstream` 命名惯例，46
  - Remove（删除文件），63–66，166
    - 清除敏感机密，65–66
    - 从早期提交中恢复已删文件，64–65
    - 取消暂存删除，63–64，166
  - Rename（重命名），见 Move
  - Reset（重置），95–100，171
    - 重置文件，97–98
    - 硬重置（Hard），97
    - 混合重置（Mixed），96–97
    - 推送到远程仓库，94
    - 软重置（Soft），92
    - 重置到分叉分支，97
  - Revert（还原提交），92–94，171
    - 冲突处理，93–94
    - 还原多个提交，94
  
  - Shell scripts（Shell 脚本），152
  - Stage（暂存区），10–11
  - Stash（储藏），82–84，170
    - 冲突处理，81
    - 包含新文件，84
    - 储藏栈（The stack），83–84
  - Status（状态查看），8，9，166
  - Subdirectories（子目录），38–39
    - 空子目录，39
  - Submodules（子模块），135–142，171–172
    - 创建子模块，136–137
    - 删除子模块，142，172
    - 获取最新提交，140
    - 指定子模块提交，137–140
    - 查看状态，141–142
    - 更新子模块，140–141
  - Subprojects（子项目），38
  - Switch（切换分支），20，23，167
  
  - Tag（标签），144–145，172
    - 附注标签（Annotated），145
    - 创建标签，144–145
    - 删除标签，145
    - 轻量标签（Lightweight），144
    - 列出标签，144
    - 推送标签，145
  - Translations（翻译许可），2
  
  - Undelete（恢复删除），见 Remove → 从早期提交中恢复已删文件
  - Untracking files（取消跟踪文件），54
  
  - Workflow（工作流）
    - 基本工作流，5–12
    - `dev` 分支协作，69–71
    - 文件状态流转，53
    - 单分支协作，68
    - 每人独立分支协作，68–69
  - Worktree（工作树），146–148，172
    - 选择存放位置，146
    - 创建工作树，147
    - 分离头指针（Detached HEAD），148
    - 列出工作树，148
    - 主工作树（`main` worktree），146
    - 删除工作树，147–148

## 脚注

[^1]: <https://learn.microsoft.com/en-us/windows/wsl/>
[^2]: <https://beej.us/guide/bggit/>
[^3]: <https://github.com/>
[^4]: <https://gitlab.com>
[^5]: <https://docs.gitea.com/>
[^6]: <https://learn.microsoft.com/en-us/windows/wsl/>
[^7]: 这里我们先略过一个重要主题，后面会专门回过头来讲解，它叫做**远程跟踪分支**（remote tracking branches）。
[^8]: 这里我们又稍微含糊其辞了一下。实际上有三个分支。其中两个（`main` 和 `origin/main`）位于你的本地克隆副本中，而第三个 `main` 位于远程 `origin` 上，你的 `origin/main` 正是在跟踪它。在读到“远程跟踪分支”那一章之前，大可以先把这个细节放一边。
[^9]: <https://www.vim.org/>
[^10]: <https://github.com/>
[^11]: <https://cli.github.com/>
[^12]: <https://github.com/cli/cli#installation>
[^13]: <https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent>
[^14]: <https://www.baeldung.com/linux/ssh-private-key-git-command>
[^15]: <https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens>
[^16]: <https://en.wikipedia.org/wiki/Hexadecimal>
[^17]: 我在这里稍微扯远了一点。准确地说，`HEAD` 指向的是你当前切换到的那个提交。如果你在把 `HEAD` 移动到该提交之后又修改了一些文件，那么项目子目录里的内容就会和该提交略有不同。提交是一张快照，但除非你再做一次新的提交把改动包进去，否则快照本身是不会包含这些文件修改的。
[^18]: <https://learngitbranching.js.org/>
[^19]: 准确来说，是指所有 Git 爱好者集体。
[^20]: <https://github.com/github/gitignore>
[^21]: `--staged` 标志更现代。旧版本的 Git 使用 `git diff --cached`。
[^22]: dot-env（`.env`）文件是用来存放机密信息（例如登录凭据）的文件，绝不会被提交到仓库中。为了保险起见，它通常还会被写进 `.gitignore` 里。项目相关人员会通过其他私密渠道告诉你往里面填什么内容，这样你就能正常通过身份验证。多种编程语言和框架都支持 `.env` 文件。我这里用的是严肃的语气，因为这真的是件严肃的事情！
[^23]: <https://tinyurl.com/y5kzpeyk>
[^24]: 译注：原文如此，实际命令应为 `git rebase --skip`。
[^25]: <https://git-scm.com/book/en/v2/Git-Tools-Rerere>
[^26]: <https://en.wikipedia.org/wiki/Stack_(abstract_data_type)>
[^27]: <https://github.com/beejjorgensen/git-example-repo>
[^28]: <https://en.wikipedia.org/wiki/XZ_Utils_backdoor>
[^29]: <https://en.wikipedia.org/wiki/Social_Security_number#SSNs_used_in_advertising>
[^30]: <https://support.github.com/request?q=pull+request+removals>
[^31]: Git 会在经过一段时间后清理“不可达”的提交，因此它们不会立刻被销毁。但除非你创建一个新分支来指向它们，否则它们只是在苟延残喘罢了。
[^32]: 天知道它底层到底是怎么实现的，但我们在这里就把它当作理解其运作方式的心智模型。
[^33]: 你可以省略 `--mixed`，因为它是默认选项。
[^34]: 不作保证。你绝不应该重写已经公开的提交历史！！那会搞得一团糟！
[^35]: 也许可以使用 `git reflog` 和 `git cherry-pick`（或 `git cherry-pick -n`），以及可能还会用到 `git add -p`，这些都会在后面的章节中讲到。再配合恰当地使用变基，就可以在保持提交历史整洁的同时，把旧提交或旧提交中的部分改动重新应用回来。
[^36]: <https://en.wikipedia.org/wiki/Battle_of_Mobile_Bay#%22Damn_the_torpedoes%22>
[^37]: 默认是 90 天。你可以通过 `gc.reflogExpire` 配置项来修改它。
[^38]: 当然，前提是要牢记：绝对不要改写已经推送到远程的历史。
[^39]: 即便修改内容完全相同，提交哈希也依然会不同，因为哈希计算还会将各种其他元数据纳入其中。
[^40]: <https://git-scm.com/book/en/v2/Git-Tools-Signing-Your-Work>
[^41]: <https://git-scm.com/docs/git-config#_variables>
[^42]: <https://git-scm.com/docs/git-config#_conditional_includes>
[^43]: <https://git-scm.com/docs/git-config#_deprecated_modes>
[^44]: <https://git-scm.com/docs/git-log#_pretty_formats>
[^45]: <https://superuser.com/questions/232373/how-to-tell-git-which-private-key-to-use>
[^46]: <https://www.gnupg.org/>
[^47]: 如何设置 `PATH` 超出了本教程的范围，但简单来说，如果你能在命令行直接运行该差异对比工具的命令（比如直接输入 `vimdiff`），那它就在 `PATH` 里。如果提示 `command not found` 或类似错误，说明它不在 `PATH` 中。去网上搜一下怎么在 Bash 里把目录添加到 `PATH` 吧，或者就像下一段展示的那样，直接在 Git 配置里显式指定路径。
[^48]: <https://www.araxis.com/merge/index.en>
[^49]: <https://www.scootersoftware.com/>
[^50]: <https://sourcegear.com/diffmerge/>
[^51]: <https://kdiff3.sourceforge.net/>
[^52]: <https://apps.kde.org/kompare/>
[^53]: <https://meldmerge.org/>
[^54]: <https://www.perforce.com/products/helix-core-apps/merge-diff-tool-p4merge>
[^55]: <https://www.vim.org/>
[^56]: <https://winmerge.org/?lang=en>
[^57]: <https://www.araxis.com/merge/index.en>
[^58]: <https://www.scootersoftware.com/>
[^59]: <https://www.devart.com/codecompare/>
[^60]: <https://invent.kde.org/sdk/kdiff3>
[^61]: <https://meldmerge.org/>
[^62]: <https://www.perforce.com/products/helix-core-apps/merge-diff-tool-p4merge>
[^63]: <https://www.vim.org/>
[^64]: <https://winmerge.org/>
[^65]: <https://www.vim.org/>
[^66]: <https://vimhelp.org/index.txt.html#normal-index>
[^67]: <https://openvim.com/>
[^68]: <https://chatgpt.com/>
[^69]: <https://git-scm.com/book/en/v2>
[^70]: <https://git-scm.com/docs>
[^71]: <https://shafiul.github.io/gitbook/index.html>
[^72]: <https://wizardzines.com/git-cheat-sheet.pdf>
[^73]: <https://ohshitgit.com/>
[^74]: <https://learngitbranching.js.org/>
[^75]: <https://github.com/apps/github-learning-lab>
[^76]: <https://www.codecademy.com/learn/learn-git>
[^77]: <https://www.atlassian.com/git/tutorials>
[^78]: <https://gitimmersion.com/>
[^79]: <https://github.com/pluralsight/git-internals-pdf?tab=readme-ov-file>
[^80]: <http://sethrobertson.github.io/GitPostProduction/gpp.html>
[^81]: <https://wizardzines.com/zines/git/>
[^82]: <https://wizardzines.com/zines/oh-shit-git/>
[^83]: <https://www.manning.com/books/learn-git-in-a-month-of-lunches>
[^84]: <https://www.amazon.com/Introducing-GitHub-Non-Technical-Peter-Bell/dp/1491949740>
[^85]: <https://www.amazon.com/Git-Pocket-Guide-Working-Introduction/dp/1449325866>
[^86]: <https://www.amazon.com/Version-Control-Git-collaborative-development/dp/1449316387>
[^87]: <https://www.amazon.com/Git-Practice-Techniques-Mike-McQuaid/dp/1617291978>
[^88]: <https://www.amazon.com/Git-Teams-User-Centered-Efficient-Workflows/dp/1491911182>
[^89]: <https://pragprog.com/titles/tsgit/pragmatic-version-control-using-git/>
[^90]: <https://www.amazon.com/Mastering-Git-proficiency-productivity-collaboration/dp/1783553758>
