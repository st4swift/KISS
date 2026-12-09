# Beej 进程间通信指南

> **Beej's Guide to Interprocess Communication**  
> 作者：Brian "Beej Jorgensen" Hall  
> 版本：v1.5.6（2026年10月15日）

# 简介

你知道什么事最简单吗？`fork()` 最简单。你可以整天不停地 fork 出新进程，让它们并行处理问题的各个部分。当然，如果这些进程在运行时彼此不需要通信、各自安安静静地干自己的活，那就最省心不过了。

然而，一旦你开始用 `fork()` 创建进程，你马上就会想到：要是进程之间能方便地互相“说话”，那就能做出各种酷炫的多用户功能了！于是你试着建一个全局数组，然后 `fork()` 一下，看看它是不是共享的（也就是说，父进程和子进程用的是不是同一个数组）。很快你自然会发现，子进程拿到的只是数组的一份独立副本，子进程对它做的任何修改，父进程都一无所知。

那么，怎样才能让这些进程彼此对话、共享数据结构、和睦相处呢？本文档将介绍几种能够实现这一目标的**进程间通信**（Interprocess Communication，简称 IPC）方法，其中有些方法比其他方法更适合特定的任务。

## 读者对象

如果你懂 C 或 C++，并且比较熟悉 Unix 环境（或其他支持这些系统调用的类 POSIX 环境），那么这篇指南就是为你准备的。就算还不太熟练，也没关系——不要慌，你肯定能搞明白的。不过，我假设你已经具备相当程度的 C 语言编程经验。

就像《Beej 网络编程指南：使用 Internet 套接字》[^1]一样，本指南旨在通过简洁地概览各种 IPC 技术，成为上述读者跃入 IPC 领域的跳板。它绝不是涵盖这一主题的权威大全；正如我所说，它的目标是带你迈出第一步，在精彩纷呈的 IPC 世界里站稳脚跟。

## 平台与编译器

本文档中的所有示例都是在 Linux 下使用 `gcc` 编译的。只要有靠谱的 Unix 编译器，它们在任何平台上都应该能顺利编译。

## 官方主页

本文档的官方发布地址为 `https://beej.us/guide/bgipc/`[^2]。

## 邮件政策

我通常乐意通过电子邮件解答问题，所以欢迎随时来信，但我无法保证每封必回。我的生活相当忙碌，有时候实在抽不出时间回答你的问题。遇到这种情况，我一般会直接删掉邮件。这绝不是针对你个人，只是我实在腾不出时间给你写一份详尽的解答。

一般而言，问题越复杂，我回复的可能性就越低。如果你在发邮件前能把问题缩小范围，并附上所有相关信息（例如平台、编译器、你遇到的报错信息，以及任何你认为有助于我排查问题的线索），收到回复的概率就会大得多。

如果没收到回复，不妨自己再多折腾一下、试着找找答案；要是依然百思不得其解，再把你查到的新线索发给我，希望到时信息就足够让我帮上忙了。

好了，关于怎么给我写信、不该怎么写信啰嗦了这么多，我还想告诉你：多年来大家对本指南的诸多赞誉，我全都铭记于心。这对我来说是莫大的鼓舞，得知它能派上好用途，我真的非常开心！`:-)` 谢谢大家！

## 镜像

非常欢迎你镜像本站，无论是公开镜像还是私有镜像都可以。如果你搭建了公开镜像，并希望我在主页上添加链接，请发邮件至 `beej@beej.us` 告诉我一声。

## 致译者

如果你想把本指南翻译成其他语言，请写信至 `[beej@beej.us]`，我会在主页上链接到你的译本。欢迎在译本中附上你的姓名和联系方式。

请务必留意下方“版权与分发”一节中的许可限制。

## 版权与分发

《Beej 网络编程指南》（译注：原文此处沿用了网络编程指南的版权声明）版权所有 © 2021 Brian “Beej Jorgensen” Hall。

除下方针对源代码与翻译版本的特别例外条款外，本作品采用“知识共享 署名-非商业性使用-禁止演绎 3.0 协议”（Creative Commons Attribution-Noncommercial-No Derivative Works 3.0 License）授权。要查看本协议副本，请访问 `https://creativecommons.org/licenses/by-nc-nd/3.0/`，或致信 Creative Commons, 171 Second Street, Suite 300, San Francisco, California, 94105, USA。

针对许可协议中“禁止演绎”部分的特别例外如下：只要翻译准确且完整重印本指南的全部内容，本指南即可自由翻译为任何语言。翻译版本适用与原版相同的许可限制，并可包含译者的姓名与联系方式。

本文档中展示的所有 C 语言源代码均特此释放至公有领域（public domain），完全不受任何许可限制。

我们非常鼓励教育工作者向学生推荐或提供本指南的副本。

如需了解更多信息，请联系 `beej@beej.us`。

# `fork()` 入门

“Fork”这个词，除了打多了会让你越看越觉得怪异之外，在 Unix 中指的就是创建新进程的方式。本节是一份速成版 `fork()` 入门指南，因为后续其他 IPC 章节都会频繁用到这个系统调用。如果你对 `fork()` 已经了如指掌，大可以直接跳过本章。

## “去寻找永恒险境之峡谷吧”

你可以把 `fork()` 看作通往力量的门票，而力量有时也是通往毁灭的门票。因此，在你的系统上折腾 `fork()` 时一定要格外小心——尤其是在同学们正赶着交快逾期的期末项目、随时准备把第一个把系统搞崩的人给收拾掉的时候。倒不是说你永远别碰 `fork()`，只是得谨慎行事。这有点像吞剑表演：只要够小心，就不会伤到自己。

既然你还留在这里，看来我得交货了。前面说过，`fork()` 是 Unix 启动新进程的方式。它的基本原理很简单：**父进程**（已经存在的那个进程）调用 `fork()` 派生出一个**子进程**（新创建的进程）。子进程会获得父进程数据的一份副本。瞧！原本只有一个进程，现在变成两个了！

当然，在 `fork()` 进程时有各种坑需要留意，否则一旦你把系统进程表塞满、逼得系统管理员不得不去按机器的重启键，他们可就要对你发飙了。

首先，你得了解一点 Unix 下进程的行为特征。当一个进程“死亡”时，它并不会立刻彻底消失。它确实死了，不再运行了，但还会留下一小点“残骸”等着父进程来收拾。这份残骸里包含了子进程的返回值以及其他一些杂七杂八的信息。因此，父进程在 `fork()` 出子进程之后，必须调用 `wait()`（或 `waitpid()`）等待该子进程退出。正是这个 `wait()` 动作，才让子进程的所有残骸彻底消失。

当然，上述规则也有个例外：父进程可以忽略 `SIGCHLD` 信号（在一些较老的系统上叫 `SIGCLD`），这样就不必调用 `wait()` 了。在支持这一特性的系统上，可以像这样写：

```c
main()
{
    signal(SIGCHLD, SIG_IGN);  /* 现在我不用 wait() 了！ */
    .
    .
    fork();
    fork();
    fork();  /* 兔子，兔子，满地兔子！ */
```

现在，当一个子进程已经死亡却还没有被父进程 `wait()` 时，它在 `ps` 列表里通常会显示为“`<defunct>`”（僵尸进程）。它会一直保持这个状态，直到父进程对它调用 `wait()`，或者按下文所述的方式被处理掉。

接下来还有一条规则需要记住：如果父进程在 `wait()` 子进程之前就先死了（假设它没有忽略 `SIGCHLD`），那么该子进程会被重新托付给 `init` 进程（PID 为 1）。如果子进程还活蹦乱跳、运行正常，这不算什么问题；但如果子进程已经变成僵尸进程，情况就有点棘手了。你看，原来的父进程已经死了，没法再调用 `wait()` 了。那 `init` 怎么知道要替这些僵尸进程调用 `wait()` 呢？

答案是：靠魔法！其实，在某些系统上，`init` 会定期清理它名下的所有僵尸进程；而在另一些系统上，它干脆拒绝收养任何僵尸进程，而是直接把它们当场销毁。如果你用的恰好是前一种系统，你很容易就能写出一个循环，用归 `init` 所有的僵尸进程把进程表填满。你的系统管理员一定会乐开花的，对吧？

你的任务是：确保你的父进程要么忽略 `SIGCHLD`，要么对自己 `fork()` 出的每一个子进程都调用 `wait()`。好吧，也并非每次都非这么做不可（比如你要启动一个守护进程之类的），但如果你还是 `fork()` 新手，写代码时务必谨慎。等你熟练之后，尽管放飞自我、冲向平流层吧。

总结一下：除非父进程忽略了 `SIGCHLD`，否则子进程在退出后会一直处于 `<defunct>` 状态，直到父进程调用 `wait()`。此外，如果父进程在没有调用 `wait()` 的情况下先结束了（同样假设父进程未忽略 `SIGCHLD`），它的子进程（无论存活还是僵尸）都会变成 `init` 进程的子进程，由 `init` 铁腕接管。

## “我做好心理准备了！把按钮给我！”

好！下面来看一个使用 `fork()` 的示例[^3]：

```c
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main(void)
{
    pid_t pid;
    int rv;

    switch(pid = fork()) {
    case -1:
        perror("fork");  /* something went wrong */
        exit(1);         /* parent exits */

    case 0:
        printf(" CHILD: This is the child process!\n");
        printf(" CHILD: My PID is %d\n", getpid());
        printf(" CHILD: My parent's PID is %d\n", getppid());
        printf(" CHILD: Enter my exit status (make it small): ");
        scanf(" %d", &rv);
        printf(" CHILD: I'm outta here!\n");
        exit(rv);

    default:
        printf("PARENT: This is the parent process!\n");
        printf("PARENT: My PID is %d\n", getpid());
        printf("PARENT: My child's PID is %d\n", pid);
        printf("PARENT: I'm now waiting for my child to exit()...\n");
        wait(&rv);
        printf("PARENT: My child's exit status is: %d\n", WEXITSTATUS(rv));
        printf("PARENT: I'm outta here!\n");
    }

    return 0;
}
```

这个例子里有很多值得注意的地方，咱们就从头说起吧。

`pid_t` 是通用的进程 ID 类型，在 Unix 下它通常是一个 `short`（现代系统多为 `int`）。我调用了 `fork()` 并把返回值存进 `pid` 变量。`fork()` 用起来很简单，因为它只可能返回三种值：

| 返回值 | 说明 |
| --- | --- |
| `0` | 如果返回 `0`，说明你现在是**子进程**。你可以通过调用 `getppid()` 获取父进程的 PID，当然也可以通过调用 `getpid()` 获取自己的 PID。 |
| `-1` | 如果返回 `-1`，说明出错了，没有创建出子进程。用 `perror()` 看看发生了什么。你多半是把进程表填满了——这时候回头一看，说不定会看见系统管理员正拎着消防斧朝你走来。 |
| 其他任何值 | 如果 `fork()` 返回其他任何值，说明你是**父进程**，返回值就是你刚创建出的子进程的 PID。这是获取子进程 PID 的唯一途径，因为并没有 `getcpid()` 这样的调用（原因很明显：父进程与子进程是一对多的关系）。 |

当子进程最终调用 `exit()` 时，它传入的返回值会在父进程调用 `wait()` 时传递给父进程。从上面的 `wait()` 调用可以看出，打印返回值时有点古怪。这个 `WEXITSTATUS()` 是什么玩意儿？它其实是一个宏，用来从 `wait()` 返回的值中提取子进程真正的退出状态码。没错，那个 `int` 里还埋着不少其他信息，我就留给你自己去查阅文档了。

“可是，”你可能会问，“`wait()` 怎么知道该等哪个进程呢？毕竟父进程可以有好几个子进程，那 `wait()` 到底等的是哪一个？”答案很简单，朋友们：谁先退出，它就等谁。如果你确实需要等待某个特定的子进程，可以调用 `waitpid()`，并把那个子进程的 PID 作为参数传进去。

上面例子里还有一点很有意思：父进程和子进程都用到了 `rv` 变量。这是不是意味着它们共享这个变量呢？**并不是！**要是能这样共享，我就不用写这一整本 IPC 指南了。每个进程都拥有所有变量的独立副本。此外还有很多其他资源也会被复制，具体有哪些就请你去翻一翻手册页吧。

关于上面这个程序的最后一点说明：我用了 `switch` 语句来处理 `fork()`，但这种写法并不算最典型。更常见的是用 `if` 语句，有时候甚至可以简短到这样：

```c
if (!fork()) {
    printf("I'm the child!\n");
    exit(0);
} else {
    printf("I'm the parent!\n");
    wait(NULL);
}
```

哦对了——上面这段代码顺便还演示了：如果你不关心子进程的返回值，该怎么调用 `wait()`——直接传 `NULL` 作参数就行。

## 小结

现在你已经掌握强大的 `fork()` 函数了！在绝大多数计算密集型场景下，它比一袋湿漉漉的蚯蚓管用多了，而且你在派对上还能靠它惊艳全场。我发誓，不信你试试。

# 信号

有一种有时挺好用的方法，可以让一个进程去“骚扰”另一个进程：**信号**（signal）。基本上，一个进程可以“发出”（raise）一个信号，并让它递送给另一个进程。目标进程的**信号处理函数**（signal handler，其实就是一个普通函数）会被调用，于是该进程就能处理这个信号。

这种机制和你平时习惯的方式很不一样：你的程序原本可能正欢快地运行着，干着自己想干的事，突然一个信号发过来了，你的程序就被打断了。你的代码可能正执行到某个函数的半截，正在把 $\pi$ 计算到小数点后 12.1 亿位，结果它突然停了下来，控制权转交给了你写的另一个函数（即信号处理函数）去处理这个信号。

等信号处理函数返回后，控制权又会跳回到你的 $\pi$ 计算中，从刚才中断的地方继续往下算。或者，程序也可能直接终止了！这取决于收到的是什么信号，以及你决定是否处理它、如何处理它。

魔鬼当然藏在细节里：实际上，在信号处理函数内部，你能安全做的事情相当有限。即便如此，信号仍然提供了非常有用的功能。

举个例子，一个进程可能想暂时停住另一个进程，这可以通过向该进程发送 `SIGSTOP` 信号来实现。要让它继续运行，就需要向它发送 `SIGCONT` 信号[^4]。进程在收到某个信号时，怎么知道该干什么呢？其实很多信号都是预定义好的，进程自带**默认信号处理程序**来应对它们。

默认处理程序？没错。以 `SIGINT` 为例，这是用户在终端按下 `CTRL-C` 时进程收到的中断信号。`SIGINT` 的默认信号处理程序会让进程退出！听起来是不是很熟悉？正如你能想到的那样，你可以覆盖 `SIGINT` 信号的处理行为，让它干任何你想干的事（或者干脆什么都不干！）。你完全可以让进程打印一句“中断？！没门儿，老兄！”，然后继续高高兴兴地干自己的活。

现在你知道了，几乎对于任何信号，你都可以让进程按照你想要的几乎任何方式去响应。当然，总有例外，不然这东西就太容易理解了。拿大名鼎鼎的 `SIGKILL`（9 号信号）来说吧。你肯定曾经输入过“ `kill -9 nnnn` ”来干掉一个失控的、进程号为 `nnnn` 的进程吧？你当时发送的就是 `SIGKILL`。你大概也记得，没有任何进程能逃过“ `kill -9` ”的制裁——你说得没错。`SIGKILL` 就是那种你无法为其注册自定义信号处理函数的信号之一。前面提到的 `SIGSTOP` 也属于这一类。

（顺便一提：你经常会直接用 Unix 的 `kill` 命令而不指定要发送哪个信号……那么它默认发的是什么信号呢？答案是：`SIGTERM`。你可以为 `SIGTERM` 编写自己的处理函数，这样你的进程就不会响应普通的“ `kill` ”，用户就必须用“ `kill -9` ”才能结束它。）

难道所有信号都是预定义好的吗？如果你想给进程发送一个只有你自己懂其含义的信号呢？有两个信号是没有被系统保留的：`SIGUSR1` 和 `SIGUSR2`。你可以随意把它们用于任何目的，并按你喜欢的任何方式来处理它们。（例如，我的 CD 播放器程序可以响应 `SIGUSR1` 切换到下一首歌。这样一来，我就可以在命令行里输入“ `kill -SIGUSR1 nnnn` ”来遥控它了。）

## 捕获信号，乐在其中！

你肯定猜到了，Unix 的 `kill` 命令是向进程发送信号的一种方式。说来也巧得令人难以置信，系统里正好有一个同名的系统调用 `kill()`，干的也是同样的事。它的参数是一个信号编号（定义在 `signal.h` 中）和一个进程 ID。此外，还有一个库函数 `raise()`，可以用来向当前进程自身发送信号。

现在最紧迫的问题来了：怎么捕获一个飞驰而来的 `SIGTERM` 呢？你需要调用 `sigaction()`，把你想捕获哪个信号、想调用哪个函数来处理它等各种细节一五一十地告诉它。

下面就是 `sigaction()` 的函数原型：

```c
int sigaction(int sig, const struct sigaction *act,
              struct sigaction *oact);
```

第一个参数 `sig` 是要捕获的信号。它可以（而且大概率“应该”）是 `signal.h` 中定义的符号名，比如 `SIGINT`。这部分很简单。

下一个参数 `act` 是指向 `struct sigaction` 的指针，这个结构体里有一堆字段，你可以填写它们来控制信号处理函数的行为。（指向信号处理函数本身的指针也包含在这个结构体里。）

最后一个参数 `oact` 可以是 `NULL`；如果不是 `NULL`，它会返回之前生效的旧信号处理程序信息。如果你想在以后恢复原来的信号处理程序，这会非常有用。

我们重点关注 `struct sigaction` 中的这三个字段：

| 字段 | 说明 |
| --- | --- |
| `sa_handler` | 信号处理函数 |
| `sa_mask` | 在处理当前信号期间要阻塞的信号集合 |
| `sa_flags` | 用于修改处理程序行为的标志位，或者设为 `0` |

`sa_handler` 是一个函数指针，指向一个返回 `void` 且接受单个 `int` 参数的函数（该参数将保存它正在处理的信号编号）。你也可以把它指定为 `SIG_IGN` 来忽略该信号，或者指定为 `SIG_DEF` 来将其设为默认动作。

那么 `sa_mask` 字段又是干什么的呢？当你正在处理一个信号时，你可能希望暂时阻止其他信号递送过来，这时就可以把它们加到 `sa_mask` 里。它是一个“集合”，意味着你可以用常规的集合操作函数来操作它：`sigemptyset()`、`sigfillset()`、`sigaddset()`、`sigdelset()` 和 `sigismember()`。在这个例子里，我们只是清空该集合，不阻塞任何其他信号。

示例总是很有帮助！下面是一个处理 `SIGINT`（按下 `^C` 即可发送）的程序，名为 `sigint.c`[^5]：

```c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <errno.h>
#include <signal.h>

void sigint_handler(int sig)
{
    (void)sig;
    const char msg[] = "Ahhh! SIGINT!\n";
    write(1, msg, sizeof msg - 1);
}

int main(void)
{
    char s[200];
    struct sigaction sa = {
        .sa_handler = sigint_handler,
        .sa_flags = 0, // or SA_RESTART
    };
    sigemptyset(&sa.sa_mask);

    if (sigaction(SIGINT, &sa, NULL) == -1) {
        perror("sigaction");
        exit(1);
    }

    printf("Enter a string:\n");

    if (fgets(s, sizeof s, stdin) == NULL)
        perror("fgets");
    else
        printf("You entered: %s\n", s);

    return 0;
}
```

这个程序包含两个函数：`main()` 负责安装信号处理函数（通过调用 `sigaction()`），而 `sigint_handler()` 就是信号处理函数本身。

运行它会发生什么呢？如果你正在输入字符串到一半时按下了 `^C`，对 `gets()` 的调用就会失败，并将全局变量 `errno` 设为 `EINTR`。同时，`sigint_handler()` 会被调用并执行它的逻辑，所以你实际看到的输出是这样的：

```text
Enter a string:
the quick brown fox jum^CAhhh! SIGINT!
fgets: Interrupted system call
```

然后程序就退出了。嘿——要是程序照样退出，那这算哪门子信号处理程序啊？

其实这里同时有两件事在起作用。首先，你会注意到信号处理函数确实被调用了，因为它打印了“`Ahhh! SIGINT!`”。但紧接着 `fgets()` 返回了一个错误，即 `EINTR`（“Interrupted system call”，被中断的系统调用）。要知道，某些系统调用是可以被信号打断的，一旦被打断，它们就会返回错误。

你可能会见过下面这种代码（有时被当作使用 `goto` 的一个情有可原的理由）：

```c
restart:
    if (some_system_call() == -1) {
        if (errno == EINTR) goto restart;
        perror("some_system_call");
        exit(1);
    }
```

与其像那样用 `goto`，你也可以在 `sa_flags` 中加入 `SA_RESTART`。例如，如果我们把 `SIGINT` 处理程序的配置改成这样：

```c
    sa.sa_flags = SA_RESTART;
```

那么运行起来就会变成这样：

```text
Enter a string:
Hello^CAhhh! SIGINT!
Er, hello!^CAhhh! SIGINT!
This time fer sure!
You entered: This time fer sure!
```

有些系统调用是可中断的，有些则是可自动重启的。这取决于具体的操作系统。

## 那 `signal()` 呢？

ANSI C 定义了一个名为 `signal()` 的函数，也可以用来捕获信号。但它在可靠性和功能完整性上都不如 `sigaction()`，因此通常不建议使用 `signal()`。

## 让你大受欢迎的常见信号

下面是一份你（多半）可以使用的信号列表：

| 信号 | 说明 |
| --- | --- |
| `SIGABRT` | 进程中止信号（Process abort signal）。 |
| `SIGALRM` | 闹钟信号（Alarm clock）。 |
| `SIGFPE` | 算术运算错误（Erroneous arithmetic operation）。 |
| `SIGHUP` | 挂起信号（Hangup）。 |
| `SIGILL` | 非法指令（Illegal instruction）。 |
| `SIGINT` | 终端中断信号（Terminal interrupt signal）。 |
| `SIGKILL` | 强制终止（无法捕获或忽略）。 |
| `SIGPIPE` | 向无人读取的管道写入数据。 |
| `SIGQUIT` | 终端退出信号（Terminal quit signal）。 |
| `SIGSEGV` | 无效内存引用（段错误）。 |
| `SIGTERM` | 终止信号（Termination signal）。 |
| `SIGUSR1` | 用户自定义信号 1。 |
| `SIGUSR2` | 用户自定义信号 2。 |
| `SIGCHLD` | 子进程已终止或已停止。 |
| `SIGCONT` | 如果进程已停止，则继续执行。 |
| `SIGSTOP` | 停止执行（无法捕获或忽略）。 |
| `SIGTSTP` | 终端停止信号（Terminal stop signal）。 |
| `SIGTTIN` | 后台进程尝试读取终端。 |
| `SIGTTOU` | 后台进程尝试写入终端。 |
| `SIGBUS` | 总线错误（Bus error）。 |
| `SIGPOLL` | 可轮询事件（Pollable event）。 |
| `SIGPROF` | 性能分析计时器到期。 |
| `SIGSYS` | 错误的系统调用。 |
| `SIGTRAP` | 跟踪/断点陷阱（Trace/breakpoint trap）。 |
| `SIGURG` | 套接字上有高带宽（带外）数据可用。 |
| `SIGVTALRM` | 虚拟计时器到期。 |
| `SIGXCPU` | 超出 CPU 时间限制。 |
| `SIGXFSZ` | 超出文件大小限制。 |

每个信号都有各自的默认信号处理程序，其具体行为可以在你本机的 man 手册页中查到。

## 可重入性的恶龙

假设你正忙着操作某个全局或静态数据（姑且叫这个变量 `alvin` 吧），结果突然被信号打断了；要是信号处理函数也去修改 `alvin`，会发生什么？等信号处理函数返回时，`alvin` 已经在你背后被搞乱了！而你的函数对此一无所知！更糟糕的是，大型数据结构在信号处理函数被调用时可能才写入了一半，从而导致数据撕裂（tearing）和极其惨烈的状态错乱。

我们把这类问题称为**可重入性**（reentrancy）问题。

这是什么意思呢？如果允许的话，我就偷个懒，直接引用维基百科关于可重入性的词条[^6]：

> 可重入代码被设计为在同一个函数的多个实例同时调用或紧接着快速调用时，依然安全且可预测。如果一个计算机程序或子例程的多次调用可以安全地在多个处理器上并发运行，或者在单处理器系统上其执行可以被中断并安全地启动一次新的执行（即它可以被“重新进入”），那么它就被称为可重入的。这种中断可能由内部动作（如跳转或调用……）引起，也可能由外部动作（如硬件中断或信号）引起。

下面举一个刻意构造的例子[^7]（以下为部分清单）。`increment()` 函数相对于异步信号而言就是不可重入的。

想象一下，`increment()` 函数正在慢慢地把全局变量 `count` 加一。但等等！如果信号处理函数恰好在这个时候触发，它就会把 `count` 改成一个 `increment()` 完全意想不到的值！然后一切就炸锅了。

（我们稍后会讲 `volatile sig_atomic_t`；现在先把它当成 `int` 就好。）

```c
volatile sig_atomic_t count;

void handler(int sig)
{
    (void)sig;

    count = 123;
}

void increment(void)
{
    int next_count = count + 1;

    printf("Count is %d, next should be %d\n", count, next_count);

    // Sleep to slow down time to demo the problem
    sleep(2);
    count++;

    if (count == next_count)
        puts("Everything is swell!");
    else
        printf("%d != %d! Aaa! ERROR DOES NOT COMPUTE!\n", count,
            next_count);
}
```

你应该记住的要点是：只要你依赖某种共享状态，而信号处理函数也会去动这个共享状态，你就可能会在信号处理上栽跟头。

再来看另一个使用 `strtok()` 的例子[^8]，`strtok()` 可是臭名昭著的不可重入函数。

```c
void handler(int sig)
{
    (void)sig;

    char x[] = "Hello, world!";
    char *token;

    if ((token = strtok(x, " ")) != NULL) do {
        write(1, "In handler: ", 12);
        write(1, token, strlen(token));
        write(1, "\n", 1);
    } while ((token = strtok(NULL, " ")) != NULL);
}

void tokenizer(void)
{
    char s[] = "The quick brown fox jumped over the lazy dogs";
    char *token;

    if ((token = strtok(s, " ")) != NULL) do {
        printf("In main: %s\n", token);
        // Sleep to slow down time to demo the problem
        sleep(1);
    } while ((token = strtok(NULL, " ")) != NULL);

    puts("Done tokenizing");
}
```

假设 `tokenizer()` 函数运行到第 2 秒时，信号处理函数被调用了。`handler()` 对它自己的字符串做了一番分词，并打印出各个词元[^9]。

如果一切顺理成章、井然有序，我们本应看到这样的输出（但实际并不会）：

```text
In main: The
In main: quick
In handler: Hello,
In handler: world!
In main: brown
In main: fox
In main: jumped
In main: over
In main: the
In main: lazy
In main: dogs
Done tokenizing
```

你看，信号发生、被处理，然后 `tokenizer()` 从刚才停下的地方继续往下走——那样多美好，对吧？

可实际上我们看到的（多半）是这样：

```text
In main: The
In main: quick
In handler: Hello,
In handler: world!
Done tokenizing
```

剩下的单词跑哪儿去了？

原来，`strtok()` 在一个静态变量里维护着自己的内部状态。我们的 `tokenizer()` 函数原本指望这个状态保持原样，结果信号处理函数把它给覆盖了，导致 `tokenizer()` 的行为彻底乱了套。

这就是为什么 `strtok()` 是不可重入的（而受其牵连，`tokenizer()` 因此也就成了不可重入函数）。

不过修复起来倒也简单。我们只需要一个没有内部共享状态的可重入版 `strtok()` 就行了。正好标准里提供了一个 `strtok_r()`。用它的时候，状态归我们自己保管，每次调用都把状态传给 `strtok_r()` 去用。于是每一处需要 `strtok_r()` 循环的代码都拥有各自独立的状态，谁也不会踩到谁的脚。

下面是用 `strtok_r()` 改写的 `tokenizer()` 函数代码（`handler()` 里的改法类似）：

```c
    char *lasts;

    if ((token = strtok_r(s, " ", &lasts)) != NULL) do {
        printf("In main: %s\n", token);
        // Sleep to slow down time to demo the problem
        sleep(1);
    } while ((token = strtok_r(NULL, " ", &lasts)) != NULL);
```

看到我们是如何用 `lasts` 来自己跟踪状态的吗？如果你把演示程序里所有的 `strtok()` 都换成 `strtok_r()`，它就能正常工作了，因为 `handler()` 和 `tokenizer()` 用到的所有功能现在都是可重入的。

## 共享全局数据

你不能安全地修改任何共享数据（比如全局变量），但有一个著名的例外：声明为 `volatile sig_atomic_t` 类型的变量。这是一种整数类型，能保存一定范围的数值；C 标准保证它至少能容纳 0 到 127（含边界）。不过实际范围取决于具体系统，以及该类型是否有符号。（你可以查看 `SIG_ATOMIC_MIN` 和 `SIG_ATOMIC_MAX` 来确认你系统上的上下限。）

C 标准的规定非常保守。它基本上认为：在信号处理函数里，除了给 `volatile sig_atomic_t` 类型的变量赋值之外，对全局数据做任何其他事都是在作死。话虽如此，实际情况倒没那么绝对。从该变量读取值大概率也是安全的，但要记住，一旦你对同一个变量既读又写，就肯定会招来竞态条件（race condition），具体取决于还有谁在读写这些值。

另一个例外是从不改变的全局共享数据。如果你在安装信号处理函数之前初始化了一些全局变量，并且之后再也不修改它们的值，那么信号处理函数就可以肆无忌惮地读取它们。它们可以是任何类型。

下面是一个处理 `SIGUSR1` 的例子：它在处理函数中设置一个全局标志位，然后在主循环中检查该标志位，以判断信号处理函数是否被调用过。这就是 `sigusr.c`[^10]：

```c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <errno.h>
#include <signal.h>

volatile sig_atomic_t got_usr1;

void sigusr1_handler(int sig)
{
    got_usr1 = 1;
}

int main(void)
{
    struct sigaction sa = {
        .sa_handler = sigusr1_handler,
        .sa_flags = 0, // or SA_RESTART
    };
    sigemptyset(&sa.sa_mask);

    got_usr1 = 0;

    if (sigaction(SIGUSR1, &sa, NULL) == -1) {
        perror("sigaction");
        exit(1);
    }

    while (!got_usr1) {
        printf("PID %d: working hard...\n", getpid());
        sleep(1);
    }

    printf("Done in by SIGUSR1!\n");

    return 0;
}
```

在一个终端窗口里启动它，然后在另一个窗口里用 `kill -USR1` 结束它。`sigusr` 程序很贴心地把自己的进程 ID 打印了出来，方便你直接传给 `kill`：

```text
$ sigusr
PID 5023: working hard...
PID 5023: working hard...
PID 5023: working hard...
```

接着在另一个窗口中，给它发送 `SIGUSR1` 信号：

```text
$ kill -USR1 5023
```

程序应该就会这样响应：

```text
PID 5023: working hard...
PID 5023: working hard...
Done in by SIGUSR1!
```

（而且即使刚刚才调用了 `sleep()`，响应也应该是即时的——`sleep()` 会被信号打断。）

把代码组织成这样，乍一看可能有点反直觉。难道不应该是信号处理函数自己包办所有处理逻辑，而不是交给别处的代码吗？万一信号发过来的时候，其他代码正忙着干别的、腾不出手来处理它呢？

这确实算是个小缺点，但这样组织代码有一个巨大的好处：跟可重入性问题彻底说拜拜！这可绝对不是什么坏事。

### 异步信号安全

鉴于你可能踩到各种各样的可重入性大坑，你在信号处理函数里调用任何函数，以及修改任何其他函数也可能用到的全局状态时，都必须格外小心。

这些被调用的函数必须是**异步信号安全**（async-signal-safe）的，大体意思就是该函数不会做任何可能引发可重入性问题的事情。

一般来说，如果你做了以下任何一件事，你的函数大概率就不是异步信号安全的：

- 在函数中修改非原子的全局变量。
- 读取非常量且非原子的全局变量。
- 在函数或信号处理函数中使用静态数据。
- 调用任何其他非异步信号安全的函数。

限制确实相当严格。

举个例子，你刚才可能好奇，为什么我前面的信号处理函数示例要用 `write()` 来输出消息，而不用 `printf()`。答案是：POSIX 规定 `write()` 是异步信号安全的（因此在信号处理函数里调用它是安全的），而 `printf()` 不是。

以下是所有异步信号安全、可以在信号处理函数内部安全调用的库函数和系统调用（深吸一口气）：

`_Exit()`、`_exit()`、`abort()`、`accept()`、`access()`、`aio_error()`、`aio_return()`、`aio_suspend()`、`alarm()`、`bind()`、`cfgetispeed()`、`cfgetospeed()`、`cfsetispeed()`、`cfsetospeed()`、`chdir()`、`chmod()`、`chown()`、`clock_gettime()`、`close()`、`connect()`、`creat()`、`dup()`、`dup2()`、`execle()`、`execve()`、`fchmod()`、`fchown()`、`fcntl()`、`fdatasync()`、`fork()`、`fpathconf()`、`fstat()`、`fsync()`、`ftruncate()`、`getegid()`、`geteuid()`、`getgid()`、`getgroups()`、`getpeername()`、`getpgrp()`、`getpid()`、`getppid()`、`getsockname()`、`getsockopt()`、`getuid()`、`kill()`、`link()`、`listen()`、`lseek()`、`lstat()`、`mkdir()`、`mkfifo()`、`open()`、`pathconf()`、`pause()`、`pipe()`、`poll()`、`posix_trace_event()`、`pselect()`、`raise()`、`read()`、`readlink()`、`recv()`、`recvfrom()`、`recvmsg()`、`rename()`、`rmdir()`、`select()`、`sem_post()`、`send()`、`sendmsg()`、`sendto()`、`setgid()`、`setpgid()`、`setsid()`、`setsockopt()`、`setuid()`、`shutdown()`、`sigaction()`、`sigaddset()`、`sigdelset()`、`sigemptyset()`、`sigfillset()`、`sigismember()`、`sleep()`、`signal()`、`sigpause()`、`sigpending()`、`sigprocmask()`、`sigqueue()`、`sigset()`、`sigsuspend()`、`sockatmark()`、`socket()`、`socketpair()`、`stat()`、`symlink()`、`sysconf()`、`tcdrain()`、`tcflow()`、`tcflush()`、`tcgetattr()`、`tcgetpgrp()`、`tcsendbreak()`、`tcsetattr()`、`tcsetpgrp()`、`time()`、`timer_getoverrun()`、`timer_gettime()`、`timer_settime()`、`times()`、`umask()`、`uname()`、`unlink()`、`utime()`、`wait()`、`waitpid()` 以及 `write()`。

当然，你也可以在信号处理函数内部调用你自己编写的函数（只要它们本身是异步信号安全的，并且没有调用任何非异步信号安全的函数）。

在下一章中，我们将探讨几种在信号发出时安全做出响应的常见模式。

## 我一笔带过了哪些内容

几乎全部。信号机制里还有海量的标志位、实时信号、信号与线程的混合使用、信号屏蔽、`longjmp()` 与信号，以及更多内容。紧接着的下一章会介绍一些更深入的知识，但光这一个主题我就足以单独写一整本指南了！

当然，这只是一份“入门”指南，不过为了在最后再尽可能多给你一些参考资料，下面列出了一批包含更多信息的 man 手册页：

处理信号：

- `sigaction()`[^11]
- `sigwait()`[^12]
- `sigwaitinfo()`[^13]
- `sigtimedwait()`[^14]
- `sigsuspend()`[^15]
- `sigpending()`[^16]

发送信号：

- `kill()`[^17]
- `raise()`[^18]
- `sigqueue()`[^19]

集合操作：

- `sigemptyset()`[^20]
- `sigfillset()`[^21]
- `sigaddset()`[^22]
- `sigdelset()`[^23]
- `sigismember()`[^24]

其他：

- `sigprocmask()`[^25]
- `sigaltstack()`[^26]
- `siginterrupt()`[^27]
- `sigsetjmp()`[^28]
- `siglongjmp()`[^29]
- `signal()`[^30]

# 信号（下）

在本指南的这一章中，我们将探讨如何阻塞信号，以及编写信号处理函数而不惹大麻烦的一些最佳实践。不过在此之前，先来看看几个棘手的细节。

## 边界情况

咱们来聊聊一些古怪的事情。

如果你的信号处理函数正在运行，此时又来了一个同种信号，会发生什么？很合理地，默认情况下，第二个信号会被推迟，直到当前信号处理函数执行完毕后再递送[^31]。

好吧，那……如果已经有一个被推迟的信号在排队了，这时又来了第三个信号呢？在这种情况下，这两个待处理的信号会被合并成一个，最终只会递送一次！所以当你收到一个信号时，你能确定的只是：在你的处理函数看到它之前，这个信号被发出过一次或多次。

因此千万别指望靠信号来计数。当你的信号处理函数被调用时，你唯一能确定的就是该信号至少被发出过一次。

好了，回到好玩的内容上来。

## 阻塞信号

你可以阻塞信号，不让它立刻到达。这并不会丢弃信号，只是把它暂时扣留一会儿。如果你阻塞了某个信号，而它恰好在此时到达，什么也不会发生……直到你解除阻塞，它才会立刻递送过来。

你可以使用 `sigprocmask()` 系统调用来实现这一点[^32]。它用于操作每个进程各自的阻塞信号表。

函数原型如下：

```c
#include <signal.h>

int sigprocmask(int how, const sigset_t *restrict set,
                sigset_t *restrict oset);
```

看起来有点凌乱，但其实 `how` 表示“阻塞还是解除阻塞”，`set` 是要操作的信号集合，而 `oset` 用于保存之前的阻塞信号集，方便你以后恢复原状。如果你不关心旧集合，可以把 `oset` 设为 `NULL`。

`how` 参数可以设为以下三个神奇的值：

| `how` | 说明 |
| --- | --- |
| `SIG_BLOCK` | 将 `set` 中的信号添加到当前的阻塞信号列表中。 |
| `SIG_UNBLOCK` | 从当前的阻塞信号列表中移除 `set` 中的信号。 |
| `SIG_SETMASK` | 将当前的阻塞信号列表精确地设置为 `set`。 |

那我们就在这个演示程序 `sigblock.c`[^33] 里试一试吧：

```c
#include <stdio.h>
#include <unistd.h>
#include <signal.h>

int main(void)
{
    sigset_t mask, oldmask;

    // Make a set with SIGINT in it
    sigemptyset(&mask);
    sigaddset(&mask, SIGINT);

    // Block everything in that set
    sigprocmask(SIG_BLOCK, &mask, &oldmask);

    // SIGINT is blocked for now!
    puts("Try to ^C out of here! You can't for 5 seconds!");
    sleep(5);

    // Back to how it was before, presumably without blocking SIGINT
    puts("Ok, now you can.");
    sigprocmask(SIG_SETMASK, &oldmask, NULL);

    puts("If you hit ^C, this won't print.");
}
```

如果你在 `sleep()` 期间按下 `CTRL-C`，你会发现程序并没有被打断。你确实发出了 `SIGINT` 信号，但它们被阻塞了。一旦解除阻塞——也就是在第 22 行调用 `sigprocmask(SIG_SETMASK...` 时——它们就会立刻被递送。

而且因为解除阻塞后我们用的是默认处理程序（即退出进程），所以解除阻塞后程序会立刻退出，最后那句 `puts()` 根本来不及打印。

## 信号处理函数的最佳实践

既然信号处理函数里能干的事情如此有限，程序员们普遍喜欢采用这样一种模式：信号处理函数除了通知主代码“信号发生了”之外，什么也不干，仅此而已。

我们来看一下前面某个例子的变体。注意，**千万别**真的这么写代码。

```c
volatile sig_atomic_t signal_happened;

void handler(int sig)
{
    signal_happened = 1;
}

int main(void)
{
    // ... signal setup ...

    while (!signal_happened) { /* spin */ }

    puts("Signal happened!");
    signal_happened = 0;

    // ... etc. ...
}
```

你肯定不想这么写，因为它在等待信号的时候会一直空转，疯狂消耗 CPU。不过它算是这种通用模式的一个极简骨架。我们只需要把忙等待（spin-wait）去掉就行了。

这意味着我们要让主进程以某种方式休眠，例如：

```c
while (!signal_happened) { sleep(1000000); }
```

这就好多了！假设你没有指定 `SA_RESTART`，那么在信号发出的那一瞬间，`sleep()` 就会以 `EINTR` 失败返回，你就能跳出循环。诚然，它每隔十一天半会醒来检查一次，耗费一点点 CPU，但这点开销我完全可以接受。

而且就像前面看到的那样，这样做最大的好处在于：信号处理函数除了对全局变量执行一次原子写入之外，什么也没干。其他一切都在主程序里干干净净地处理，完全不用担心非原子写入或竞态条件。

可这个程序也太无聊了吧！它什么正事都不干！

如果我们既想让应用程序正常干活，又想同时处理信号呢？哇，别激动。

猜猜怎么着？我们有办法！这里我给出两种方案，你可以按需选用。这两种方案都假设你正在使用 `select()` 或 `poll()` 来处理异步 I/O 事件，并且由它们驱动着整个程序的主循环——或者至少假设你可以把代码改造成这样。

如果你需要温习一下，请参阅《Beej 网络编程指南》[^34]，特别是其中关于 `poll()`[^35] 和 `select()`[^36] 的章节。

### 使用管道

如果你已经在用 `select()` 或 `poll()` 等待事件，这种方法用起来会非常顺手。

基本思路是创建一个管道（pipe）。主进程把管道的读端加入到它交给 `select()` 或 `poll()` 监视的文件描述符集合中。

然后，当信号到达时，信号处理函数往管道里写入一个简单的标识符。紧接着主进程就会从 `select()` 或 `poll()` 返回，你就能查看管道里收到了什么。这个标识符会告诉你刚才触发的是哪个信号。

下面是演示程序 `pipesig.c`[^37] 中的代码片段。它一边等待来自 `stdin` 的文本输入，一边等待管道上到来的信息。（这里我们用 `poll()`，不过 `select()` 也同样适用。）程序还启动了一个后台进程，每隔几秒就向父进程发送一个 `SIGUSR1` 信号。

```c
int pipefd[2];

void handler(int sig)
{
    (void)sig;
    write(pipefd[1], "1", 1);
}
```

信号处理函数就这么点代码！它仅仅是往管道里塞了一个 ASCII 字符 `'1'`。完事。

再来看看主程序是怎么处理的（正文里的代码经过了简化——请查看完整源码了解全部细节）：

```c
struct pollfd pollfds[2] = {
    { .fd=0, .events=POLLIN },
    { .fd=pipefd[0], .events=POLLIN },
};

st = poll(pollfds, 2, 0);

// ...

if ((pollfds[0].revents & POLLIN)) {
    if (fgets(line, sizeof line, stdin) == NULL) return;

    int len = strlen(line);
    if (line[len-1] == '\n') line[len-1] = '\0';

    if (strcmp(line, "quit") == 0) return;

    printf("You entered: \"%s\"\n", line);
}

else if ((pollfds[1].revents & POLLIN)) {
    char sigdata[1024];

    int count = read(pipefd[0], sigdata, sizeof sigdata);

    for (int i = 0; i < count; i++)
        if (sigdata[i] == '1')
            printf("SIGUSR1 occurred\n");
}
```

在这里，我们设置了 `pollfds` 数组，同时监视文件描述符 `0`（标准输入，通常是键盘）和文件描述符 `pipefd[0]`（管道的读端）。

如果从 `stdin` 收到输入，我们就把它打印出来；如果从管道收到数据，我们就检查标识符并打印出发生了什么。（很明显，如果在我醒来处理 `poll()` 之前发生了超过 1024 次信号，这段代码就会出点问题，不过修复这个问题就留给你和你的高性能计算环境当练习吧。）

下面是一次示例运行的输出：

```text
Enter lines of text, or "quit" to quit.
hi
You entered: "hi"
SIGUSR1 occurred
This is a long lSIGUSR1 occurred
ine of text
You entered: "This is a long line of text"
SIGUSR1 occurred
quit
Quitting, sending SIGTERM to child
```

非常直白明了。没错，信号处理函数里确实调用了 `write()`，而且用到了一个非原子的全局管道描述符，但我们只在程序一开始、安装信号处理函数之前设置过这个管道描述符，之后再也没改过它。因此，安全性是有保障的。

### 使用 `pselect()`

如果你本来就在用 `select()`，那这可能是一种比管道更清爽的通知进程信号发生的方法。

某位聪明的 Unix 黑客曾这样想过：要是有个版本的 `select()`，除了正常监视所有文件描述符之外，还能在特定集合里的某个信号被发出时被唤醒，那该多好？

于是他们就造出了这么一个函数。

```c
#include <sys/select.h>

int pselect(int nfds,
            fd_set *restrict readfds,
            fd_set *restrict writefds,
            fd_set *restrict errorfds,
            const struct timespec *restrict timeout,
            const sigset_t *restrict sigmask);
```

长得跟 `select()` 很像，对吧？仅有的两点区别是：

- 超时参数是 `struct timespec`，而不是 `struct timeval`。
- 最后一个参数多了一个 `sigmask`。

在演示中，我们把 `timeout` 留为 `NULL`，让它永不超时，但你完全可以根据需要加上超时时间。

而 `sigmask` 应该保存一组在 `pselect()` 调用期间**要被阻塞**的信号……其中**不应包含**你正准备处理的那个信号！

听起来好像有点绕口。我们来看看主进程的整体步骤：

1. 安装信号处理函数，比如针对 `SIGUSR1`。
2. 用 `sigprocmask()` 阻塞 `SIGUSR1`。
3. 调用 `pselect()`，传入一个**不包含** `SIGUSR1` 的 `sigmask`。
4. 当 `pselect()` 返回时，检查它是不是因为收到信号而返回的。

既然 `SIGUSR1` 被阻塞了，那它怎么还能穿过去呢？这就是施展魔法的地方了。

`pselect()` 会拿你传给它的 `sigmask`，把进程的信号掩码临时替换成它。假设你传进去的是一个空集合，那么此时就没有任何信号被阻塞，所有信号都能顺利通过。所以在你身处 `pselect()` 调用期间，`SIGUSR1` 是没有被阻塞的，它可以正常工作。

接着（另一半魔法来了），在信号到来并处理完之后，`pselect()` 会把进程的信号掩码恢复成调用之前的样子。

这一切的实际效果就是：你的进程在**任何其他地方**都把 `SIGUSR1` 阻塞掉了，唯独在调用 `pselect()` 期间放行！这让你对何时处理信号、该怎么处理拥有了集中式的掌控。

`pselect()` 的伪代码大致长这样：

```c
pselect(readset, timeout, sigmask):
    sigprocmask(SIG_SETMASK, sigmask, oldmask);
    select(readset, timeout)
    sigprocmask(SIG_SETMASK, oldmask, NULL);
```

关键特性在于：由于这是一个系统调用，从我们的视角来看，这一整套动作都是**原子**完成的。在用户空间里，我们是不可能写出没有竞态条件的等价代码的。

让我们看看示例 `pselect.c`[^38]，它的功能和上面的 `poll()` 示例完全一样，只不过改用了 `pselect()`。这是信号处理函数：

```c
volatile sig_atomic_t sigusr1_happened;

void handler(int sig)
{
    sigusr1_happened = 1;
}
```

同样简短利落。我们只是设置了一个全局原子标志位，表示信号发生了。再看看主代码块（同样为简洁起见有所删节）：

```c
sigset_t mask, oldmask;
sigemptyset(&mask);
sigaddset(&mask, SIGUSR1);
sigprocmask(SIG_BLOCK, &mask, &oldmask);

// ...

FD_ZERO(&readfds);
FD_SET(0, &readfds);
st = pselect(1, &readfds, NULL, NULL, NULL, &oldmask);

if (st == -1 && errno == EINTR) {
    if (sigusr1_happened) {
        sigusr1_happened = 0;
        printf("SIGUSR1 occurred\n");
    }

} else if (st > 0 && FD_ISSET(0, &readfds)) {
    if (fgets(line, sizeof line, stdin) == NULL)
        return;

    int len = strlen(line);
    if (line[len-1] == '\n') line[len-1] = '\0';

    if (strcmp(line, "quit") == 0)
        return;

    printf("You entered: \"%s\"\n", line);
}
```

这里有几点值得拆解一下：

- 我们构造了一个包含 `SIGUSR1` 的新掩码，并阻塞了该信号。
- 我们保留了旧掩码（在这个例子里是一个空集合），并将它作为 `pselect()` 期间要阻塞的信号集传入。
- 我们把文件描述符 `0`（`stdin`）加入 `readfds`，这样如果我们输入了内容，`pselect()` 就会返回。
- 我们调用 `pselect()`。
- 如果它返回 `-1` 且 `errno` 为 `EINTR`，说明 `pselect()` 是被信号打断的！于是我们检查全局变量，看看是不是我们等待的那个信号。
- 如果它返回正数（返回 `0` 表示超时），说明一定是某个文件描述符就绪了。我们检查它是不是文件描述符 `0`（`stdin`），如果是，就用 `fgets()` 读取数据。

就这样，我们再一次把信号处理逻辑放回了主循环里，一切尽在掌控，完全不必去应付恼人的并发问题。

那个 `oldmask` 的用法看起来挺怪的。通过这种方式，我们实际上是在告诉 `pselect()`：我们只想在 `SIGUSR1` 到达时被通知，而不想被其他原本就阻塞的信号打扰。我们继续阻塞在添加 `SIGUSR1` 之前就已经被阻塞的所有信号。（当然，在这个例子里之前没有任何信号被阻塞，所以 `oldmask` 是个空集合。）

## 小结

这就是全部内容了——我们用来妥善处理 POSIX 信号的一些奇思妙招。核心要点在于：你可以捕获处理各种各样的信号，也可以阻塞它们的递送；此外，在信号处理函数中，只有原子类型的全局变量才能安全修改——只要某个全局变量在信号处理程序生效期间会在任何地方被写入，它就必须是原子的。

另外，如果你想妥善处理信号（而不只是忽略它们），真正应该做的是把处理工作放到主循环里。你可以借助管道或 `pselect()` 来做到这一点。

安全编码，小心恶龙出没！

# 管道

没有任何一种进程间通信（IPC）形式比管道更简单了。在每一种 Unix 变体上都有实现，`pipe()` 和 `fork()` 共同构成了“ `ls | more` ”中那个“ `|` ”背后的功能。用它们做些酷炫的事情固然略显捉襟见肘，但用来学习基本的 IPC 方法却再合适不过。

既然它们如此简单到令人发指，我就不在上面多费口舌了。我们直接看几个例子和相关用法就行。

## “这些管道很干净！”

等等！别急着往前冲。到这里我可能需要先定义一下什么是“文件描述符（file descriptor）”。让我这么说吧：你知道 `stdio.h` 里的“ `FILE*` ”，对吧？你也知道那些好用的函数，比如 `fopen()`、`fclose()`、`fwrite()` 等等？其实，那些都是高层函数，它们底层是用**文件描述符**实现的，而文件描述符使用的是 `open()`、`creat()`、`close()` 和 `write()` 这类系统调用。文件描述符其实就是整数（`int`），类似于 `stdio.h` 中的 `FILE*`。

例如，`stdin` 是文件描述符“0”，`stdout` 是“1”，`stderr` 是“2”。同样，你用 `fopen()` 打开的任何文件也都会拥有自己的文件描述符，只不过这个细节对你隐藏了起来。（你可以使用 `stdio.h` 中的 `fileno()` 宏从 `FILE*` 中取出这个文件描述符。）

![管道的结构。](images/bgipc/fig_5_1.png)

基本上，调用 `pipe()` 函数会返回一对文件描述符。其中一个描述符连接到管道的写端，另一个连接到读端。任何写入管道的数据，都可以按写入的顺序从另一端读出。在许多系统上，如果你往管道里写入大约 10K 数据而不从中读取任何内容，管道就会被填满。

作为一个毫无用处的示例[^39]，下面这个程序会创建一个管道，向其中写入数据，然后再从中读出。

```c
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <unistd.h>

int main(void)
{
    int pfds[2];
    char buf[30];

    if (pipe(pfds) == -1) {
        perror("pipe");
        exit(1);
    }

    printf("writing to file descriptor #%d\n", pfds[1]);
    write(pfds[1], "test", 5);
    printf("reading from file descriptor #%d\n", pfds[0]);
    read(pfds[0], buf, 5);
    printf("read \"%s\"\n", buf);

    return 0;
}
```

如你所见，`pipe()` 接受一个包含两个 `int` 的数组作为参数。假设没有出错，它会将两个文件描述符连接起来并通过该数组返回。数组的第一个元素是管道的读端，第二个元素是写端。

## `fork()` 与 `pipe()`——你拥有了力量！

从上面的例子来看，实在很难看出这东西到底有什么用。好吧，既然这是一篇关于 IPC 的文档，那我们就把 `fork()` 掺和进来，看看会发生什么。假装你是一名顶尖的联邦特工，奉命让一个子进程把单词“test”发送给父进程。听起来确实不太光鲜，但可从来没人说过计算机科学会像《X 档案》那样刺激，穆德（Mulder）。

首先，我们让父进程创建一个管道。其次，我们调用 `fork()`。`fork()` 的手册页告诉我们，子进程会收到父进程所有文件描述符的一份副本，其中当然也包括管道的文件描述符副本。**于是乎**，子进程就可以往管道的写端发送东西，而父进程则从读端把它取出来。就像这样[^40]：

```c
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <sys/types.h>
#include <unistd.h>

int main(void)
{
    int pfds[2];
    char buf[30];

    pipe(pfds);

    if (!fork()) {
        printf(" CHILD: writing to the pipe\n");
        write(pfds[1], "test", 5);
        printf(" CHILD: exiting\n");
        exit(0);
    } else {
        printf("PARENT: reading from pipe\n");
        read(pfds[0], buf, 5);
        printf("PARENT: read \"%s\"\n", buf);
        wait(NULL);
    }

    return 0;
}
```

请注意，你自己的程序应该比我这里多做很多错误检查。我偶尔省略它们只是为了让代码保持清晰。

总之，这个例子和前一个差不多，只不过这次我们 `fork()` 出了一个新进程，让它向管道写入数据，而父进程从中读取。运行结果的输出大概会像下面这样：

```text
PARENT: reading from pipe
 CHILD: writing to the pipe
 CHILD: exiting
PARENT: read "test"
```

在这个例子里，父进程在子进程写入之前就尝试从管道读取数据。当这种情况发生时，我们说父进程会**阻塞**（block），或者说进入休眠，直到有数据到达可供读取为止。看来是父进程先尝试读取、随后进入休眠，子进程写入数据并退出，接着父进程被唤醒并读出了数据。

万岁！！你刚刚完成了一次进程间通信！简单得简直令人发指，对吧？我敢打赌你现在还在想 `pipe()` 似乎也没多少用处——好吧，你说得大概没错。其他形式的 IPC 通常更有用，也往往更酷炫。

## 探寻我们所熟知的管道

为了让你觉得管道其实还算是种通情达理的玩意儿，我来举一个在更熟悉的场景下使用 `pipe()` 的例子。挑战来了：用 C 语言实现“ `ls | wc -l` ”。

这需要用到另外两个你可能从未听说过的函数：`exec()` 和 `dup()`。`exec()` 函数族会用传给 `exec()` 的程序替换当前正在运行的进程；我们将用它来运行 `ls` 和 `wc -l`。`dup()` 接受一个已打开的文件描述符，并制作它的一个克隆（副本）。我们正是用它把 `ls` 的标准输出连接到 `wc` 的标准输入。你看，`ls` 的标准输出流进管道，而 `wc` 的标准输入从管道流出。管道恰好严丝合缝地卡在正中间！

废话不多说，代码如下[^41]：

```c
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main(void)
{
    int pfds[2];

    pipe(pfds);

    if (!fork()) {
        close(1);       /* close normal stdout */
        dup(pfds[1]);   /* make stdout same as pfds[1] */
        close(pfds[0]); /* we don't need this */
        execlp("ls", "ls", NULL);
    } else {
        close(0);       /* close normal stdin */
        dup(pfds[0]);   /* make stdin same as pfds[0] */
        close(pfds[1]); /* we don't need this */
        execlp("wc", "wc", "-l", NULL);
    }

    return 0;
}
```

我还要就 `close()` / `dup()` 这个组合多说一句，因为它看起来实在有点怪异。`close(1)` 释放了文件描述符 1（标准输出）。`dup(pfds[1])` 会把管道写端复制一份，放进当前第一个可用的文件描述符中——既然我们刚刚关闭了 1，那它就正好是“1”。这样一来，`ls` 写往标准输出（文件描述符 1）的任何内容，实际上都会进入 `pfds[1]`（管道的写端）。`wc` 那一段代码的原理完全一样，只不过方向相反。

## 小结

对于这么简单的一个主题，实在没什么好总结的——事实上，几乎完全没有。管道最出色的用途大概就是你最习惯的那个：把一个命令的标准输出送给另一个命令的标准输入。至于其他用途，它局限性太大，通常会有其他更合适的 IPC 技术。

# 命名管道（FIFO）

FIFO（“First In, First Out”，先进先出，读作“Fy-Foh”）有时也被称为**命名管道**（named pipe）。也就是说，它就像普通管道一样，只不过它有名字！在这里，这个名字指的是磁盘上的一个文件，多个进程都可以 `open()` 它，并对其进行读写。

FIFO 的这一特性，正是为了绕过普通管道的一个短板：你无法拿到一个由无关进程创建的普通管道的某一端。你看，如果我分别运行同一个程序的两份独立实例，哪怕它们俩使劲调用 `pipe()`，也依然没法互相说话。（因为你必须先 `pipe()`，再 `fork()`，才能得到一个能通过该管道与父进程通信的子进程。）但有了 FIFO，每个互不相关的进程只需简单地 `open()` 这个管道，就能通过它传输数据了。

## 一个新的 FIFO 诞生了

既然 FIFO 实际上是磁盘上的一个文件，你就得整点花里胡哨的操作来创建它。其实也不难，只要用正确的参数调用 `mkfifo()` 就行。下面是一个创建 FIFO 的 `mkfifo()` 调用：

```c
mkfifo("myfifo", 0644);
```

在上面的例子中，这个 FIFO 文件的名字叫“ `myfifo` ”。第二个参数设置该文件的访问权限（八进制 `644`，即 `rw-r--r--`），也可以通过把 `sys/stat.h` 中的宏按位或（OR）起来来指定。这个权限和你在 `chmod` 命令里设置的权限完全一样。

（顺带一提：你也可以在命令行里用 Unix 的 `mkfifo` 命令来创建一个 FIFO。）

### 历史注记：`mknod`

最初创建 FIFO 的方式是使用 `mknod()`，但这种方法已经被弃用了。目前来说，下面这两个调用是等价的：

```c
mknod("myfifo", S_IFIFO | 0644, 0);    // old way
mkfifo("myfifo", 0644);                // new way
```

使用 `mknod()` 调用时，你以前得多费点劲：在第二个参数里指定创建模式（额外按位或上 `S_IFIFO`），并在最后一个参数里传入一个设备号。创建 FIFO 时最后一个参数会被忽略，所以你往里填什么都行。

不过，只要你的系统支持，就应该使用 `mkfifo()` 来创建 FIFO。

## 生产者与消费者

FIFO 一旦创建好，进程就可以启动并使用标准的 `open()` 系统调用以读或写方式打开它。

既然肚子里装点代码会更容易理解这个过程，我就先给出两个通过 FIFO 传输数据的程序。一个是 `speak.c`，负责往 FIFO 里发送数据；另一个叫 `tick.c`（蜱虫），因为它负责把数据从 FIFO 里吸出来。

这是 `speak.c`[^42]：

```c
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <string.h>
#include <fcntl.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <unistd.h>

#define FIFO_NAME "american_maid"

int main(void)
{
    char s[300];
    int num, fd;

    mkfifo(FIFO_NAME, 0644);

    printf("waiting for readers...\n");
    fd = open(FIFO_NAME, O_WRONLY);
    printf("got a reader--type some stuff\n");

    while (gets(s), !feof(stdin)) {
        if ((num = write(fd, s, strlen(s))) == -1)
            perror("write");
        else
            printf("speak: wrote %d bytes\n", num);
    }

    return 0;
}
```

`speak` 所做的事是先创建 FIFO，然后尝试 `open()` 它。此时会发生什么呢？这个 `open()` 调用会**阻塞**，直到有另一个进程以读取方式打开管道的另一端为止。（有办法绕过这一点——请看下面的 `O_NDELAY`。）那个另一端的进程就是 `tick.c`[^43]，如下所示：

```c
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <string.h>
#include <fcntl.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <unistd.h>

#define FIFO_NAME "american_maid"

int main(void)
{
    char s[300];
    int num, fd;

    mkfifo(FIFO_NAME, 0644);

    printf("waiting for writers...\n");
    fd = open(FIFO_NAME, O_RDONLY);
    printf("got a writer\n");

    do {
        if ((num = read(fd, s, 300)) == -1)
            perror("read");
        else {
            s[num] = '\0';
            printf("tick: read %d bytes: \"%s\"\n", num, s);
        }
    } while (num > 0);

    return 0;
}
```

和 `speak.c` 一样，如果没有人往 FIFO 里写数据，`tick` 也会在 `open()` 处阻塞。一旦有人以写入方式打开了这个 FIFO，`tick` 就会立刻活过来。

试试看！启动 `speak`，它会一直阻塞，直到你在另一个窗口里启动 `tick`。（反过来，如果你先启动 `tick`，它也会一直阻塞，直到你在另一个窗口里启动 `speak`。）在 `speak` 窗口里尽情打字吧，`tick` 会把它们统统吸进去。

现在，中断退出 `speak`。注意看发生了什么：`tick` 中的 `read()` 返回了 0，表示文件结束（EOF）。通过这种方式，读端就能知道所有写端都已关闭了与该 FIFO 的连接。“什么？”你问道，“同一个管道还能有多个写端？”当然！这可是非常实用的特性。也许我稍后会在这份文档里展示如何利用这一点。

不过现在，我们先通过看看另一种情况来收尾：如果 `speak` 还在运行，而你中断退出了 `tick`，会发生什么？“Broken Pipe”！这是什么意思呢？嗯，实际情况是：当一个 FIFO 的所有读端都关闭了，而写端仍然打开着时，写端在下一次尝试 `write()` 时会收到 `SIGPIPE` 信号。这个信号的默认处理函数会打印“Broken Pipe”并退出。当然，你可以通过 `signal()` 调用捕获 `SIGPIPE`，从而更优雅地处理这种情况。

最后，如果你有多个读端会发生什么？嗯，奇怪的事情就会发生。有时候其中一个读端会拿到所有数据，有时候数据会在各个读端之间交替分配。说到底，你干嘛非要弄多个读端呢？

## `O_NDELAY`！我势不可挡！

前面我提到过，如果没有对应的读端或写端，你可以绕过阻塞式的 `open()` 调用。做法就是在调用 `open()` 时，在模式参数中设置 `O_NDELAY` 标志：

```c
fd = open(FIFO_NAME, O_WRONLY | O_NDELAY);
```

这样一来，如果没有任何进程以读取方式打开该文件，`open()` 就会直接返回 `-1`。

同样，你也可以用 `O_NDELAY` 标志打开读端进程，但效果有所不同：如果管道里没有数据，所有对管道的 `read()` 尝试都会直接返回读取了 0 字节。（也就是说，`read()` 不再阻塞等待管道中出现数据。）请注意，此时你将无法分辨 `read()` 返回 `0` 是因为管道里没有数据，还是因为写端已经退出了。这就是掌握力量的代价，不过我的建议是：只要可能，尽量还是坚持使用阻塞模式。

## 数据交错

如果你有多个写端同时往管道里倒数据，会发生什么？数据会交错混杂在一起吗？

可能会！这取决于你单次调用 `write()` 往里倒了多少数据。只要单次 `write()` 不超过 `PIPE_BUF` 字节，它就是原子的[^44]。这很好！

话虽如此，并没有什么规定要求对应的 `read()` 调用必须把每一块数据单独读出来。我们可能会遇到这样的情况：

```text
write "Foo"
write "bar"
```

然后一次读取给了我们：

```text
read "Foobar"
```

或者读取的数据不够长（短读）！

```text
read "Foob"
read "ar"
```

因此，即便你拥有原子写，在读端你仍然需要一些额外的结构，以确保从另一头拿到正确的数据。有时可以通过在数据前面加上长度前缀，或者使用定长消息来实现。

无论如何，你都必须确认自己已经读到了完整的一条消息，否则就得继续调用 `read()`，直到读完整为止。

## 结语

管道的名字就明晃晃地躺在磁盘上，确实方便多了，不是吗？互不相关的进程也能通过管道通信了！（如果你用普通管道用得够久，就会发现自己多么渴望拥有这项能力。）不过即便如此，管道的功能可能依然不太符合你应用程序的需求。如果你的系统支持消息队列，也许消息队列会更合你的胃口。

# 文件锁

文件锁为协调文件访问提供了一种非常简单却极其有用的机制。在开始铺陈细节之前，先让我给你透露几个文件锁的秘密：

锁机制有两种类型：强制锁（mandatory）和建议锁（advisory）。强制锁系统会真正阻止对文件的 `read()` 和 `write()` 操作。有好几种 Unix 系统都支持它。尽管如此，我在整篇文档中都会忽略强制锁，而是专门只讲建议锁。在建议锁系统中，即使文件被加了锁，进程依然可以读写它。没用吗？倒也不完全是，因为进程可以在读写之前先检查是否存在锁。你看，这是一种**协作式**（cooperative）的加锁系统。对于几乎所有需要文件锁的场景来说，这都已经绰绰有余了。

既然把话挑明了，从现在起，在这篇文档中凡是我提到“锁”，指的都是建议锁。就这么定了。

现在，让我把锁的概念再细分一点。锁（建议锁！）分为两种类型：读锁（read lock）和写锁（write lock）（也分别称为共享锁和排他锁）。读锁的工作方式是它们彼此之间互不干扰。例如，多个进程可以同时对同一个文件加读锁。然而，一旦某个进程对文件持有了写锁，在它释放之前，其他任何进程都无法激活读锁或写锁。一个简单好记的理解方式是：同一时间可以有多个读者，但同一时间只能有一个写者。

开始前的最后一件事：在 Unix 系统中给文件加锁的方法有很多。System V 喜欢 `lockf()`，我个人觉得它烂透了。好一点的系统支持 `flock()`，对锁的控制更好一些，但某些方面还是有所欠缺。为了可移植性和完整性，我将讲解如何使用 `fcntl()` 给文件加锁。不过，如果更高级的 `flock()` 风格函数能满足你的需求，我也鼓励你使用它们；我只是想以可移植的方式，向你展示你指尖所能掌控的全部威力。（如果你的 System V Unix 不支持偏向 POSIX 风格的 `fcntl()`，你就得对照着你的 `lockf()` 手册页来融会贯通下面的内容了。）

## 加锁

`fcntl()` 函数几乎能干这星球上的任何事，但我们这里只用它来做文件锁。加锁的步骤包括：填写一个 `struct flock`（声明在 `fcntl.h` 中）来描述所需的锁类型，以匹配的模式 `open()` 该文件，然后用恰当的参数调用 `fcntl()`，**像这样**：

```c
struct flock fl = {
    .l_type   = F_WRLCK,  /* F_RDLCK, F_WRLCK, F_UNLCK        */
    .l_whence = SEEK_SET, /* SEEK_SET, SEEK_CUR, SEEK_END     */
    .l_start  = 0,        /* Offset from l_whence             */
    .l_len    = 0,        /* length, 0 = to EOF               */
    // .l_pid             /* PID holding lock; F_RDLCK only */
};
int fd;

fd = open("filename", O_WRONLY);

fcntl(fd, F_SETLKW, &fl);  /* F_GETLK, F_SETLK, F_SETLKW */
```

刚才发生了什么？让我们先从 `struct flock` 说起，因为里面的字段用于**描述**即将执行的加锁动作。以下是各字段的定义：

| 字段 | 说明 |
| --- | --- |
| `l_type` | 用来指明你要设置的锁类型。分别是 `F_RDLCK`、`F_WRLCK` 或 `F_UNLCK`，依次对应设置读锁、设置写锁或清除锁。 |
| `l_whence` | 决定 `l_start` 字段从哪里开始计算（就像是偏移量的偏移量）。可以是 `SEEK_SET`、`SEEK_CUR` 或 `SEEK_END`，分别表示文件开头、当前文件位置或文件末尾。 |
| `l_start` | 锁的起始字节偏移量，相对于 `l_whence`。 |
| `l_len` | 锁定区域的字节长度（从相对于 `l_whence` 的 `l_start` 开始计算）。 |
| `l_pid` | 持有该锁的进程 ID。在使用 `F_RDLCK` 命令时由内核填写。 |

在我们的例子中，我们告诉它创建一个类型为 `F_WRLCK`（写锁）的锁，起始位置相对于 `SEEK_SET`（文件开头），偏移量为 `0`，长度为 `0`（零值表示“一直锁到文件末尾”），PID 设为 `getpid()`。

下一步是 `open()` 文件，因为 `flock()` 需要被锁定文件的文件描述符。注意，打开文件时，你必须以与锁中指定的相同**模式**打开它，如下表所示。如果你为某种锁类型选错了打开模式，`fcntl()` 会返回 `-1`，并将 `errno` 设为 `EBADF`。

| `.l_type` | 模式 |
| --- | --- |
| `F_RDLCK` | `O_RDONLY` 或 `O_RDWR` |
| `F_WRLCK` | `O_WRONLY` 或 `O_RDWR` |

最后，调用 `fcntl()` 来真正地设置、清除或获取锁。你看，`fcntl()` 的第二个参数（即 `cmd`）会告诉它该如何处理通过 `struct flock` 传进去的数据。下表总结了每个 `fcntl()` 的 `cmd` 所做的事情：

| `cmd` | 说明 |
| --- | --- |
| `F_SETLKW` | 这个参数告诉 `fcntl()` 尝试获取 `struct flock` 结构体中请求的锁。如果无法获取该锁（因为别的进程已经锁住了），`fcntl()` 会等待（阻塞），直到锁被清除，然后自己加上锁。这是一个非常实用的命令，我一直都在用它。 |
| `F_SETLK` | 这个功能几乎和 `F_SETLKW` 一模一样。唯一的区别是，如果无法获取锁，它不会等待，而是立即返回 `-1`。把 `struct flock` 中的 `l_type` 字段设为 `F_UNLCK`，就可以用这个命令来清除锁。 |
| `F_GETLK` | 如果你只想检查是否存在锁，而不想真的加锁，就可以用这个命令。它会遍历所有文件锁，直到找到一个与你在 `struct flock` 中指定的锁相冲突的锁，然后把那个冲突锁的信息复制到结构体中返回给你。如果找不到冲突的锁，`fcntl()` 会把你传入的结构体原样返回，只不过把其中的 `l_type` 字段改为 `F_UNLCK`。 |

在上面那个例子中，我们以 `F_SETLKW` 为参数调用了 `fcntl()`，所以它会一直阻塞到能够加锁为止，然后加上锁并继续往下执行。

## 解锁

呼！折腾完上面那一堆加锁的东西，终于轮到简单的部分了：解锁！说实话，相比之下这简直是小菜一碟。我直接复用第一个例子，在末尾加上解锁代码：

```c
struct flock fl = {
    .l_type   = F_WRLCK,  /* F_RDLCK, F_WRLCK, F_UNLCK        */
    .l_whence = SEEK_SET, /* SEEK_SET, SEEK_CUR, SEEK_END     */
    .l_start  = 0,        /* Offset from l_whence             */
    .l_len    = 0,        /* length, 0 = to EOF               */
    // .l_pid             /* PID holding lock; F_RDLCK only */
};
int fd;

fd = open("filename", O_WRONLY);  /* get the file descriptor */
fcntl(fd, F_SETLKW, &fl);  /* set the lock, waiting if necessary */
.
.
.
fl.l_type = F_UNLCK;  /* tell it to unlock the region */
fcntl(fd, F_SETLK, &fl); /* set the region to unlocked */
```

我把原来的加锁代码留在了上面以形成鲜明对比，但你一眼就能看出来，我只是把 `l_type` 字段改成了 `F_UNLCK`（其余字段完全不动！），然后以 `F_SETLK` 为命令调用了 `fcntl()`。简单吧！

## 演示程序

这里我提供一个演示程序 `lockdemo.c`，它会等待用户按下回车键，然后锁住它自己的源代码文件，接着再等待一次回车，然后解锁。通过在两个（或更多）窗口中运行这个程序，你可以直观地看到多个程序在等待锁时是如何交互的。

基本用法是这样的：如果你不带任何命令行参数运行 `lockdemo`，它会尝试对自己的源代码（`lockdemo.c`）获取一个写锁（`F_WRLCK`）。如果你在启动时传入了任意命令行参数，它就会尝试获取一个读锁（`F_RDLCK`）。

这是源代码[^45]：

```c
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <fcntl.h>
#include <unistd.h>

int main(int argc, char *argv[])
{
    struct flock fl = {
        .l_type = F_WRLCK,
        .l_whence = SEEK_SET,
        .l_start = 0,
        .l_len = 0,
    };
    int fd;

    if (argc > 1)
        fl.l_type = F_RDLCK;

    if ((fd = open("lockdemo.c", O_RDWR)) == -1) {
        perror("open");
        exit(1);
    }

    printf("Press <RETURN> to try to get lock: ");
    getchar();
    printf("Trying to get lock...");

    if (fcntl(fd, F_SETLKW, &fl) == -1) {
        perror("fcntl");
        exit(1);
    }

    printf("got lock\n");
    printf("Press <RETURN> to release lock: ");
    getchar();

    fl.l_type = F_UNLCK;  /* set to unlock same region */

    if (fcntl(fd, F_SETLK, &fl) == -1) {
        perror("fcntl");
        exit(1);
    }

    printf("Unlocked.\n");

    close(fd);

    return 0;
}
```

把这小家伙编译出来，在几个窗口里折腾着玩玩看。注意，当一个 `lockdemo` 持有读锁时，该程序的其他实例都能毫无障碍地拿到各自的读锁。只有当某个进程拿到了写锁时，其他进程才什么锁都拿不到。

另一件值得注意的事是：如果文件的同一区域上存在任何读锁，你就无法获取写锁。等待获取写锁的进程必须一直等到所有读锁都被清除才行。由此带来的一个后果是：你可以源源不断地往上叠加读锁（因为读锁不会阻止其他进程获取读锁），从而让等待写锁的进程一直傻等在那里直到饿死（starve）。没有任何规则会阻止你在有进程等待写锁时继续添加新的读锁。你必须多加小心。

不过在实际应用中，你多半还是用写锁来保证更新文件那一小段时间内的独占访问；就我见过的而言，这是文件锁最常见的用法。而且我可是全见识过……好吧，我见过一个……一个小型的……一张图片——好吧，我听说过它们。

## 小结

锁太棒了。不过有时候，在生产者-消费者场景下，你可能需要对进程进行更精细的控制。哪怕单单为了这个原因，如果你的系统支持 System V 信号量（或者 POSIX 信号量，二者并不完全相同），你也应该去看看关于信号量的章节。它们提供了比文件锁更广泛、且功能至少同样强大的替代方案。

# POSIX 消息队列

想当年，我们只有 System V 消息队列可用，不过 POSIX[^46] 那帮友善的家伙把这些东西做了某种程度的标准化，让我们可以更具可移植性地使用它们。

于是，在辉煌的 %YEAR% 年的今天，我们齐聚于此，很快就会见证这座完全运转的战斗空间站的毁灭性力量。［**达斯·维达的呼吸声**］。

抱歉，刚才跑题上头了。我们刚才说到哪儿来着？

## 什么是消息队列？

总的来说，我们希望能够把**消息**（任意字节块）发送到**某个地方**，然后让其他进程来接收这些消息。

而且我们可能还希望它们按某种顺序排列，比如像前面讲过的 FIFO 那样**先进先出**（first-in-first-out）。

幸运的是，队列（queue）正是一种 FIFO 数据结构；同样幸运的是，我们正好有一条想发送的消息（message）。消息。队列。消息队列！

于是，我们会在队列的一端有一个（或多个）**发送者**往里倒消息，而在队列的另一端有一个（或多个）**接收者**从中读取消息。

## 为什么要使用它？

相比普通的 FIFO，消息队列有几个优势。其一是如果有大量发送者同时尝试发送，消息不会被拆散（交错混杂）。（在 FIFO 中发送较大消息时就有可能出现这种情况。）

其二是我们可以为这些消息赋予**优先级**（priority level），从而控制它们的投递顺序。

最后，与 FIFO 一样，进程可以随时加入或离开这些队列。新进程只需通过一个事先约定好的、众所周知的名称打开队列即可。稍后我们会详谈这一点。

## 优先级

每当你向队列发送一条消息时，都会附带一个**优先级**（priority），（大致）表明它应该以多快的速度被投递。优先级就是一个无符号整数，其中 `0` 是最低优先级，而由 `MQ_PRIO_MAX` 表示的某个较大整数则是最高优先级。

规范除了定义这个依赖系统的宏之外，并没有明确规定最高级别是多少。Linux 手册页建议将优先级保持在 0 到 31（含）之间，以尽可能保持可移植性。

话说回来，如果你真的需要超过 32 个优先级……老实说，你到底在造什么东西啊？

**总之**，当你接收消息时，你会拿到以最高优先级发送的那一条（即使它比其他低优先级的消息发得更晚）。如果最高优先级出现平局，这些消息就会决一死战。

不，才不是那样。如果优先级相同，平局的消息会按照它们发送的顺序出队（FIFO）。

## 标识队列

消息队列是通过**名称**来标识的，它是一个应当以斜杠（`/`）开头且不再包含其他斜杠的字符串。（如果你违反了这些规则，事情就会变得全是“由实现定义”的。）

举个例子，这里有一个队列名：`/waco_kid`。听起来可真带劲。所有想要使用这个队列的程序都必须事先知道这个名字，才能打开它。

## 基本用法

### 打开队列

发送端和接收端一开始都得做同一件事：打开（连接到）消息队列。这是通过 `mq_open()` 系统调用完成的。（在这里你会看到所有这些调用都需要用到的 `mqueue.h` 头文件。）

队列也是通过这个调用创建的。如果队列尚不存在，且你向 `mq_open()` 传入了正确的标志和参数，队列就会在此时被创建出来。

这里值得注意的是，你创建的队列永远不会自行消失，除非你把电脑扔了，或者你对队列执行了**解除链接**（unlink），以先发生者为准。稍后会详细介绍解除链接。

让我们来看看这个系统调用！

```c
#include <mqueue.h>
#include <fcntl.h>   // For the O_ flags

mqd_t mq_open(const char *name, int oflag, ...);
```

所以你把名称作为第一个参数传进去，例如 `/waco_kid`，然后在 `oflag` 中传入一些标志。而根据标志的不同，你可能还需要通过末尾那几个吓人的省略号再传点别的东西。

这些标志通过按位或（OR）组合在一起。首先，你必须说明打开它是为了读（接收）、写（发送），还是两者兼有。此外，你还可以告诉它如果队列不存在就创建它，以及这个队列是否应该**阻塞**。关于阻塞，我们稍后再谈。

| 标志 | 说明 |
| --- | --- |
| `O_RDONLY` | 仅打开用于接收 |
| `O_WRONLY` | 仅打开用于发送 |
| `O_RDWR` | 同时打开用于接收和发送 |
| `O_CREAT` | 如果队列不存在则创建它 |
| `O_NONBLOCK` | 创建一个非阻塞队列 |

例如：

```c
mqd_t mq = mq_open("/waco_kid", O_RDONLY);
```

但接下来我们就遇到那些省略号了！如果我们指定了 `O_CREAT`，就能做更多事情！

具体来说，我们可以设置权限（谁被允许连接到这个队列），做法和其他标准 Unix 文件权限完全一样。在下面的例子中，我们使用了 `0644` 权限，也就是 `rw-r--r--`。然后我在第四个参数里填了个 `NULL`——我们很快就会知道那是什么意思。

```c
mqd_t mqdes = mq_open("/waco_kid", O_RDONLY | O_CREAT, 0644, NULL);
```

就这么写，它就能创建一个消息队列！并且会使用默认的最大消息数和最大消息大小。

如果你想自定义而不是使用默认值呢？你可以用第四个参数传入一个 `struct mq_attr` 来指定。

以下是创建队列时的相关字段：

```c
struct mq_attr {
    long mq_maxmsg;   // Max message count
    long mq_msgsize;  // Max message size
}
```

你可以用 `mq_maxmsg` 控制队列中同一时间最多能存放多少条消息。规范中没有对此规定确切的上限，但在我的 Linux 机器上，你能指定的最大值是 10。这看起来似乎有点低，但你想啊，内核得一直替你保管着所有这些消息，直到有人把它们收走，它可不想为了干这事就把你的内存全吃光。如果一切运转顺畅，其他进程消费消息的速度应该和你生产消息的速度一样快。

> 而且，众所周知，*一切*****总是****运转得顺顺利利！

此外，每条消息的大小不能超过 `mq_msgsize`。同样，规范没有定义上限，但在我的 Linux 机器上是 8 KB。

> 在 Linux 上，你可以自己查看 `/proc` 下的一些文件来确认这些值：
>
>
> ```sh
> cat /proc/sys/fs/mqueue/msgsize_max   # max mq_msgsize
> cat /proc/sys/fs/mqueue/msg_max       # max mq_maxmsg
> cat /proc/sys/fs/mqueue/queues_max    # max queues
> ```

稍后我们还会看到 `struct mq_attr` 能做的其他事情，包括查看队列里当前有多少条消息。

### 向队列发送消息

好了！现在我们已经创建并打开了队列，可以往里面发东西了！

```c
#include <mqueue.h>

int mq_send(mqd_t mqdes, const char *msg_ptr,
            size_t msg_len, unsigned int msg_prio);
```

这会把 `msg_ptr` 指向的消息（长度为 `msg_len` 字节）发送到我们从 `mq_open()` 拿到的队列标识符中，并且以优先级 `msg_prio` 发送。

就这么简单。这里是一个没有错误检查的例子：

```c
mqd_t mqdes = mq_open("/waco_kid", O_RDONLY | O_CREAT, 0644, NULL);

mq_send(mqdes, "Play chess", 10, 0);
```

如果你在队列已满时发送消息，它会一直阻塞，直到有进程从队列中取走一条消息腾出空间为止。

### 从队列接收消息

另一面就是接收消息，套路几乎一模一样。

```c
#include <mqueue.h>

ssize_t mq_receive(mqd_t mqdes, char msg_ptr[msg_len],
                   size_t msg_len, unsigned int *msg_prio);
```

这会从 `mqdes` 标识的队列中接收一条消息。它把消息存放在 `msg_ptr` 中，这个缓冲区大小最好至少有 `msg_len` 字节，否则后果自负。哦，而且 `msg_len` 最好至少不小于最大消息大小（也就是你之前在 `mq_open()` 里可选设置的那个值），否则，同样后果自负。

最后，如果你对这条消息的优先级感兴趣，可以在 `msg_prio` 中传入一个指向 `unsigned int` 的指针来接收它。如果你不在乎，也可以直接传 `NULL`。

```c
mqd_t mqdes = mq_open("/waco_kid", O_RDONLY);

char msg[8192];
ssize_t recv_len;
unsigned int msg_prio;

recv_len = mq_receive(mqdes, msg, sizeof msg, &msg_prio);

// Print it to stdout
write(1, msg, recv_len);
```

再说一次，你应该对这些调用做错误检查。

### 关闭队列

当你在一个**特定进程**中用完队列后，可以关闭它。（在解除链接之前，该队列会继续存在。）

```c
#include <mqueue.h>

int mq_close(mqd_t mqdes);
```

非常直截了当。为了完整起见，这里给个例子：

```c
mqd_t mqdes = mq_open("/waco_kid", O_RDONLY);

// ...
// Do queue things for a while until we're done.
// ...

mq_close(mqdes);
```

## 发送端示例

来看一个完整的例子。这段代码会提示你输入一条消息的优先级和消息内容，中间用空格隔开，比如 `5 Hello`。输入空行即可退出。

它会把以空字符结尾的字符串发送到队列中。

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <fcntl.h>
#include <mqueue.h>

/**
 * Input a priority and message from the keyboard.
 *
 * Really fragile--for demo purposes only.
 */
int input(char *buf, size_t bufsize, unsigned int *msg_prio)
{
    printf("Priority and message (e.g. 2 hi): ");
    fflush(stdout);
    fgets(buf, bufsize - 1, stdin);
    buf[bufsize - 1] = '\0';

    char *token = strtok(buf, " \n");

    if (token == NULL)
        return 0;

    *msg_prio = atoi(token);  // Get priority

    token = strtok(NULL, "\n");
    int msg_len = strlen(token) + 1;

    memmove(buf, token, msg_len);

    return msg_len;
}

int main(void)
{
    char msg[128];

    struct mq_attr attr = {
        .mq_maxmsg = 3,
        .mq_msgsize = 256
    };

    mqd_t mqdes = mq_open("/mq_test", O_WRONLY | O_CREAT, 0644,
                          &attr);

    for (;;) {
        unsigned int msg_prio;

        int msg_len = input(msg, sizeof msg, &msg_prio);

        if (msg_len == 0)
            break;

        printf("sending \"%s\" (%d bytes) at priority %u\n", msg,
               msg_len, msg_prio);

        if (mq_send(mqdes, msg, msg_len, msg_prio) == -1) {
            perror("mq_send");
        }
    }

    mq_close(mqdes);
}
```

运行它并发送点东西。注意，队列同一时间能容纳的最大消息数设成了 `3`，所以当你尝试发送第四条消息时，它会阻塞，直到你启动一个接收端为止。

```text
$ ./mq_sender
Priority and message (e.g. 2 hi): 1 hello
sending "hello" (6 bytes) at priority 1
Priority and message (e.g. 2 hi): 2 and this
sending "and this" (9 bytes) at priority 2
Priority and message (e.g. 2 hi): 0 low priority
sending "low priority" (13 bytes) at priority 0
Priority and message (e.g. 2 hi): 2 a fourth message
sending "a fourth message" (17 bytes) at priority 2
```

到这里我就阻塞住了。先让它乖乖待在那儿，我们在另一个终端里启动一个接收端。

## 接收端示例

这是一个消息接收端。

```c
#include <fcntl.h>
#include <sys/stat.h>
#include <mqueue.h>
#include <string.h>
#include <stdio.h>
#include <unistd.h>

int main(void)
{
    mqd_t mqdes = mq_open("/mq_test", O_RDONLY);

    char msg[128];
    char msg_len = sizeof msg;
    unsigned int msg_prio;
    ssize_t bytes_received;

    for (;;) {
        bytes_received = mq_receive(mqdes, msg, msg_len,
                                    &msg_prio);

        if (bytes_received == -1) {
            perror("mq_receive");
            return 1;
        }

        printf("received \"%s\" (%zd bytes) at priority %u\n", msg,
               bytes_received, msg_prio);
    }

    mq_close(mqdes);
}
```

假设你上面那个发送端还在一个窗口里跑着，而你刚在另一个窗口里启动了这个接收端，你会立刻看到两件事。

一件是接收端会一口气吞下并打印队列里的所有消息；另一件是发送端会立刻解除阻塞，让你有机会输入下一条消息。

接收端应该会打印出如下内容：

```text
$ ./mq_receiver
received "and this" (9 bytes) at priority 2
received "a fourth message" (17 bytes) at priority 2
received "hello" (6 bytes) at priority 1
received "low priority" (13 bytes) at priority 0
```

注意顺序！我们发的第四条消息实际上是第二个到达的。为什么？因为它的优先级是 2，所以它会在所有优先级更低的消息之前被接收，即便那些低优先级消息发得更早。插队狂魔！

到了这一步，如果你在发送端里继续输入内容，它们应该会立刻到达接收端。

## 多进程

如果你有多个发送端，它们都会往同一个队列里倒消息，这完全符合直觉，没什么大不了的。

如果你有多个接收端，我其实不太确定规范是怎么写的。但我在 Linux 上运行时，看起来各个接收端会轮流接收消息。

这也是很合理的行为。也许你有一个进程负责创建任务并放进队列，而有多个工作进程负责执行任务，它们都会伸手进队列里取下一件要干的活。

试试看！再开一个窗口，启动第二个接收端，看看发送端发出的消息都跑到哪儿去了。

## 解除链接（删除）队列

如果所有程序都对队列调用了 `mq_close()`，队列就会消失吗？**不会**，它不会消失。它会一直留着。如果里面还有消息，那些消息也会一直留着。

你必须对队列执行**解除链接**（unlink），这在某种程度上类似于删除文件。

```c
#include <mqueue.h>

int mq_unlink(const char *name);
```

你只需把创建它时用的同一个名字传给它就行：

```c
mq_unlink("/waco_kid");
```

就这么简单。

差不多吧。不过里面有些魔鬼细节。如果你对队列执行了 unlink，它实际上还会继续存在，直到所有使用该队列的进程都已退出，或者调用了 `mq_close()` 为止。

所以，如果**每个人**都关闭了它，**并且**你对它执行了 unlink，那它就彻底消失了。

另外，如果你对它执行了 unlink 但仍保持打开状态，另一个进程可以创建一个与你所用名称相同、但完全不同的新队列。

> 这实际上和文件删除（使用 `unlink()` 系统调用）的工作方式完全一致。你可以 unlink 一个文件并继续保持其打开状态；在文件被 unlink **并且**所有进程都关闭它之前，它实际上并不会从磁盘上移除。

下面这个例子会解除前面示例中所用消息队列的链接。如果你不运行这个程序，那个队列会一直存在到你重启电脑为止。

```c
#include <stdio.h>
#include <mqueue.h>

int main(void)
{
    if (mq_unlink("/mq_test") == -1) {
        perror("/mq_test");
        return 1;
    }
}
```

## 队列元数据

你可以查看队列的属性，其中有几个可能正是你在 `mq_open()` 调用中设置过的。

这些调用会用到我们的老朋友 `struct mq_attr` 来保存信息。

```c
struct mq_attr {
    long mq_flags;     // O_NONBLOCK?
    long mq_maxmsg;    // Max message count
    long mq_msgsize;   // Max message size
    long mq_curmsgs;   // How many messages in queue
};
```

你可以通过查看 `mq_flags` 来判断队列是不是以非阻塞方式创建的。如果你把它和 `O_NONBLOCK` 做按位与运算得到非零值，那它就是非阻塞的。Non，non，non。

而且显而易见，你可以通过查看 `mq_curmsgs` 来了解队列有多满。

你也可以设置属性，但唯一允许你修改的字段是 `mq_flags`。因此，这就是把队列从阻塞改成非阻塞（或反过来）的方法。设置属性时，所有其他字段都会被忽略。

以下是获取（getter）和设置（setter）函数：

```c
#include <mqueue.h>

int mq_getattr(mqd_t mqdes, struct mq_attr *attr);

int mq_setattr(mqd_t mqdes, const struct mq_attr *newattr,
               struct mq_attr *oldattr);
```

如果 `oldattr` 不为 `NULL`，setter 还会把修改之前的属性通过 `oldattr` 返回给你。

下面这个例子会先查看队列里有多少条消息，然后把队列改为非阻塞模式。

```c
struct mq_attr attr;

mq_getattr(mqdes, &attr);
printf("Currently in queue: %ld\n", attr.mq_curmsgs);

attr.mq_flags |= O_NONBLOCK;
mq_setattr(mqdes, &attr, NULL);
```

## 超时！

我这里就不展开太多细节了，但对于这些会阻塞的调用，我们有时可能只想等待一定的时间，到了时间就放弃。

你可以使用 `mq_timedsend()` 和 `mq_timedreceive()` 调用，它们的用法和 `mq_send()` 及 `mq_receive()` 完全一样，只不过在末尾多了一个 `struct timespec` 参数，用来指定超时时间。

如果发生超时，调用会返回 `-1`，并将 `errno` 设为 `ETIMEDOUT`。

快速复习一下，`struct timespec` 有两个字段：

- `tv_sec` 秒数，加上……
- `tv_nsec` 纳秒数

一秒有 1,000,000,000（十亿）纳秒，所以 `tv_nsec` 字段的取值范围是 `0` 到 `999999999`。

下面是一个表示 3.75 秒超时的 `struct timespec`：

```c
struct timespec timelimit = {
    .tv_sec = 3,
    .tv_nsec = 750000000
}
```

## 阻塞与非阻塞

一般来说，如果你尝试向一个已满的队列发送消息，`mq_send()` 调用就会阻塞。

而如果你用 `mq_receive()` 尝试从一个空队列接收消息，调用同样会阻塞。

如果这不是你想要的行为，可以把队列设为非阻塞模式。你可以在调用 `mq_open()` 时传入 `O_NONBLOCK` 标志，也可以事后通过 `mq_setattr()` 来设置。

一旦把队列设为非阻塞，所有原本**会**阻塞的调用都会返回 `-1`，并将 `errno` 设为 `EWOULDBLOCK`。

# System V 消息队列

带给我们 System V 的那帮人觉得应该加点 IPC 好东西，而这些机制后来也在各种平台上得到了实现（当然也包括 Linux）。本章将介绍酷炫无比的 System V 消息队列的用法与功能！

不过，在正式开始之前得先说一句：这部分内容现在稍微有点**过时**了。好吧，其实内容本身没问题，只是现在有了更新的 POSIX 消息队列 API（本指南前面的章节已经介绍过），它更适合现代编程环境。不过，也许你正在一台老机器上干活，或者只是想怀旧一下。如果是这样，那就接着往下看吧！

照例，在深入各种琐碎细节之前，我先给你倒一点概览。消息队列的工作方式有点像 FIFO，但支持一些额外功能。一般来说，消息会按照放入队列的顺序被取出。但具体而言，你也可以在某些消息还没排到队头之前，就把它们提前从队列里抽出来。这就像插队一样。（顺便一提，去硅谷的大美洲游乐园玩的时候千万别尝试插队，因为你可能会因此被逮捕。那儿对插队管得**非常**严。）

在用法上，一个进程可以创建新的消息队列，也可以连接到已有的消息队列。通过后一种方式，两个进程就能经由同一个消息队列交换信息。太棒了！

关于 System V IPC 还有一件事：当你创建了一个消息队列后，除非你显式销毁它，否则它不会自行消失——就像文件除非被你手动删除，否则不会消失一样。所有曾经使用过它的进程都可以退出，但队列依然会留在系统里。一个好习惯是用 `ipcs` 命令检查一下，看看是不是有没在用的消息队列还游荡在外面。你可以用 `ipcrm` 命令把它们删掉，这总比系统管理员找上门来告诉你“你把系统里所有可用的消息队列都占光了”要好得多。

## 我的队列在哪儿？

咱们动起来吧！首先，你需要连接到一个队列，或者在它还不存在时创建它。完成这件事的系统调用是 `msgget()`：

```c
int msgget(key_t key, int msgflg);
```

`msgget()` 成功时返回消息队列 ID，失败时返回 `-1`（当然，它也会设置 `errno`）。

它的参数有点怪，不过稍微琢磨琢磨还是能搞懂的。第一个参数 `key` 是一个全系统唯一的标识符，用来指明你想连接（或创建）的队列。其他所有想连接到这个队列的进程都必须使用相同的 `key`。

另一个参数 `msgflg` 告诉 `msgget()` 要对这个队列做什么。要创建队列，这个字段必须设为 `IPC_CREAT` 与队列权限的按位或。（队列权限与标准文件权限相同——队列会继承创建它的程序的用户 ID 和组 ID。）

下一节会给出一个调用示例。

## “你是钥匙大师吗？”

这个 `key` 到底是怎么回事？我们该怎么生成一个 `key` 呢？既然 `key_t` 类型实际上就是个 `long`，你随便挑个数字其实也行。但万一你硬编码了一个数字，而某个毫不相干的程序也硬编码了同一个数字、却想用另一个队列呢？解决办法是使用 `ftok()` 函数，它根据两个参数来生成键值：

```c
key_t ftok(const char *path, int id);
```

好吧，事情开始变怪了。基本上，`path` 只需要是一个能唯一标识当前应用程序的文件路径；常见做法是使用该应用程序的配置文件路径（两个不同程序共用同一个配置文件的几率能有多大呢？）。另一个参数 `id` 通常随便设成一个字符，比如 `'A'`。`ftok()` 函数会利用该指定文件的信息（比如 inode 编号等）以及 `id`，生成一个“大概率唯一”的 `key` 给 `msgget()` 使用。想要共用同一个队列的程序必须生成相同的 `key`，因此它们必须向 `ftok()` 传入相同的参数。

终于可以真正发起调用了：

```c
#include <sys/msg.h>

key = ftok("/home/beej/somefile", 'b');
msqid = msgget(key, 0666 | IPC_CREAT);
```

在上面的例子中，我把队列的权限设成了 `666`（如果这样更好理解的话，就是 `rw-rw-rw-`）。现在我们拿到了 `msqid`，接下来就可以用它向队列发送和接收消息了。

## 向队列发送消息

一旦用 `msgget()` 连接上了消息队列，你就可以开始收发消息了。先说发送：

每条消息由两部分组成，定义在 `sys/msg.h` 中的模板结构体 `struct msgbuf` 里：

```c
struct msgbuf {
    long mtype;
    char mtext[1];
};
```

字段 `mtype` 稍后在从队列获取消息时会用到，可以设为任意正数。`mtext` 则是要添加到队列中的数据。

“啥？！消息队列里只能放一字节的数组？！太没用了吧！！”其实不完全是这样。只要第一个成员是 `long`，你可以用任意自定义结构体往队列里放消息。比如，我们可以用下面这个结构体来存放各种好玩的数据：

```c
struct pirate_msgbuf {
    long mtype;  /* must be positive */
    struct pirate_info {
        char name[30];
        char ship_type;
        int notoriety;
        int cruelty;
        int booty_value;
    } info;
};
```

好，那我们怎么把这些信息放进消息队列呢？答案很简单，朋友们：直接用 `msgsnd()`：

```c
int msgsnd(int msqid, const void *msgp,
           size_t msgsz, int msgflg);
```

`msqid` 是由 `msgget()` 返回的消息队列标识符。指针 `msgp` 指向你想放入队列的数据。`msgsz` 是要添加到队列中的数据字节数（不算 `mtype` 成员的大小）。最后，`msgflg` 允许你设置一些可选的标志参数，我们这里暂时忽略它，设为 `0` 即可。

获取待发送数据大小的最佳方式，就是一开始就把结构体设计好。如前所述，结构体的第一个字段必须是 `long`。为了安全且具备可移植性，后面最好只跟一个额外字段。如果你需要多个字段，就像上面的 `struct pirate_msgbuf` 那样，把它们包进一个子结构体里。

这样当你需要计算待发送数据的大小时，直接取第二个字段的大小就行了：

```c
struct cheese_msgbuf {
    long mtype;
    char name[20];
};

/* calculate the size of the data to send: */

struct cheese_msgbuf mbuf;
int size;

size = sizeof mbuf.name;

/* Or, without a declared variable: */

size = sizeof ((struct cheese_msgbuf*)0)->name;
```

或者，如果你有很多不同的字段，把它们放进一个结构体里，再对那个结构体使用 `sizeof` 运算符。这么做格外方便，因为这个子结构体现在有了自己的名字可供引用。下面这段代码演示了如何将我们的海盗结构体添加到消息队列中：

```c
#include <sys/msg.h>
#include <stddef.h>

key_t key;
int msqid;
struct pirate_msgbuf pmb = {2, { "L'Olonais", 'S', 80, 10, 12035 } };

key = ftok("/home/beej/somefile", 'b');
msqid = msgget(key, 0666 | IPC_CREAT);

/* stick him on the queue */
/* struct pirate_info is the sub-structure */
msgsnd(msqid, &pmb, sizeof(struct pirate_info), 0);
```

除了别忘了检查所有这些函数的返回值以处理错误之外，全部流程也就这么多了。对了，注意我上面随手把 `mtype` 字段设成了 `2`，这一点在下一节会派上用场。

## 从队列接收消息

既然我们已经把臭名昭著的海盗弗朗西斯·洛洛奈（Francis L'Olonais）塞进了消息队列，那该怎么把他取出来呢？不出所料，`msgsnd()` 有一个对应的搭档：它叫 `msgrcv()`。真有创意。

实现这一操作的 `msgrcv()` 调用大概长这样：

```c
#include <sys/msg.h>
#include <stddef.h>

key_t key;
int msqid;
struct pirate_msgbuf pmb; /* where L'Olonais is to be kept */

key = ftok("/home/beej/somefile", 'b');
msqid = msgget(key, 0666 | IPC_CREAT);

/* get him off the queue! */
msgrcv(msqid, &pmb, sizeof(struct pirate_info), 2, 0);
```

注意这个 `msgrcv()` 调用里多了个新东西：那个 `2`！它是什么意思？来看看该调用的函数原型：

```c
int msgrcv(int msqid, void *msgp, size_t msgsz, long msgtyp, int msgflg);
```

我们在调用里指定的 `2` 就是所请求的 `msgtyp`。回想一下，我们在前面讲 `msgsnd()` 的那一节里随手把 `mtype` 设成了 `2`，所以队列里被取出来的正是那条消息。

实际上，根据你给 `msgtyp` 传入正数、负数还是零，`msgrcv()` 的行为会发生很大变化：

| `msgtyp` | 对 `msgrcv()` 的影响 |
| --- | --- |
| 零 | 无论 `mtype` 是多少，直接取出队列中的下一条消息。 |
| 正数 | 取出队列中下一条 `mtype` **等于**所指定 `msgtyp` 的消息。 |
| 负数 | 取出队列中第一条 `mtype` 字段小于或等于 `msgtyp` 参数绝对值的消息。 |

所以，在很多情况下，你只是想拿到队列里的下一条消息，根本不在乎它的 `mtype` 是什么。此时，把 `msgtyp` 参数设为 `0` 就可以了。

## 销毁消息队列

总会有那么一天，你得把消息队列销毁掉。就像我之前说过的，除非你显式删除它们，否则它们会一直赖着不走；及时清理它们非常重要，免得浪费系统资源。

好了，这个消息队列你用了一整天，也该退休了。你想把它彻底抹掉，有两种方法：

1. 使用 Unix 命令 `ipcs` 列出当前已定义的消息队列，然后用 `ipcrm` 命令删除该队列。
1. 写个程序替你删掉它。

通常第二种选择更合适，因为你可能希望程序在某个时机自动清理队列。要做到这一点，需要引入另一个函数：`msgctl()`。

`msgctl()` 的函数原型如下：

```c
int msgctl(int msqid, int cmd,
           struct msqid_ds *buf);
```

当然，`msqid` 是从 `msgget()` 获取的队列标识符。关键参数是 `cmd`，它告诉 `msgctl()` 该怎么做。它可以取很多值，但我们这里只讨论 `IPC_RMID`，它用来移除消息队列。当使用 `IPC_RMID` 时，`buf` 参数设为 `NULL` 即可。

假设我们要销毁上面创建的那个用来装海盗的队列，只需发起下面这个调用：

```c
#include <sys/msg.h>
.
.
msgctl(msqid, IPC_RMID, NULL);
```

于是这个消息队列就不复存在了。（当然，对这些返回值做错误检查永远是应该的！）

## 来点示例程序？

为了内容完整，我附上一对通过消息队列通信的程序。第一个程序 `kirk.c` 负责向消息队列添加消息，而 `spock.c` 负责从中取出消息。

这是 `kirk.c`[^47] 的源码：

```c
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <string.h>
#include <sys/types.h>
#include <sys/ipc.h>
#include <sys/msg.h>

struct my_msgbuf {
    long mtype;
    char mtext[200];
};

int main(void)
{
    struct my_msgbuf buf;
    int msqid;
    key_t key;

    if ((key = ftok("kirk.c", 'B')) == -1) {
        perror("ftok");
        exit(1);
    }

    if ((msqid = msgget(key, 0644 | IPC_CREAT)) == -1) {
        perror("msgget");
        exit(1);
    }

    printf("Enter lines of text, ^D to quit:\n");

    buf.mtype = 1; /* we don't really care in this case */

    while(fgets(buf.mtext, sizeof buf.mtext, stdin) != NULL) {
        int len = strlen(buf.mtext);

        /* ditch newline at end, if it exists */
        if (buf.mtext[len-1] == '\n') buf.mtext[len-1] = '\0';

        if (msgsnd(msqid, &buf, len, 0) == -1)
            perror("msgsnd");
    }

    if (msgctl(msqid, IPC_RMID, NULL) == -1) {
        perror("msgctl");
        exit(1);
    }

    return 0;
}
```

`kirk` 的工作方式是让你逐行输入文本。每一行都会被打包成一条消息并添加到消息队列中，然后由 `spock` 从消息队列里读出来。

这是 `spock.c`[^48] 的源码：

```c
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <sys/types.h>
#include <sys/ipc.h>
#include <sys/msg.h>

struct my_msgbuf {
    long mtype;
    char mtext[200];
};

int main(void)
{
    struct my_msgbuf buf;
    int msqid;
    key_t key;

    if ((key = ftok("kirk.c", 'B')) == -1) {  /* same key as kirk.c */
        perror("ftok");
        exit(1);
    }

    if ((msqid = msgget(key, 0644)) == -1) { /* connect to the queue */
        perror("msgget");
        exit(1);
    }

    printf("spock: ready to receive messages, captain.\n");

    for(;;) { /* Spock never quits! */
        if (msgrcv(msqid, &buf, sizeof buf.mtext, 0, 0) == -1) {
            perror("msgrcv");
            exit(1);
        }
        printf("spock: \"%s\"\n", buf.mtext);
    }

    return 0;
}
```

注意 `spock` 在调用 `msgget()` 时没有加上 `IPC_CREAT` 选项。我们把创建消息队列的任务交给了 `kirk`，如果 `kirk` 还没创建队列，`spock` 就会报错退出。

试着在两个独立的窗口里同时运行它们，然后杀掉其中一个，看看会发生什么。也可以试着同时运行两个 `kirk` 或两个 `spock`，体会一下有两个读者或两个写者时会怎样。另一个有趣的实验是：先运行 `kirk`，输入一大堆消息，然后再启动 `spock`，看它一口气把所有消息全取出来。折腾折腾这两个玩具程序，能帮你真正弄明白底层到底在发生什么。

## 小结

消息队列的内容远不止这篇简短的教程所能涵盖的。记得多翻翻 man 手册，看看你还能做些什么，尤其是 `msgctl()` 相关的功能。此外，其他函数也还有更多选项可传，用来分别控制队列已满时 `msgsnd()` 的行为，以及队列为空时 `msgrcv()` 的行为。

# System V 信号量

还记得文件锁吗？信号量（semaphore）可以被看作是一种非常通用的建议锁（advisory locking）机制。你可以用它来控制对文件、共享内存，以及——嗯，几乎任何你想保护的东西的访问。信号量的基本功能只有三个：置位（set）、检查（check），或者等待它清零后再置位（“测试并置位”，即“test-n-set”）。不管后面的内容变得多复杂，牢记这三个操作就行了。

本章将概述信号量的功能，并在最后给出一个使用信号量控制文件访问的程序。（诚然，这个任务用文件锁就能轻松搞定，但它是个很好的例子，因为比起共享内存之类的东西，它更容易让你转过弯来。）

## 获取信号量

在 System V IPC 里，你获取的不是单个信号量，而是信号量**集合**（set）。当然，你完全可以只获取一个只包含单个信号量的集合，但重点在于：只要创建一个信号量集，你就能拥有一大堆信号量。

怎么创建信号量集呢？通过调用 `semget()`，它会返回信号量 ID（下文简称 `semid`）：

```c
#include <sys/sem.h>

int semget(key_t key, int nsems, int semflg);
```

`key` 是什么？它是一个唯一标识符，供不同进程用来识别这个信号量集。（这个 `key` 会用 `ftok()` 生成，前面消息队列那一章已经讲过了。）

下一个参数 `nsems`，（你猜对了！）就是这个信号量集里信号量的个数。上限取决于具体系统，但大概在 32000 左右。如果你还需要更多（你个贪心鬼！），再申请一个信号量集就行了。如果你只是连接到已存在的信号量集，可以传 `0`；但如果是创建新的信号量集，就必须指定一个正数。

最后是 `semflg` 参数。它告诉 `semget()` 新信号量集的权限应该是什么、你是要创建新集合还是只想连接已有集合，以及你可以自己去查阅的其他选项。创建新集合时，可以把权限与 `IPC_CREAT` 按位或。

下面是一个调用示例，它用 `ftok()` 生成 `key`，并创建一个包含 10 个信号量、权限为 `666`（`rw-rw-rw-`）的信号量集：

```c
#include <sys/ipc.h>
#include <sys/sem.h>

key_t key;
int semid;

key = ftok("/home/beej/somefile", 'E');
semid = semget(key, 10, 0666 | IPC_CREAT);
```

恭喜！你已经创建了一个新的信号量集！运行程序后，你可以用 `ipcs` 命令查看它。（用完别忘了用 `ipcrm` 把它删掉！）

等等！警告！¡Advertencia! **¡No pongas las manos en la tolva!**（这是我 1990 年在必胜客打工时学会的唯一一句西班牙语，印在压面机上，意思是“别把手伸进料斗里”。）看这里：

刚创建出来的信号量全都是未初始化的；还需要另一次调用才能把它们标记为可用（具体来说是调用 `semop()` 或 `semctl()`——见后文）。这意味着什么？这意味着信号量的创建不是**原子的**（换句话说，它不是一步完成的过程）。如果两个进程试图在同一时间创建、初始化并使用同一个信号量，就可能出现竞态条件（race condition）。

绕过这个麻烦的一种办法是：用一个单独的初始化进程，在主进程开始运行之前早就把信号量创建并初始化好。主进程只管访问它，既不创建也不销毁。

Stevens 把这个问题称为信号量的“致命缺陷”。他的解法是在创建信号量集时加上 `IPC_EXCL` 标志。如果进程 1 先创建成功，进程 2 调用时就会返回错误（同时将 `errno` 设为 `EEXIST`）。此时，进程 2 必须等待进程 1 完成信号量的初始化。它怎么知道初始化完成了呢？原来，它可以反复调用带有 `IPC_STAT` 标志的 `semctl()`，检查返回的 `struct semid_ds` 结构体中的 `sem_otime` 成员。如果它不为零，就说明进程 1 已经用 `semop()` 对信号量执行过一次操作——多半就是用来初始化它的。

想看具体例子，可以参考后面的演示程序 `semdemo.c`[^49]，我在里面大体上重新实现了 Stevens 的代码。

在此之前，咱们先跳到下一节，看看如何初始化刚新鲜出炉的信号量。

## 用 `semctl()` 控制信号量

创建好信号量集之后，你得把它们初始化为一个正值，表示资源当前可用。`semctl()` 函数允许你以原子方式修改单个信号量或整个信号量集的值。

```c
int semctl(int semid, int semnum, int cmd, ... /*arg*/);
```

`semid` 是你前面调用 `semget()` 拿到的信号量集 ID。`semnum` 是你想操作其值的那个信号量在集合中的编号。`cmd` 是你想对该信号量执行的操作。最后一个“参数”`arg`（如果需要的话）必须是一个 `union semun`，你需要自己在代码里把它定义成下面这样：

```c
union semun {
    int val;               /* used for SETVAL only */
    struct semid_ds *buf;  /* used for IPC_STAT and IPC_SET */
    ushort *array;         /* used for GETALL and SETALL */
};
```

（注意，现代 Linux 系统的头文件里已经定义了 `union semun`。不过，我不知道该用哪个特性测试宏来判断它是否已定义，所以只在你的系统没有预先定义它时才自己写这个联合体。更多信息请查阅 `semctl()` 的文档。）

`union semun` 中具体使用哪个字段，取决于传给 `semctl()` 的 `cmd` 参数值（下面只列出了一部分——更多请查看本地 man 手册）：

| `cmd` | 效果 |
| --- | --- |
| `SETVAL` | 将指定信号量的值设为传入的 `union semun` 中 `val` 成员的值。 |
| `GETVAL` | 返回指定信号量的当前值。 |
| `SETALL` | 将集合中所有信号量的值设为传入的 `union semun` 中 `array` 成员所指向数组里的对应值。此时 `semctl()` 的 `semnum` 参数不起作用。 |
| `GETALL` | 获取集合中所有信号量的值，并存入传入的 `union semun` 中 `array` 成员所指向的数组里。此时 `semctl()` 的 `semnum` 参数不起作用。 |
| `IPC_RMID` | 从系统中移除指定的信号量集。`semnum` 参数会被忽略。 |
| `IPC_STAT` | 将信号量集的状态信息加载到 `union semun` 中 `buf` 成员所指向的 `struct semid_ds` 结构体中。 |

给好奇的读者看一下 `union semun` 里用到的 `struct semid_ds` 的（精简版）内容：

```c
struct semid_ds {
    struct ipc_perm sem_perm;   /* Ownership and permissions */
    time_t          sem_otime;  /* Last semop time */
    time_t          sem_ctime;  /* Last change time */
    unsigned short  sem_nsems;  /* No. of semaphores in set */
};
```

稍后在示例代码里写 `initsem()` 时，我们就会用到那个 `sem_otime` 成员。

## `semop()`：原子之力！

所有对信号量执行置位、获取或测试并置位的操作，都使用 `semop()` 系统调用。这是一个通用的系统调用，其具体行为由传给它的结构体 `struct sembuf` 决定：

```c
/* Warning! Members might not be in this order! */

struct sembuf {
    ushort sem_num;
    short sem_op;
    short sem_flg;
};
```

当然，`sem_num` 是你想操作的信号量在集合中的编号。接着，`sem_op` 指定你想对这个信号量做什么。根据 `sem_op` 是正数、负数还是零，它有着不同的含义，如下表所示：

| `sem_op` | 会发生什么 |
| --- | --- |
| 负数 | 分配资源。阻塞调用进程，直到信号量的值大于或等于 `sem_op` 的绝对值（也就是等到其他进程释放出足够多的资源，供当前进程分配）。然后将 `sem_op` 的值加到信号量的值上（因为是负数，效果等同于相减）。 |
| 正数 | 释放资源。将 `sem_op` 的值加到信号量的值上。 |
| 零 | 当前进程将等待，直到该信号量的值变为 0。 |

所以，基本流程就是：把你想要的值填进一个 `struct sembuf`，然后像这样调用 `semop()`：

```c
int semop(int semid, struct sembuf *sops,
          unsigned int nsops);
```

`semid` 参数是从 `semget()` 调用获得的编号。接下来是 `sops`，它是指向你填好信号量命令的 `struct sembuf` 的指针。不过如果你愿意，也可以创建一个 `struct sembuf` 数组，一次性执行一大堆信号量操作。`semop()` 靠 `nsops` 参数知道你传了多少个 `struct sembuf`。如果只有一个，那这个参数填 `1` 就行。

`struct sembuf` 里还有一个我还没提到的字段，就是 `sem_flg`，它允许程序指定标志来进一步修改 `semop()` 调用的效果。

其中一个标志是 `IPC_NOWAIT`，顾名思义，如果遇到正常情况下会阻塞的情形，它会让 `semop()` 直接返回错误 `EAGAIN`。这很适合你想“轮询”看看能不能分配到资源的场景。

另一个非常有用的标志是 `SEM_UNDO`。它会让 `semop()` 以某种方式记录下对信号量所做的改动。当程序退出时，内核会自动撤销所有带 `SEM_UNDO` 标志的改动。当然，你的程序应该尽量自己释放用信号量标记的所有资源，但万一程序收到了 `SIGKILL` 或者发生了什么惨烈的崩溃，它就无能为力了，这时 `SEM_UNDO` 就能救场。

## 销毁信号量

干掉一个信号量有两种办法：一种是用 Unix 命令 `ipcrm`，另一种是调用 `semctl()` 并将 `cmd` 设为 `IPC_RMID`。

基本上，你只需调用 `semctl()`，把 `semid` 设为你要砍掉的信号量 ID，把 `cmd` 设为 `IPC_RMID`（告诉 `semctl()` 删除这个信号量集）。参数 `semnum` 在 `IPC_RMID` 上下文中没有意义，直接设为零即可。

下面是一个烧毁信号量集的调用示例：

```c
int semid;
.
.
semid = semget(...);
.
.
semctl(semid, 0, IPC_RMID);
```

轻轻松松。

## 示例程序

这里有两个程序。第一个是 `semdemo.c`，它会在必要时创建信号量，并用它来模拟文件锁——演示方式跟《文件锁》那一章非常像。第二个程序 `semrm.c` 用来销毁这个信号量（同样，用 `ipcrm` 也能办到）。

玩法是在几个窗口里同时运行 `semdemo.c`，观察各个进程之间是如何交互的。玩完之后，用 `semrm.c` 删除这个信号量。你也可以试着在运行 `semdemo.c` 的过程中把信号量删掉，看看会报出什么错误。

下面是 `semdemo.c`[^50]，里面包含一个名为 `initsem()` 的函数，用 Stevens 风格绕过了信号量的竞态条件：

```c
#include <stdlib.h>
#include <unistd.h>
#include <errno.h>
#include <sys/types.h>
#include <sys/ipc.h>
#include <sys/sem.h>

#define MAX_RETRIES 10

#ifdef NEED_SEMUN
/* Defined in sys/sem.h as required by POSIX now */
union semun {
    int val;
    struct semid_ds *buf;
    ushort *array;
};
#endif

/*
** initsem() -- more-than-inspired by W. Richard Stevens' UNIX Network
** Programming 2nd edition, volume 2, lockvsem.c, page 295.
*/
int initsem(key_t key, int nsems)  /* key from ftok() */
{
    int i;
    union semun arg;
    struct semid_ds buf;
    struct sembuf sb;
    int semid;

    semid = semget(key, nsems, IPC_CREAT | IPC_EXCL | 0666);

    if (semid >= 0) { /* we got it first */
        sb.sem_op = 1; sb.sem_flg = 0;
        arg.val = 1;

        printf("press return\n"); getchar();

        for(sb.sem_num = 0; sb.sem_num < nsems; sb.sem_num++) {
            /* do a semop() to "free" the semaphores. */
            /* this sets the sem_otime field, as needed below. */
            if (semop(semid, &sb, 1) == -1) {
                int e = errno;
                semctl(semid, 0, IPC_RMID); /* clean up */
                errno = e;
                return -1; /* error, check errno */
            }
        }

    } else if (errno == EEXIST) { /* someone else got it first */
        int ready = 0;

        semid = semget(key, nsems, 0); /* get the id */
        if (semid < 0) return semid; /* error, check errno */

        /* wait for other process to initialize the semaphore: */
        arg.buf = &buf;
        for(i = 0; i < MAX_RETRIES && !ready; i++) {
            semctl(semid, nsems-1, IPC_STAT, arg);
            if (arg.buf->sem_otime != 0) {
                ready = 1;
            } else {
                sleep(1);
            }
        }
        if (!ready) {
            errno = ETIME;
            return -1;
        }
    } else {
        return semid; /* error, check errno */
    }

    return semid;
}

int main(void)
{
    key_t key;
    int semid;
    struct sembuf sb;

    sb.sem_num = 0;
    sb.sem_op = -1;  /* set to allocate resource */
    sb.sem_flg = SEM_UNDO;

    if ((key = ftok("semdemo.c", 'J')) == -1) {
        perror("ftok");
        exit(1);
    }

    /* grab the semaphore set created by seminit.c: */
    if ((semid = initsem(key, 1)) == -1) {
        perror("initsem");
        exit(1);
    }

    printf("Press return to lock: ");
    getchar();
    printf("Trying to lock...\n");

    if (semop(semid, &sb, 1) == -1) {
        perror("semop");
        exit(1);
    }

    printf("Locked.\n");
    printf("Press return to unlock: ");
    getchar();

    sb.sem_op = 1; /* free resource */
    if (semop(semid, &sb, 1) == -1) {
        perror("semop");
        exit(1);
    }

    printf("Unlocked\n");

    return 0;
}
```

这是用完之后删除信号量的 `semrm.c`[^51]：

```c
#include <stdlib.h>
#include <errno.h>
#include <sys/types.h>
#include <sys/ipc.h>
#include <sys/sem.h>

int main(void)
{
    key_t key;
    int semid;
    union semun arg;

    if ((key = ftok("semdemo.c", 'J')) == -1) {
        perror("ftok");
        exit(1);
    }

    /* grab the semaphore set created by seminit.c: */
    if ((semid = semget(key, 1, 0)) == -1) {
        perror("semget");
        exit(1);
    }

    /* remove it: */
    if (semctl(semid, 0, IPC_RMID, 0) == -1) {
        perror("semctl");
        exit(1);
    }

    return 0;
}
```

是不是很好玩！我敢说你肯定会为了整天折腾信号量而放弃《雷神之锤》（Quake）[^52]！

## 小结

我可能低估了信号量的用处。我可以向你保证，在并发场景下，它们非常非常非常有用。而且它们通常比普通的文件锁更快。另外，你还可以把它们用在非文件的对象上，比如共享内存段！坦白讲，有时候没了它们还真过不下去。

只要你有多个进程要跑过同一段临界区代码，伙计，你就需要信号量。系统里多得是——不用白不用。

# System V 共享内存段

共享内存段（shared memory segment）最酷的地方在于它名副其实：就是一段在多个进程之间共享的内存。想想这东西的潜力吧！你可以为一款多人游戏分配一块存放玩家信息的内存，然后让每个进程随心所欲地访问它！太好玩了！（当然，内存映射文件也能做到同样的事，还附带持久化的优势，只不过它和共享内存有着一样的注意事项。）

照例，这里面也有不少坑得小心，但从长远来看其实挺简单的。你看，你只需要连接到共享内存段，拿到一个指向这块内存的指针。你可以直接通过这个指针读写数据，而你做的所有修改对连接到该内存段的其他所有进程都是立即可见的。没有比这更简单的了。好吧，其实还是有的，我只是想让你放松一点。

## 创建并连接共享内存段

和其他 System V IPC 机制类似，创建并连接共享内存段是通过 `shmget()` 调用完成的：

```c
int shmget(key_t key, size_t size, int shmflg);
```

成功完成后，`shmget()` 会返回该共享内存段的标识符。`key` 参数的生成方式与消息队列那一章展示的一样，使用 `ftok()`。

下一个参数 `size` 是共享内存段的大小（以字节为单位）。最后，如果你想创建该内存段，`shmflg` 应该设为该段的权限与 `IPC_CREAT` 的按位或；否则可以设为 `0`。（每次都指定 `IPC_CREAT` 也没什么坏处——如果内存段已经存在，它只会帮你连接上去。）

下面是一个调用示例，创建一个 1K 大小、权限为 `644`（`rw-r--r--`）的内存段：

```c
key_t key;
int shmid;

key = ftok("/home/beej/somefile3", 'R');
shmid = shmget(key, 1024, 0644 | IPC_CREAT);
```

（系统可能实际上并不会只创建一个刚好 1K 的段，因为操作系统有权根据自身内部限制把大小调大。比如在虚拟内存页大小为 4K 的系统上，它很可能会把大小扩充到 4K。当然，你的程序既不会知道也不会在乎；这只是底层实现细节。）

不过，怎么从 `shmid` 这个句柄拿到指向数据的指针呢？答案在下一节的 `shmat()` 调用里。

## 挂载我——获取指向内存段的指针

在使用共享内存段之前，你必须用 `shmat()` 调用把自己挂载（attach）到该内存段上：

```c
void *shmat(int shmid, void *shmaddr, int shmflg);
```

这些参数都是什么意思呢？`shmid` 是你调用 `shmget()` 拿到的共享内存 ID。接下来是 `shmaddr`，你可以用它告诉 `shmat()` 要把内存映射到哪个具体地址，不过你最好直接设为 `0`，让操作系统替你选地址。最后，如果你只想读取这段内存，可以把 `shmflg` 设为 `SHM_RDONLY`，否则设为 `0`。（查看 man 手册可以了解其他有用的标志。）

下面是一个更完整的例子，展示如何获取指向共享内存段的指针：

```c
key_t key;
int shmid;
char *data;

key = ftok("/home/beej/somefile3", 'R');
shmid = shmget(key, 1024, 0644 | IPC_CREAT);
data = shmat(shmid, (void *)0, 0);
```

啪！你就拿到指向共享内存段的指针了！注意 `shmat()` 返回的是一个 `void` 指针，而在这个例子里我们把它当成 `char` 指针来用。你可以按需把它当成任何类型的指针，具体取决于你在里面存了什么数据。指向结构体数组的指针也完全没问题。

另外，有意思的是 `shmat()` 失败时会返回 `-1`（跟 `mmap()` 一样）。但怎么把 `-1` 放进一个 `void` 指针里呢？在比较判断是否出错时做一次类型转换就行了：

```c
data = shmat(shmid, (void *)0, 0);
if (data == MAP_FAILED)
    perror("shmat");
```

（重要提示：这里是把整数强转成指针，而不是把返回的指针强转成整数。这个差别很微妙，但后者在不同架构之间并不总是可移植的。同时注意，强转的目标类型是 `void*`，而不是你以为的 `char*`。由于 C 语言保证从 `void*` 隐式转换到任何其他指针类型总是安全可靠的，所以最好用 `void*`，让编译器去干活。）

接下来，你只需要像操作普通指针一样修改它指向的数据就行了。下一节有几个示例。

## 读写操作

假设你已经拿到了上面例子里的 `data` 指针。它是一个 `char` 指针，所以我们就按字符来读写。为了简单起见，我们进一步假设这段 1K 的共享内存段里存的是一个以空字符结尾的字符串。

再简单不过了。既然里面就是个字符串，我们可以这样打印它：

```c
printf("shared contents: %s\n", data);
```

而往里面存东西也同样轻松：

```c
printf("Enter a string: ");
fgets(data, 1024, stdin);
```

当然，就像我前面说过的，你完全可以在里面存除了 `char` 之外的其他数据，我只是拿它举个例子。我就姑且假定你对 C 语言里的指针已经足够熟悉，不管往里面塞什么类型的数据都能应付自如。

## 分离与删除共享内存段

当你用完共享内存段后，程序应当通过 `shmdt()` 调用将自己与该内存段分离（detach）（就算你不调用，进程终止时也会自动完成分离）：

```c
int shmdt(void *shmaddr);
```

唯一的参数 `shmaddr` 是你从 `shmat()` 得到的地址。该函数出错时返回 `-1`，成功时返回 `0`。

当你从内存段分离时，它并不会被销毁；即便**所有人**都分离了，它也不会被移除。你必须调用 `shmctl()` 显式销毁它，这与其他 System V IPC 机制的控制函数类似：

```c
shmctl(shmid, IPC_RMID, NULL);
```

只要没有其他进程再挂载着它，上面这个调用就会删除该共享内存段。不过，`shmctl()` 的功能远不止于此，非常值得深入了解。（当然得靠你自己去查了，因为这里只是概览！）

一如既往，你也可以在命令行用 Unix 命令 `ipcrm` 销毁共享内存段。另外，千万别把没在用的共享内存段留在系统里浪费资源。你拥有的所有 System V IPC 对象都可以用 `ipcs` 命令查看。

## 并发问题

什么是并发（concurrency）问题？既然有多个进程同时修改共享内存段，当对内存段的更新同时发生时，就可能冒出某些错误。只要对共享对象存在多个写者，这种**并发**访问几乎必然会出问题。

解决这个问题的办法是使用信号量，在进程写入共享内存段时将其锁住。（根据你的具体需求，有时候锁需要同时覆盖对共享内存的读和写操作。）

真正深入探讨并发已经超出了本文的范围，你可以去看看维基百科上关于并发的文章[^53]。我这里只留下一句话：当两个或更多进程连接到共享数据时，如果你开始发现数据出现诡异的不一致，那你很可能碰上并发问题了。

## 示例代码

既然我已经把“不用信号量就并发访问共享内存段”的各种危险都给你打过预防针了，接下来我就给你展示一个偏偏这么干的演示程序。因为这不是什么关键任务型应用，而且你也不太可能同时用其他进程去访问这段共享数据，为了简单起见，我就把信号量省掉了。

这个程序会做两件事之一：如果运行时不带命令行参数，它就打印共享内存段的内容；如果你给它传了一个命令行参数，它就把那个参数存进共享内存段里。

这是 `shmdemo.c`[^54] 的代码：

```c
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/types.h>
#include <sys/ipc.h>
#include <sys/shm.h>

#define SHM_SIZE 1024  /* make it a 1K shared memory segment */

int main(int argc, char *argv[])
{
    key_t key;
    int shmid;
    char *data;
    int mode;

    if (argc > 2) {
        fprintf(stderr, "usage: shmdemo [data_to_write]\n");
        exit(1);
    }

    /* make the key: */
    if ((key = ftok("shmdemo.c", 'R')) == -1) {
        perror("ftok");
        exit(1);
    }

    /* connect to (and possibly create) the segment: */
    if ((shmid = shmget(key, SHM_SIZE, 0644 | IPC_CREAT)) == -1) {
        perror("shmget");
        exit(1);
    }

    /* attach to the segment to get a pointer to it: */
    data = shmat(shmid, (void *)0, 0);

    /* we _could_ use MAP_FAILED, but technically that's not */
    /* the defined return value. System V failed on this one! */
    if (data == (void *)(-1)) {
        perror("shmat");
        exit(1);
    }

    /* read or modify the segment, based on the command line: */
    if (argc == 2) {
        printf("writing to segment: \"%s\"\n", argv[1]);
        strncpy(data, argv[1], SHM_SIZE);
        data[SHM_SIZE-1] = '\0';
    } else
        printf("segment contains: \"%s\"\n", data);

    /* detach from the segment: */
    if (shmdt(data) == -1) {
        perror("shmdt");
        exit(1);
    }

    return 0;
}
```

更常见的做法是，一个进程挂载到共享内存段后持续运行一段时间，与此同时其他程序也在不断读写这块共享内存。看着一个进程更新内存段、然后改动立刻出现在其他进程里，感觉非常酷。同样，为了保持简洁，示例代码没有这么写，但你已经能看出数据是如何在独立进程之间共享的。

另外，这段代码里没有删除共享内存段的逻辑——折腾完之后记得自己把它删掉。

# 内存映射文件

总会有那么些时候，你会想通过读写文件来实现进程间的信息共享。不妨这样想：两个进程同时打开同一个文件，并且都对其进行读写，从而实现信息共享。问题在于，有时候为了在文件里到处跳转，一遍遍调用 `fseek()` 之类的函数实在让人头疼。要是能直接把文件的一段映射到内存里，并拿到一个指向它的指针，岂不是方便得多？那样你就可以直接用指针运算来读取（和修改）文件中的数据了。

没错，这正是内存映射文件（memory mapped file）的本质。最酷的地方在于，当你修改内存中的数据时（也就是修改指针所指向的内容），它*实际上会直接修改文件本身*。内存瞬间变成了通往文件的一扇窗口，你可以透过这扇窗口直接对文件进行修改。

而且它用起来也非常简单。只要掌握几个简单的系统调用，再配合几条简单的规则，你就能像疯了一样把文件映射得飞起。

## 快速入门

在将文件映射到内存之前，你需要先用 `open()` 系统调用获取该文件的文件描述符：

```c
int fd;

fd = open("mapdemofile", O_RDWR);
```

在这个例子中，我们以读写模式打开了文件。你可以按需以任意模式打开文件，但打开模式必须与下面 `mmap()` 调用中的 `prot` 参数所指定的模式相匹配。

要对文件进行内存映射，需要使用 `mmap()` 系统调用，其定义如下：

```c
void *mmap(void *addr, size_t len, int prot,
           int flags, int fildes, off_t off);
```

好家伙，这一长串参数！我们来逐一拆解：

| 参数 | 说明 |
| --- | --- |
| `addr` | 这是我们希望将文件映射到的内存地址。最好的用法是将其设为 `NULL`，让操作系统替你选择。如果你指定了一个操作系统不喜欢的地址（例如，不是虚拟内存页大小的整数倍），它就会直接给你报错。 |
| `len` | 该参数表示我们想要映射到内存中的数据长度。它可以是你想要的任意长度。（顺便一提：如果 `len` 不是虚拟内存页大小的整数倍，实际分配的块大小会向上取整到页大小的整数倍。多出来的那些字节会被填充为 0，你对这些额外字节所做的任何修改都不会反映到原文件中。） |
| `prot` | “保护（protection）”参数允许你指定当前进程对这块内存映射区域拥有何种访问权限。它可以是以下值的按位或（bitwise-OR）组合：`PROT_READ`、`PROT_WRITE` 和 `PROT_EXEC`，分别对应读、写和执行权限。这里指定的值必须等同于前面用 `open()` 系统调用获取文件描述符时所指定的打开模式，或者是它的子集。 |
| `flags` | 这些是可为该系统调用设置的各种杂项标志。如果你打算与其他进程共享你对文件的修改，就应该将其设为 `MAP_SHARED`；否则设为 `MAP_PRIVATE`。如果你设为后者，你的进程会获得映射区域的一份私有副本，你对它所做的任何修改都不会反映到原文件中——因此，其他进程也看不到这些修改。我们在这里压根不会讨论 `MAP_PRIVATE`，因为它跟进程间通信（IPC）没什么关系。 |
| `fildes` | 这里填入你先前打开的那个文件描述符。 |
| `off` | 这是你希望从文件的哪个偏移量开始映射。有一条限制：它**必须**是虚拟内存页大小的整数倍。页大小可以通过调用 `getpagesize()` 来获取。请注意，32 位系统可能支持超出 32 位无符号整数表示范围的大文件，因此在这类系统上该参数类型通常是 64 位整型。 |

至于返回值，想必你也猜到了：`mmap()` 在出错时会返回 `MAP_FAILED`（即经过适当类型转换以便比较的 `-1`），并设置 `errno`。否则，它会返回一个指向映射数据起始位置的指针。

话不多说，我们来写一小段演示代码，把文件的第二个“页”映射到内存中。首先我们调用 `open()` 获取文件描述符，然后用 `getpagesize()` 获取虚拟内存页的大小，并将这个值同时用作 `len` 和 `off`。这样一来，我们就会从第二页开始映射，且映射长度为整整一页。（在我的 Linux 机器上，页大小是 4K。）

```c
#include <unistd.h>
#include <sys/types.h>
#include <sys/mman.h>

int fd, pagesize;
char *data;

fd = open("foo", O_RDONLY);
pagesize = getpagesize();
data = mmap((void*)0, pagesize, PROT_READ, MAP_SHARED, fd, pagesize);
```

这段代码运行完之后，你就可以通过 `data[0]` 访问文件被映射部分的第一个字节了。注意这里发生了很多隐式类型转换。例如，`mmap()` 返回的是 `void*`，而我们把它当成了 `char*` 来用。

还要注意，我们映射文件时用的是 `PROT_READ`，所以只有只读权限。任何试图写入数据的操作（比如 `data[0] = 'B'`）都会引发段错误（segmentation violation）。如果你需要对数据进行读写访问，请以 `O_RDWR` 模式打开文件，并将 `prot` 设为 `PROT_READ|PROT_WRITE`。

## 取消文件映射

当然，也有一个 `munmap()` 函数用于取消文件的内存映射：

```c
int munmap(void *addr, size_t len);
```

它只是简单地取消从 `addr`（即 `mmap()` 返回的地址）开始、长度为 `len`（与传给 `mmap()` 的 `len` 相同）的区域映射。`munmap()` 出错时返回 `-1` 并设置 `errno` 变量。

一旦你取消了文件的映射，任何试图通过旧指针访问数据的操作都会导致段错误（segmentation fault）。别怪我没提醒过你！

最后补充一句：当然，如果你的程序退出了，文件映射也会自动解除。

## 又来并发问题？！

如果有多个进程同时操作同一个文件中的数据，你可就要惹上麻烦了。当某个进程正在折腾文件时，你可能需要使用文件锁或信号量来协调对文件的访问。可以翻看“共享内存”那一章，那里有关于并发的（非常简略的）补充说明。

## 一个简单的示例

好了，又到了上代码的时间。我这里准备了一个演示程序，它会把自己本身的源代码映射到内存中，然后打印你在命令行中指定的任意偏移量处的那个字节。

这个程序将你可以指定的偏移量限制在 0 到文件长度之间。文件长度是通过调用 `stat()` 获取的，你可能之前没见过这个函数。它会返回一个装满文件信息的结构体，其中一个字段就是文件的字节大小。够简单吧。

下面是 `mmapdemo.c`[^55] 的源代码：

```c
#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <errno.h>

int main(int argc, char *argv[])
{
    int fd;
    off_t offset;
    char *data;
    struct stat sbuf;

    if (argc != 2) {
        fprintf(stderr, "usage: mmapdemo offset\n");
        exit(1);
    }

    if ((fd = open("mmapdemo.c", O_RDONLY)) == -1) {
        perror("open");
        exit(1);
    }

    if (stat("mmapdemo.c", &sbuf) == -1) {
        perror("stat");
        exit(1);
    }

    offset = atoi(argv[1]);
    if (offset < 0 || offset > sbuf.st_size-1) {
        fprintf(stderr, "mmapdemo: offset must be in the range 0-%d\n", \
                                                                   sbuf.st_size-1);
        exit(1);
    }

    data = mmap((caddr_t)0, sbuf.st_size, PROT_READ, MAP_SHARED, fd, 0);
    if (data == MAP_FAILED) {
        perror("mmap");
        exit(1);
    }

    printf("byte at offset %ld is '%c'\n", offset, data[offset]);

    return 0;
}
```

就是这么简单。把这小玩意儿编译出来，然后像这样在命令行里跑一下：

```text
$ mmapdemo 30
byte at offset 30 is 'e'
```

剩下的就交给你了，用这个系统调用去写些真正酷炫的程序吧。

## 匿名内存映射

你完全可以用 `mmap()` 映射一块**并不**以文件为后备存储的内存区域。它其实就是操作系统突然分配给你的一块全零内存。有点像 `malloc()`，但正如我们马上会看到的，它有一个非常关键的区别。

这么做乍一看挺奇怪的——你做的修改只存在于内存中，并不会持久化到磁盘上——但它其实为有亲缘关系的进程之间建立共享内存提供了一种非常方便的方式。

> **注意，这并不受 POSIX 支持。**话虽如此，Linux 和 BSD（包括 macOS）都对它进行了定义，所以在所有主流平台上覆盖率都相当不错。
>
>
> 注意事项 #1：有些平台历史上定义的是 `MAP_ANON`，但我觉得现在它们大多也都支持 `MAP_ANONYMOUS` 了。因此后者是可移植性更好的选择。
>
>
> 注意事项 #2：有些平台不在乎你在匿名映射中传什么文件描述符，但 macOS 要求它必须是 `-1`，所以就传 `-1` 吧。

（这种 `mmap()` 的另一个用途是当你打算自己写一个类似 `malloc()` 的内存分配器时。在这种情况下，你需要直接向操作系统申请大块内存，而匿名 `mmap()` 正是干这个的绝佳方式。不过这不属于 IPC，所以我们就不展开了。）

我们来写个演示程序。这个程序将会：

1. 使用 `mmap()` 创建一块共享的、匿名的（即没有后备文件的）内存。
1. `fork` 出一个子进程，子进程将：
  - 睡眠一秒钟
  - 打印共享内存中的内容。
1. 父进程将：
  - 向共享内存中存入一个字符串。
  - 等待子进程结束。
1. 最后，父进程和子进程都会调用 `munmap()` 取消映射，释放内存。

最显而易见的区别在于，我们压根没有在任何地方调用 `open()`，也没有文件描述符可以传给 `mmap()`。我们只需要把文件描述符参数设为 `-1`，偏移量设为 `0` 即可。

下面是 `mmap_anon.c`[^56] 的源代码：

```c
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <sys/wait.h>
#include <sys/mman.h>

#define DATA_LEN 128 // bytes

#ifndef MAP_ANONYMOUS
#define MAP_ANONYMOUS MAP_ANON
#endif

int main(void)
{
    char *data = mmap(NULL, DATA_LEN, PROT_READ|PROT_WRITE,
                            MAP_SHARED|MAP_ANONYMOUS, -1, 0);

    if (data == NULL) {
        perror("mmap");
        return 1;
    }

    switch (fork()) {
        case -1:
            perror("fork");
            return 1;

        case 0:
            puts("child: sleeping");
            // Snooze so it's very likely the parent wins the race
            sleep(1);
            puts("child: reading");
            printf("child: %s\n", data);
            break;

        default:
            puts("parent: writing");
            strcpy(data, "Hello from shared memory!");
            puts("parent: waiting");
            wait(NULL);
            break;
    }

    munmap(data, 128);
}
```

“又双叒叕来并发问题？！”你可能注意到了，父进程和子进程之间实际上没有任何同步机制。我只是让子进程睡了一觉来糊弄过去，好让我们十拿九稳地相信父进程已经把数据写进去了。在实际应用中这远远不够，所以你可能还是得配合信号量或类似机制来做好协调，免得整个程序炸掉。

而且说真的，如果你能用 `pthreads`，这种情况下直接用线程就好了。其他做法无非都是在重复造轮子。

## 关于内存映射的几点观察

如果不指出在 Linux 上使用内存映射文件的几个有趣之处，那我可就太失职了。首先，操作系统分配用来存储映射文件数据的那块内存，与其他进程执行 `read()` 和 `write()` 操作时用于文件缓冲的内存是*同一块内存*！虽然 POSIX 保证在一定大小内的 `read()` 和 `write()` 是原子操作，但一旦有进程完全绕开了这些 POSIX 函数，这种原子性保证就彻底泡汤了！

其次，正因为我们绕开了那些 POSIX 函数，我们可以无视文件描述符上可能施加的记录锁（如前面章节所讨论的），直接读写缓冲区的内容。通常这不算什么大事——毕竟谁会在同时访问同一个文件时，一个程序用内存映射文件，另一个程序用记录锁呢？如果文档规定该文件需要使用记录锁，那么所有程序都应该遵守。话虽如此，应用程序完全可以在更新属于映射文件的内存之前，紧接着使用我们前面讨论过的读锁和写锁。

第三，还是因为我们绕开了那些 POSIX 函数（我是不是听起来像张卡壳的唱片了？），系统无法提供有意义的预读（readahead）或回写（writebehind）策略。截至本文撰写之时，Linux 4.x 及更高版本的内核*确实*实现了一种算法，当内存映射文件中连续发生两次相邻的缺页异常（page fault）时，它会执行极少量的预读（仅仅预读两页，相比之下文件系统层可配置的预读量可以高达 256KB 以上）。至于回写则是完全没有的，因为在当前的硬件架构下，没有切实可行的方法能够检测到相邻页面何时被写入。

最后，尽管有上述种种限制，使用内存映射文件依然有着极具说服力的理由。最主要的一点是，这类文件天生就是“持久化存储”，这意味着应用程序如果使用内存映射文件，就不必为数据编写冗长的 `load()`/`save()` 函数了。不过，所有二进制数据都是以平台相关的方式（比如字节序）写入的，因此这些文件很可能不具备跨平台可移植性。

## 小结

内存映射文件非常有用，尤其是在那些不支持共享内存段的系统上。事实上，这两者在绝大多数方面都非常相似。（而且内存映射文件还会同步到磁盘上，这甚至可能算是个优点，对吧？）配合文件锁或信号量，内存映射文件中的数据可以非常轻松地在多个进程间共享。

# Unix 套接字

还记得 FIFO 吗？还记得它们就像管道一样，只能单向发送数据吗？要是你能像使用套接字（socket）那样双向收发数据，岂不是妙哉？

好吧，别再干盼着了，答案就在眼前：Unix 域套接字（Unix Domain Sockets）！万一你还在纳闷什么是套接字，简单来说，它就是一根双向通信管道，可以用于各种不同“域（domain）”中的通信。套接字最常见的通信域之一是因特网（Internet），但我们在这里不谈那个。我们要谈的是 Unix 域中的套接字；也就是说，用于同一台 Unix 系统上不同进程间通信的套接字。

Unix 套接字使用了许多与因特网套接字相同的函数调用，我在本文中不会逐一详述用到的所有调用。如果某个调用的说明显得过于笼统（或者你本来就想多学点因特网套接字的知识），我随便推荐一本《Beej’s Guide to Network Programming using Internet Sockets》[^57]。我私下认识那本书的作者。

## 概述

正如我之前所说，Unix 套接字就像双向的 FIFO。不过，所有的数据通信都将通过套接字接口进行，而不是通过文件接口。尽管 Unix 套接字在文件系统中也表现为一个特殊文件（就像 FIFO 一样），但你不会使用 `open()` 和 `read()`——而是要使用 `socket()`、`bind()`、`recv()` 等函数。

使用套接字编程时，你通常会编写服务器程序和客户端程序。服务器会静静地监听来自客户端的传入连接并加以处理。这与因特网套接字的情况非常相似，只是存在一些细微的差别。

例如，在描述你想使用哪个 Unix 套接字（也就是代表该套接字的特殊文件路径）时，你需要使用 `struct sockaddr_un`，它包含以下字段：

```c
struct sockaddr_un {
    unsigned short sun_family;  /* AF_UNIX */
    char sun_path[108];
}
```

你将把这个结构体传给 `bind()` 函数，由它将一个套接字描述符（也就是一个文件描述符）与某个特定文件（文件名存放在 `sun_path` 字段中）关联起来。

## 如何编写服务器

为了不陷入过多细节，我会先概述一下服务器程序通常需要经历的步骤。顺便，我会试着实现一个“回显服务器（echo server）”，它所做的就是把套接字上收到的所有内容原样发回去。

以下是服务器端的步骤：

1. **调用 `socket()`**：传入适当的参数调用 `socket()` 来创建 Unix 套接字：

  ```c
  unsigned int s, s2;

  struct sockaddr_un remote, local = {
      .sun_family = AF_UNIX,
      // .sun_path = SOCK_PATH,  // Can't do assignment to an array
  };

  int len;

  s = socket(AF_UNIX, SOCK_STREAM, 0);
  ```

  第二个参数 `SOCK_STREAM` 告诉 `socket()` 创建一个流式套接字（stream socket）。是的，Unix 域也支持数据报套接字（`SOCK_DGRAM`），但我这里只打算讲流式套接字。好奇的读者可以查阅《Beej’s Guide to Network Programming》[^58]，里面对无连接数据报套接字的精彩讲解完全适用于 Unix 套接字。唯一的变化就是你现在用的是 `struct sockaddr_un`，而不是 `struct sockaddr_in`。

  再提醒一句：所有这些调用在出错时都会返回 `-1`，并设置全局变量 `errno` 来反映具体出了什么问题。务必做好错误检查。

1. **调用 `bind()`**：你已经从 `socket()` 调用拿到了一个套接字描述符，现在需要把它绑定到 Unix 域中的一个地址上。（如前所述，这个地址就是磁盘上的一个特殊文件。）

  ```c
  strcpy(local.sun_path, "/home/beej/mysocket");
  unlink(local.sun_path);
  len = strlen(local.sun_path) + sizeof(local.sun_family);

  bind(s, (struct sockaddr *)&local, len);
  ```

  这会把套接字描述符 `s` 与 Unix 套接字地址 `/home/beej/mysocket` 关联起来。注意我们在调用 `bind()` 之前先调用了 `unlink()`，以便在套接字文件已存在时将其删除。如果该文件已经存在，你会收到一个 `EINVAL` 错误。

1. **调用 `listen()`**：这一步指示套接字开始监听来自客户端程序的传入连接：

  ```c
  listen(s, 5);
  ```

  第二个参数 `5` 表示在你调用下面的 `accept()` 之前，允许在队列中等待的传入连接数量。如果等待接受的连接数已经达到这个上限，后续尝试连接的客户端就会收到 `ECONNREFUSED` 错误。

1. **调用 `accept()`**：这一步会接受来自客户端的连接。该函数会返回*另一个套接字描述符*！旧的描述符依然继续监听新连接，而这个新的描述符则已经连接到了客户端：

  ```c
  len = sizeof(remote);
  s2 = accept(s, &remote, &len);
  ```

  当 `accept()` 返回时，`remote` 变量会被填入对端的 `struct sockaddr_un`，而 `len` 会被设为它的长度。描述符 `s2` 已经连接到客户端，随时可以进行 `send()` 和 `recv()`，正如《Network Programming Guide》[^59] 中所述。

1. **处理连接并循环回到 `accept()`**：通常你会在这里与客户端通信（我们这里只是把它发来的所有内容原样回显回去），然后关闭连接，再调用 `accept()` 接受新连接。

  ```c
  while (len = recv(s2, &buf, 100, 0), len > 0)
      send(s2, &buf, len, 0);

  /* loop back to accept() from here */
  ```

1. **关闭连接**：你可以调用 `close()`，也可以调用 `shutdown`[^60] 来关闭连接。

铺垫了这么多，下面就是一个回显服务器 `echos.c`[^61] 的源代码。它所做的就是在某个 Unix 套接字（在本例中名为 `echo_socket`）上等待连接。

```c
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <string.h>
#include <sys/types.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>

#define SOCK_PATH "echo_socket"

int main(void)
{
    int s, s2, len;
    struct sockaddr_un remote, local = {
        .sun_family = AF_UNIX,
        // .sun_path = SOCK_PATH,  // Can't do assignment to an array
    };
    char str[100];

    if ((s = socket(AF_UNIX, SOCK_STREAM, 0)) == -1) {
        perror("socket");
        exit(1);
    }

    strcpy(local.sun_path, SOCK_PATH);
    unlink(local.sun_path);
    len = strlen(local.sun_path) + sizeof(local.sun_family);
    if (bind(s, (struct sockaddr *)&local, len) == -1) {
        perror("bind");
        exit(1);
    }

    if (listen(s, 5) == -1) {
        perror("listen");
        exit(1);
    }

    for(;;) {
        int done, n;
        printf("Waiting for a connection...\n");
        socklen_t slen = sizeof(remote);
        if ((s2 = accept(s, (struct sockaddr *)&remote, &slen)) == -1) {
            perror("accept");
            exit(1);
        }

        printf("Connected.\n");

        done = 0;
        do {
            n = recv(s2, str, sizeof(str), 0);
            if (n <= 0) {
                if (n < 0) perror("recv");
                done = 1;
            }

            if (!done)
                if (send(s2, str, n, 0) < 0) {
                    perror("send");
                    done = 1;
                }
        } while (!done);

        close(s2);
    }

    return 0;
}
```

如你所见，前面提到的所有步骤都包含在这个程序里了：调用 `socket()`，调用 `bind()`，调用 `listen()`，调用 `accept()`，然后进行一些网络 `send()` 和 `recv()` 操作。

## 如何编写客户端

总得有个程序去跟上面的服务器对话吧？不过客户端写起来要轻松得多，因为你不必折腾那些烦人的 `listen()` 或 `accept()`。具体步骤如下：

1. 调用 `socket()` 获取一个用于通信的 Unix 域套接字。
1. 用远端地址（也就是服务器正在监听的地址）填充一个 `struct sockaddr_un`，并将其作为参数调用 `connect()`。
1. 假设没有出错，你就已经连上对端了！尽情使用 `send()` 和 `recv()` 吧！

想看跟上面回显服务器通信的代码吗？小菜一碟，朋友们，这就是 `echoc.c`[^62]：

```c
#include <stdio.h>
#include <stdlib.h>
#include <errno.h>
#include <string.h>
#include <sys/types.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>

#define SOCK_PATH "echo_socket"

int main(void)
{
    int s, len;
    struct sockaddr_un remote = {
        .sun_family = AF_UNIX,
        // .sun_path = SOCK_PATH,  // Can't do assignment to an array
    };
    char str[100];

    if ((s = socket(AF_UNIX, SOCK_STREAM, 0)) == -1) {
        perror("socket");
        exit(1);
    }

    printf("Trying to connect...\n");

    strcpy(remote.sun_path, SOCK_PATH);
    len = strlen(remote.sun_path) + sizeof(remote.sun_family);
    if (connect(s, (struct sockaddr *)&remote, len) == -1) {
        perror("connect");
        exit(1);
    }

    printf("Connected.\n");

    /* size in fgets() includes the null byte */
    while(printf("> "), fgets(str, sizeof(str), stdin), !feof(stdin)) {
        if (send(s, str, strlen(str)+1, 0) == -1) {
            perror("send");
            exit(1);
        }

        if ((len=recv(s, str, sizeof(str)-1, 0)) > 0) {
            str[len] = '\0';
            printf("echo> %s", str);
        } else {
            if (len < 0) perror("recv");
            else printf("Server closed connection\n");
            exit(1);
        }
    }

    close(s);

    return 0;
}
```

在客户端代码中，你显然会发现初始化阶段只用到了区区几个系统调用：`socket()` 和 `connect()`。既然客户端不打算 `accept()` 任何传入连接，也就没必要调用 `listen()`。当然，客户端依然使用 `send()` 和 `recv()` 来传输数据。大致就是这样了。

## `socketpair()`——快速全双工管道

假如你想要一根 `pipe()`，但又希望用这一根管道就能让*两端同时*收发数据，该怎么办？因为普通管道是单向的（System V 中有例外），你做不到！不过办法还是有的：改用 Unix 域套接字，因为它们支持双向数据传输。

可这也太麻烦了吧！仅仅为了双向传点数据，就得把 `listen()`、`connect()` 那一大堆代码全写一遍！但你猜怎么着！你根本不用那么干！

没错，有一个堪称绝美的系统调用叫做 `socketpair()`，它贴心地直接返回一对*已经互相连接好的套接字*！你不需要做任何额外工作，拿到这俩套接字描述符马上就能用于进程间通信。

举个例子，我们来创建两个进程。第一个进程发一个 `char` 给第二个进程，第二个进程把这个字符转成大写再发回去。下面这段简单代码就是干这事的，名叫 `spair.c`[^63]（为了清晰起见省略了错误检查）：

```c
#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>
#include <errno.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/socket.h>

int main(void)
{
    int sv[2]; /* the pair of socket descriptors */
    char buf; /* for data exchange between processes */

    if (socketpair(AF_UNIX, SOCK_STREAM, 0, sv) == -1) {
        perror("socketpair");
        exit(1);
    }

    if (!fork()) {  /* child */
        read(sv[1], &buf, 1);
        printf("child: read '%c'\n", buf);
        buf = toupper(buf);  /* make it uppercase */
        write(sv[1], &buf, 1);
        printf("child: sent '%c'\n", buf);

    } else { /* parent */
        write(sv[0], "b", 1);
        printf("parent: sent 'b'\n");
        read(sv[0], &buf, 1);
        printf("parent: read '%c'\n", buf);
        wait(NULL); /* wait for child to die */
    }

    return 0;
}
```

确实，为了把一个字符转成大写，这开销有点奢侈，但真正重要的是这里展示出的简洁通信方式。

还有一点需要注意：`socketpair()` 同时接受一个协议域（`AF_UNIX`）和一个套接字类型（`SOCK_STREAM`）。它们可以是任何合法值，具体取决于你希望内核中的哪些例程来处理你的代码，以及你需要流式套接字还是数据报套接字。我之所以选择 `AF_UNIX` 套接字，是因为这是一篇讲 Unix 套接字的文档，而且听说它们比 `AF_INET` 套接字稍微快一点。

最后，你可能会好奇为什么我用的是 `write()` 和 `read()`，而不是 `send()` 和 `recv()`。呃，长话短说，我是犯懒了。你看，用这两个系统调用我就不用填 `send()` 和 `recv()` 所需要的 `flags` 参数了，反正我每次都是把它设为 0。当然，套接字描述符本质上和其他文件描述符没什么两样，所以它们对许多文件操作系调用都能正常响应。

# 更多 IPC 资源

## 书籍

以下几本书详细介绍了我在本指南中讨论过的一些方法，以及 Unix 的具体细节：

Bach, Maurice J. *The Design of the UNIX Operating System*. Published by Prentice-Hall, 1986. ISBN 0132017997[^64].

W. Richard Stevens. *Unix Network Programming, volumes 1-2*. Published by Prentice Hall. ISBNs for volumes 1-2: 0131411551[^65], 0130810819[^66].

W. Richard Stevens. *Advanced Programming in the UNIX Environment*. Published by Addison Wesley. ISBN 0201433079[^67].

## 其他在线文档

**UNIX Network Programming Volume 2 主页**[^68]——包含 Stevens 那本绝世好书的源代码。

**The Linux Programmer’s Guide**[^69]——深入讲解 IPC 的章节。

**UNIX System Calls and Subroutines using C**[^70]——包含适量的 IPC 信息。

**The Linux Kernel**[^71]——介绍 Linux 内核如何实现 IPC。

## Linux 手册页

以下是 Linux 的手册页（man pages）。如果你运行的是其他风味的 Unix，请查阅你自己系统上的手册页，因为下面这些内容在你的系统上未必适用。

- `accept()`[^72]，
- `bind()`[^73]，
- `connect()`[^74]，
- `dup()`[^75]，
- `exec()`[^76]，
- `exit()`[^77]，
- `fcntl()`[^78]，
- `fileno()`[^79]，
- `fork()`[^80]，
- `ftok()`[^81]，
- `getpagesize()`[^82]，
- `ipcrm`[^83]，
- `ipcs`[^84]，
- `kill`[^85]，
- `kill()`[^86]，
- `listen()`[^87]，
- `lockf()`[^88]，
- `lseek()`[^89]（用于了解 `struct flock` 中的 `l_whence` 字段），
- `mknod`[^90]，
- `mknod()`[^91]，
- `mmap()`[^92]，
- `msgctl()`[^93]，
- `msgget()`[^94]，
- `msgsnd()`[^95]，
- `munmap()`[^96]，
- `open()`[^97]，
- `pipe()`[^98]，
- `ps`[^99]，
- `raise()`[^100]，
- `read()`[^101]，
- `recv()`[^102]，
- `semctl()`[^103]，
- `semget()`[^104]，
- `semop()`[^105]，
- `send()`[^106]，
- `shmat()`[^107]，
- `shmctl()`[^108]，
- `shmdt()`[^109]，
- `shmget()`[^110]，
- `sigaction()`[^111]，
- `signal()`[^112]，
- `signals`[^113]，
- `sigpending()`[^114]，
- `sigprocmask()`[^115]，
- `sigsetops`[^116]，
- `sigsuspend()`[^117]，
- `socket()`[^118]，
- `socketpair()`[^119]，
- `stat()`[^120]，
- `wait()`[^121]，
- `waitpid()`[^122]，
- `write()`[^123]。

## 脚注

[^1]: <https://beej.us/guide/bgnet>
[^2]: <https://beej.us/guide/bgipc>
[^3]: <https://beej.us/guide/bgipc/source/examples/fork1.c>
[^4]: 冷知识：当你在终端里运行一个前台程序时，按下 `CTRL-Z` 就会向该进程发送一个 `SIGSTOP` 信号，shell 会报告该进程已停止或挂起。之后如果你输入 `fg`，它就会把该进程切回前台，并向它发送 `SIGCONT` 信号，让它从中断的地方继续运行。
[^5]: <https://beej.us/guide/bgipc/source/examples/sigint.c>
[^6]: <https://en.wikipedia.org/wiki/Reentrancy_(computing)>
[^7]: <https://beej.us/guide/bgipc/source/examples/sigcount.c>
[^8]: <https://beej.us/guide/bgipc/source/examples/sigstrtok.c>
[^9]: 而且它用了 `write()`，因为 `printf()` 不是可重入的！
[^10]: <https://beej.us/guide/bgipc/source/examples/sigusr.c>
[^11]: <https://man.archlinux.org/man/sigaction.2>
[^12]: <https://man.archlinux.org/man/sigwait.3>
[^13]: <https://man.archlinux.org/man/sigwaitinfo.2>
[^14]: <https://man.archlinux.org/man/sigtimedwait.2>
[^15]: <https://man.archlinux.org/man/sigsuspend.2>
[^16]: <https://man.archlinux.org/man/sigpending.2>
[^17]: <https://man.archlinux.org/man/kill.2>
[^18]: <https://man.archlinux.org/man/raise.3>
[^19]: <https://man.archlinux.org/man/sigqueue.3>
[^20]: <https://man.archlinux.org/man/sigemptyset.3>
[^21]: <https://man.archlinux.org/man/sigfillset.3>
[^22]: <https://man.archlinux.org/man/sigaddset.3>
[^23]: <https://man.archlinux.org/man/sigdelset.3>
[^24]: <https://man.archlinux.org/man/sigismember.3>
[^25]: <https://man.archlinux.org/man/sigprocmask.2>
[^26]: <https://man.archlinux.org/man/sigaltstack.2>
[^27]: <https://man.archlinux.org/man/siginterrupt.3>
[^28]: <https://man.archlinux.org/man/sigsetjmp.3>
[^29]: <https://man.archlinux.org/man/siglongjmp.3>
[^30]: <https://man.archlinux.org/man/signal.2>
[^31]: 你可以在 `sa_flags` 中设置 `SA_NODEFER` 来覆盖这一默认行为，但那绝对是一条通往疯狂的不归路。
[^32]: 如果你在使用 POSIX 线程，请改用等价的 `pthread_sigmask()`，它按单个线程来管理阻塞信号集。
[^33]: <https://beej.us/guide/bgipc/source/examples/sigblock.c>
[^34]: <https://beej.us/guide/bgnet/>
[^35]: <https://beej.us/guide/bgnet/html/split/slightly-advanced-techniques.html#poll>
[^36]: <https://beej.us/guide/bgnet/html/split/slightly-advanced-techniques.html#select>
[^37]: <https://beej.us/guide/bgipc/source/examples/pipesig.c>
[^38]: <https://beej.us/guide/bgipc/source/examples/pselect.c>
[^39]: <https://beej.us/guide/bgipc/source/examples/pipe1.c>
[^40]: <https://beej.us/guide/bgipc/source/examples/pipe2.c>
[^41]: <https://beej.us/guide/bgipc/source/examples/pipe3.c>
[^42]: <https://beej.us/guide/bgipc/source/examples/speak.c>
[^43]: <https://beej.us/guide/bgipc/source/examples/tick.c>
[^44]: POSIX 规定 `PIPE_BUF` 至少为 512 字节，这就是你的可移植安全区。
[^45]: <https://beej.us/guide/bgipc/source/examples/lockdemo.c>
[^46]: <https://en.wikipedia.org/wiki/POSIX>
[^47]: <https://beej.us/guide/bgipc/source/examples/kirk.c>
[^48]: <https://beej.us/guide/bgipc/source/examples/spock.c>
[^49]: <https://beej.us/guide/bgipc/source/examples/semdemo.c>
[^50]: <https://beej.us/guide/bgipc/source/examples/semdemo.c>
[^51]: <https://beej.us/guide/bgipc/source/examples/semrm.c>
[^52]: 或者眼下流行的任何让人上瘾的 FPS 游戏。
[^53]: <https://en.wikipedia.org/wiki/Concurrency>
[^54]: <https://beej.us/guide/bgipc/source/examples/shmdemo.c>
[^55]: <https://beej.us/guide/bgipc/source/examples/mmapdemo.c>
[^56]: <https://beej.us/guide/bgipc/source/examples/mmap_anon.c>
[^57]: <https://beej.us/guide/bgnet>
[^58]: <https://beej.us/guide/bgnet>
[^59]: <https://beej.us/guide/bgnet>
[^60]: <https://man.archlinux.org/man/shutdown.2>
[^61]: <https://beej.us/guide/bgipc/source/examples/echos.c>
[^62]: <https://beej.us/guide/bgipc/source/examples/echoc.c>
[^63]: <https://beej.us/guide/bgipc/source/examples/spair.c>
[^64]: <https://beej.us/guide/url/unixdesign>
[^65]: <https://beej.us/guide/url/unixnet1>
[^66]: <https://beej.us/guide/url/unixnet2>
[^67]: <https://beej.us/guide/url/advunix>
[^68]: <http://www.kohala.com/start/unpv22e/unpv22e.html>
[^69]: <http://tldp.org/LDP/lpg/node7.html>
[^70]: <https://users.cs.cf.ac.uk/Dave.Marshall/C/>
[^71]: <https://tldp.org/LDP/tlk/ipc/ipc.html>
[^72]: <https://man.archlinux.org/man/accept.2>
[^73]: <https://man.archlinux.org/man/bind.2>
[^74]: <https://man.archlinux.org/man/connect.2>
[^75]: <https://man.archlinux.org/man/dup.2>
[^76]: <https://man.archlinux.org/man/exec.2>
[^77]: <https://man.archlinux.org/man/exit.2>
[^78]: <https://man.archlinux.org/man/fcntl.2>
[^79]: <https://man.archlinux.org/man/fileno.3>
[^80]: <https://man.archlinux.org/man/fork.2>
[^81]: <https://man.archlinux.org/man/ftok.3>
[^82]: <https://man.archlinux.org/man/getpagesize.2>
[^83]: <https://man.archlinux.org/man/ipcrm.8>
[^84]: <https://man.archlinux.org/man/ipcs.8>
[^85]: <https://man.archlinux.org/man/kill.1>
[^86]: <https://man.archlinux.org/man/kill.2>
[^87]: <https://man.archlinux.org/man/listen.2>
[^88]: <https://man.archlinux.org/man/lockf.2>
[^89]: <https://man.archlinux.org/man/lseek.2>
[^90]: <https://man.archlinux.org/man/mknod.1>
[^91]: <https://man.archlinux.org/man/mknod.2>
[^92]: <https://man.archlinux.org/man/mmap.2>
[^93]: <https://man.archlinux.org/man/msgctl.2>
[^94]: <https://man.archlinux.org/man/msgget.2>
[^95]: <https://man.archlinux.org/man/msgsnd.2>
[^96]: <https://man.archlinux.org/man/munmap.2>
[^97]: <https://man.archlinux.org/man/open.2>
[^98]: <https://man.archlinux.org/man/pipe.2>
[^99]: <https://man.archlinux.org/man/ps.1>
[^100]: <https://man.archlinux.org/man/raise.3>
[^101]: <https://man.archlinux.org/man/read.2>
[^102]: <https://man.archlinux.org/man/recv.2>
[^103]: <https://man.archlinux.org/man/semctl.2>
[^104]: <https://man.archlinux.org/man/semget.2>
[^105]: <https://man.archlinux.org/man/semop.2>
[^106]: <https://man.archlinux.org/man/send.2>
[^107]: <https://man.archlinux.org/man/shmat.2>
[^108]: <https://man.archlinux.org/man/shmctl.2>
[^109]: <https://man.archlinux.org/man/shmdt.2>
[^110]: <https://man.archlinux.org/man/shmget.2>
[^111]: <https://man.archlinux.org/man/sigaction.2>
[^112]: <https://man.archlinux.org/man/signal.2>
[^113]: <https://man.archlinux.org/man/signal.7>
[^114]: <https://man.archlinux.org/man/sigpending.2>
[^115]: <https://man.archlinux.org/man/sigprocmask.2>
[^116]: <https://man.archlinux.org/man/sigsetopts.2>
[^117]: <https://man.archlinux.org/man/sigsuspend.2>
[^118]: <https://man.archlinux.org/man/socket.2>
[^119]: <https://man.archlinux.org/man/socketpair.2>
[^120]: <https://man.archlinux.org/man/stat.2>
[^121]: <https://man.archlinux.org/man/wait.2>
[^122]: <https://man.archlinux.org/man/waitpid.2>
[^123]: <https://man.archlinux.org/man/write.2>
