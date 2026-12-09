# Beej C 语言编程指南：标准库参考手册

> **Beej's Guide to C Programming — Library Reference**  
> 作者：Brian "Beej Jorgensen" Hall  
> 版本：v0.9.13（2026年10月15日）

# 前言

大门缓缓吱呀推开，映入眼帘的是一条幽深的长廊，里面堆满了尘封的典籍与秘传……

好吧，我承认，可能没那么夸张。

不过你确实找到了《Beej 的 C 语言编程指南》的**库参考手册**（Library Reference）部分！

这不是一本入门教程，而是一套完整的参考手册页（或者用 Unix 黑客们爱说的话，叫 man pages），详尽地定义了 C 标准库中的每一个函数，并附有示例代码。

> “先生，这本书收录了我们敬爱的语言中的每一个词。”  
> “每一个词吗，先生？”  
> “每一个词，先生！”  
> “啊，既然如此，先生，希望您不会介意我向博士献上我最热烈的祝贺词（contrafribularities）。”  
> ——《黑爵士》（Blackadder）调侃塞缪尔·约翰逊博士（Dr. Samuel Johnson）

事实上，本指南确实略去了一小部分函数，最显著的就是所有可选的“安全”函数（带 `_s` 后缀的那些）。

但你平时大概率会用到的所有内容，这里全都涵盖了，而且都配有示例。

大概吧。

## 读者对象

本指南面向至少对 C 语言有一定熟练程度的读者。

如果你还不属于这类人，但很想成为这类人，我可以毫无私心地全心推荐《Beej 的 C 语言编程指南》[^1]一书——凡是互联网有售之处，均可免费获取。

## 如何阅读本书

利用目录或索引找到你想查的函数或分类。

然后端上一碗你最爱的麦片，大快朵颐地享用这些美味至极的文字吧。

## 平台与编译器

我会尽量坚持使用纯正老派的 ISO 标准 C[^2]。嗯，至少绝大部分时候是这样。偶尔我可能会心血来潮聊一聊 POSIX[^3] 之类的东西，到时候再看吧。

Unix 用户（如 Linux、BSD 等）可以试着在命令行运行 `cc` 或 `gcc`——你的系统里可能已经装好编译器了。如果没有，请查询你所用发行版安装 `gcc` 或 `clang` 的方法。

Windows 用户可以看看 Visual Studio Community[^4]。或者，如果你想获得更接近 Unix 的体验（强烈推荐！），可以安装 WSL[^5] 和 `gcc`。

Mac 用户需要安装 XCode[^6]，特别是其中的命令行工具（command line tools）。

市面上的编译器五花八门，几乎所有编译器都适用于本书。此外，C++ 编译器也能编译很多（但不是全部！）C 代码。只要条件允许，最好还是使用正牌的 C 编译器。

## 官方主页

本文档的官方地址是 `https://beej.us/guide/bgclr/`[^7]。以前这里还有一段关于从奇科州立大学（我的母校）的电脑上迁移出去的说明，但那大概是几百亿年前的事了，那段话之所以一直留在这里，纯粹是因为我从《网络编程指南》里直接复制过来，[喘口气] 看来我已经很久没把那本书从头到尾重读一遍了。

全剧终。

## 邮件政策

我通常很乐意通过邮件解答问题，所以欢迎随时来信，但我无法保证每封必复。我平时生活挺忙的，有时候实在抽不出空来回答你的问题。遇到这种情况，我通常会直接删掉邮件。请别往心里去；我只是实在没有时间给出你所需要的详尽解答。

一般来说，问题越复杂，我回复的可能性就越低。如果你在发邮件前能先缩小问题范围，并务必附上所有相关信息（比如平台、编译器、你收到的报错信息，以及任何你觉得有助于我排查问题的线索），得到回复的几率就会大得多。

如果你没收到回复，不妨自己再多折腾折腾，试着找找答案；要是依然百思不得其解，那就带着你新发现的线索再给我写信，希望到那时信息就足够让我帮上忙了。

好啦，唠叨完该怎么给我写信、不该怎么写信之后，我还想说一句：这些年来本指南收获了那么多赞誉，我打心底里感激大家。这对我来说是莫大的鼓舞，听说它派上了好用途，我也非常开心！:-) 谢谢你们！

## 镜像站点

无论公开还是私有，都非常欢迎你镜像本站。如果你搭建了公开镜像并希望我在主页上添加链接，请发邮件告诉我：`beej@beej.us`。

## 译者须知

如果你想把本指南翻译成其他语言，请写信到 `beej@beej.us`，我会在主页上放上你的译本链接。你完全可以在译本中署上自己的名字和联系方式。

请注意下文“版权与分发”一节中的许可协议限制。

## 版权与分发

《Beej 的 C 语言编程指南——库参考手册》（*Beej's Guide to C Programming—Library Reference*）版权所有 © 2021 Brian “Beej Jorgensen” Hall。

除下文针对源代码和译本的特别例外条款外，本作品采用知识共享“署名-非商业性使用-禁止演绎 3.0”（Creative Commons Attribution-Noncommercial-No Derivative Works 3.0）许可协议授权。要查看本许可协议的副本，请访问 `https://creativecommons.org/licenses/by-nc-nd/3.0/`，或致信 Creative Commons, 171 Second Street, Suite 300, San Francisco, California, 94105, USA。

针对许可协议中“禁止演绎”条款的一项特别例外如下：本指南可以自由翻译为任何语言，前提是翻译准确，且完整重印整本指南。译本适用与原版指南相同的许可限制。译本中也可以包含译者的姓名和联系方式。

本文档中展示的 C 源代码特此释入公共领域（public domain），完全不受任何许可协议限制。

我们自由鼓励教育工作者向学生推荐或提供本指南的副本。

如需更多信息，请联系 `beej@beej.us`。

## 致谢

写这些指南最难的地方在于：

- 把相关知识学得足够透彻，才能讲得明白
- 琢磨出最清晰易懂的讲解方式——这似乎是一个永无止境的迭代过程
- 把自己摆在所谓“权威”的位置上，其实我不过是个普通人，跟大家一样都在努力把这一切搞明白
- 在那么多其他事情分散注意力的时候依然坚持写下去

在这个过程中，有许多人帮了我一把，我想向所有让这本书得以问世的人们致谢。

- 互联网上每一位决定以各种形式分享自己知识的人。教学信息的自由共享，正是互联网如此美妙的原因。
- `cppreference.com`[^8] 的志愿者们，他们架起了从标准规范通往现实世界的桥梁。
- `comp.lang.c`[^9] 和 `r/C_Programming`[^10] 上热心又博学的朋友们，帮我啃下了这门语言里最硬的骨头。
- 每一位提交勘误和 Pull Request 的朋友，无论是指正误导性的说明还是捉出拼写错误。

谢谢大家！♥

# C 语言

本章只是快速浏览一下 C 语言动物园里那些时髦又有趣的语法亮点、关键字以及各种奇珍异兽。

## 基础知识

要看懂下面的示例，你需要先了解这几件事。

### 注释

C 语言中的单行注释以 `//` 开头，一直延续到行尾。

多行注释以 `/*` 开始，直到遇到闭合的 `*/` 结束。

### 分隔符

C 语言中的表达式用分号（`;`）分隔。分号通常出现在行尾。

### 表达式

凡是不是关键字或其他保留标点符号的东西，通常都是表达式。可以把它想象成“包含函数调用的数学运算”。

### 语句

想想 `if`、`while` 之类——也就是可执行的关键字。

### 布尔值

抛开 `bool` 类型不谈，零为假（false），非零为真（true）。

### 代码块

多条表达式和流程控制关键字可以打包进一个代码块里，它由 `{` 开始，接着是一条或多条表达式或语句，最后以 `}` 结束。

### 代码示例

这些示例意在展示各种语句的基本用法，但并非包罗万象的完整范例。

在下面的示例中，凡是既可以放表达式也可以放语句的地方，都会用 `code` 这个词来占位。

## 运算符

### 算术运算符

算术运算符包括：`+`、`-`、`*`、`/`、`%`（取余）。

如果所有操作数都是整数，除法就是整数除法；否则结果为浮点数。

你还可以在表达式前面加上 `-` 来取反。（也可以在前面加上 `+`——这在数学上什么也不做，但会促使该表达式执行“常规算术转换”（Usual Arithmetic Conversions）。）

### 前置与后置自增与自减

后置自增（`++`）和后置自减（`--`）运算符（放在变量后面）会在表达式的其余部分求值完毕后再执行自增或自减。

```c
int x = 10;
int y = 20;
int z = 30;

int w = (x++) + (y--) + (z++);

print("%d %d %d %d\n", x, y, z, w); // 11 19 31 60
```

前置自增（`++`）和前置自减（`--`）运算符（放在变量前面）会在表达式的其余部分求值之前就先执行自增或自减。

```c
int x = 10;
int y = 20;
int z = 30;

int w = (++x) + (--y) + (++z);

print("%d %d %d %d\n", x, y, z, w); // 11 19 31 61
```

### 比较运算符

以下所有运算符都返回一个布尔真值或假值。

小于、大于和等于分别是：`<`、`>`、`==`。

小于等于和大于等于是 `<=` 和 `>=`。

不等于是 `!=`。

### 指针运算符

在指针变量前面加 `*` 会对该变量解引用（dereference）。

在变量前面加 `&` 会取得该变量的地址。

`+` 和 `-` 算术运算符可用于指针，以进行指针算术运算。

### 结构体与联合体运算符

点运算符（`.`）可以从 `struct` 或 `union` 中取出字段的值。

箭头运算符（`->`）可以从指向 `struct` 或 `union` 的指针中取出字段的值。假设 `p` 正是这样一个指针，下面两行是等价的：

```c
(*p).bar;
p->bar;
```

### 数组运算符

方括号运算符可以引用数组中的某个值：

```c
a[10] = 99;
```

这其实是指针算术与解引用的语法糖。上面那行等价于：

```c
*(a + 10) = 99;
```

### 位运算符

按位右移：`>>`，按位左移：`<<`。

```c
int i = x << 3; // 左移 3 位
```

对有符号值执行右移时是否进行符号扩展，取决于具体实现（implementation-defined）。

按位与、或、非和异或分别是 `&`、`|`、`~` 和 `^`。

### 赋值运算符

单独的 `=` 是最基本的赋值运算符。

此外还有复合赋值运算符，相当于简写形式。例如，下面两行基本等价：

```c
x = x + 1;
x += 1;
```

许多其他运算符都有对应的复合赋值运算符。

算术类：`+=`、`-=`、`*=`、`/=` 和 `%=`。

位运算类：`|=`、`&=`、`~=` 和 `^=`。

### `sizeof` 运算符

这是一个编译期运算符，用于获取其参数类型的字节大小。它只看表达式的类型，并不会对表达式求值。`sizeof` 适用于任何类型，包括用户自定义的复合类型。

其返回类型是整数类型 `size_t`。

```c
float f;
size_t x = sizeof f;

printf("f is %zu bytes\n", x);
```

你也可以把裸类型名放进括号里直接传给它：

```c
size_t x = sizeof(int);

printf("int is %zu bytes\n", x);
```

### 类型转换

你可以通过强制类型转换，把一个表达式强行转成另一种类型（在合情合理的范围内）。

只需把新类型名放在括号里即可。

这里我们在执行除法之前，强行把子表达式 `x` 转换成了 `float` 类型[^11]。这会让原本的整数除法变成浮点数除法。

```c
int x = 17;
int y = 2;

float f = (float)x / y;
```

### `_Alignof` 运算符

你可以用编译期运算符 `_Alignof` 获取任何类型的字节对齐要求。如果你包含了 `<stdalign.h>`，就可以直接用 `alignof` 代替。

任何类型都可以作为该运算符的参数，且必须用括号括起来。与 `sizeof` 不同，它的参数不能是表达式。

```c
printf("Alignment of int is %zu\n", alignof(int));
```

### 逗号运算符

你可以用逗号分隔多个子表达式，它们会从左到右依次求值，而整个表达式的值等于最后一个逗号后面那个子表达式的值。

```c
int x = (1, 2, 3); // 给 x 赋值 3 的傻办法
```

它通常用在循环的各个子句中。例如，我们可以在 `for` 循环里同时做多个赋值，并写出多个步进表达式，如下所示：

```c
for (i = 2, j = 10; i < 100; i++, j += 4) { ... }
```

## 类型说明符

整数类型按容量从小到大依次为：`char`、`short`、`int`、`long`、`long long`。

任何整数类型前面都可以加上 `signed`（除 `char` 外默认如此）或 `unsigned`。

`char` 究竟是有符号还是无符号，取决于具体实现。

浮点类型按精度从低到高依次为：`float`、`double`、`long double`。

`void` 是一种表示“无类型”的类型。

`_Bool` 是布尔类型。在 C23 中它变成了 `bool`。更早版本的 C 必须包含 `<stdbool.h>` 才能使用 `bool`。

`_Complex` 与浮点类型配对使用时，表示复数浮点类型。包含 `<complex.h>` 后可以改用 `complex`。

```c
complex float x = 1.2 + 2.3*I;
complex double y = 1.2 + 2.3*I;
```

`_Imaginary` 是一个可选关键字，与浮点类型配对时用于指定虚数类型（复数的虚部）。包含 `<complex.h>` 后可以改用 `imaginary`。GCC 和 clang 都不支持这个特性。

```c
imaginary float f = 2.3*I;
```

`_Generic` 是一种类型“分发开关”，允许你在编译期根据数据的类型生成不同的代码。

## 常量类型

你可以将常量声明为特定类型（尽管实际类型可能更大）。在下面的示例中，对于无限定后缀，大小写无关紧要，而且 `U` 放在 `L` 或 `LL` 前面或后面都可以。

| 常量 | 类型 |
| --- | --- |
| `123` | `int` 或更大类型 |
| `123L` | `long int` 或更大类型 |
| `123LL` | `long long int` |
| `123U` | `unsigned int` 或更大类型 |
| `123UL` | `unsigned long int` 或更大类型 |
| `123ULL` | `unsigned long long int` |
| `123.4F` | `float` |
| `123.4` | `double` |
| `123.4L` | `long double` |
| `'a'` | `char` |
| `"hello, world"` | `char*`（字符串） |

你也可以用其他进制来表示常量：

| 常量 | 进制 |
| --- | --- |
| `123` | 十进制 |
| `0x123` | 十六进制 |
| `0123` | 八进制 |

你还可以用十进制科学计数法表示浮点常量：

| 常量 | 值 |
| --- | --- |
| `1.2e3` | $1.2 \times 10^3$ |

甚至还能用十六进制写浮点数！只不过这种情况下指数部分仍然是十进制，且底数是 2 而不是 10：

| 常量 | 值 |
| --- | --- |
| `0x1.2p3` | `0x1.2` $\times 2^3$ |

## 复合类型

### `struct` 类型

你可以用 `struct` 把其他类型组合成一个复合类型，然后声明该类型的变量。

```c
struct animal {
    char *name;
    int leg_count;
};

struct animal a;
struct animal b = {"goat", 4};
struct animal c = {.name="goat", .leg_count=4};
```

访问成员使用点运算符（`.`）；如果变量是指向 `struct` 的指针，则使用箭头运算符（`->`）。

```c
struct animal *p = &b; // 上面定义的 b

printf("%d\n", b.leg_count);
printf("%d\n", p->leg_count);
```

### `union` 类型

联合体的用法和 `struct` 类似，只不过同一时间你只能使用其中一个字段。（所有字段共用同一块内存区域。）

```c
union dt {
    float distance;
    int time;
};

union dt a;
union dt b = {6};           // 初始化第一个字段 "distance"
union dt c = {.distance=6}; // 初始化 "distance"
union dt d = {.time=6};     // 初始化 "time"
```

访问成员使用点运算符（`.`）；如果变量是指向 `union` 的指针，则使用箭头运算符（`->`）。

```c
union dt *p = &b;

printf("%d\n", b.time);
printf("%d\n", p->time);
```

### `enum` 类型

它为你提供了一种带类型的具名整数常量定义方式。这些常量可用于 `switch()`、作为数组大小，或用在任何其他需要常量值的地方。

按惯例，枚举名通常全部大写。

```c
enum animal {
    ANTELOPE,
    BADGER,
    CAT,
    DOG,
    ELEPHANT,
    FISH
};

enum animal a = CAT;

if (a == CAT)
    printf("The animal is a cat.\n");
```

这些名字对应的数值从 0 开始依次递增。（在上面的例子中，`DOG` 的值是 `3`。）

你可以通过显式指定整数来覆盖默认数值。后续的枚举值会从指定的值开始递增。

```c
enum animal {
    ANTELOPE = 4,
    BADGER,       // 将为 5
    CAT,          // 将为 6
    DOG = 3,
    ELEPHANT,     // 将为 4
    FISH          // 将为 5
};
```

如上所示，重复的值并不非法，但实用价值可能很有限。

## 初始化器

初始化只能在定义变量时进行，不能放在别处。

初始化基本类型：

```c
int x = 12;
float y = 1.2;
char c = 'a';
char *s = "Hello, world!";
```

初始化数组类型：

```c
int a[3] = {1,2,3};
int a[] = {1,2,3}; // 等同于 a[3]

int a[3] = {1, 2}; // 等同于 {1, 2, 0}
int a[3] = {1};    // 等同于 {1, 0, 0}
int a[3] = {0};    // 等同于 {0, 0, 0}
```

初始化指针类型：

```c
int q;
int *p = &q;
```

初始化 `struct`：

```c
struct s {
    int a;
    float b;
};

struct s x0 = {1, 2.2};          // 按顺序初始化字段

struct s x0 = {.a=1, .b=2.2};    // 按名称初始化字段
struct s x0 = {.b=2.2, .a=1};    // 效果相同

struct s x0 = {.b=2.2};          // 其他所有字段均初始化为 0
struct s x0 = {.b=2.2, .a-=0};   // 效果相同
```

初始化 `union`：

```c
union u {
    int a;
    float b;
};

union u x0 = {1};           // 初始化第一个字段（a）

union u x0 = {.a=1};        // 按名称初始化字段
union u x0 = {.b=2.2};

//union u x0 = {1, 2};          // 非法
//union u x0 = {.a=1, .b=2};    // 非法
```

## 复合字面量

你可以在 C 语言中声明“无名”对象。当你需要把一个 `struct` 传给函数、且它在其他地方根本不需要名字时，这招特别顺手。

写法是把类型名放在括号里，后面紧跟一个初始化器来构造该对象。

下面是一个把复合字面量传给函数的例子。注意 `main()` 里并没有定义 `struct s` 变量：

```c
#include <stdio.h>

struct s {
    int a, b;
};

int add(struct s x)
{
    return x.a + x.b;
}

int main(void)
{
    int t = add((struct s){.a=2, .b=4}); // <-- 就是这里

    printf("%d\n", t);
}
```

复合字面量的生命周期与它所在的作用域相同。

你也可以对复合字面量取地址，从而传递指向它的指针：

```c
foo(&(struct s){1, 2});
```

## 类型别名

为了图方便或做抽象，你可以为类型起一个别名。

这里我们定义一个名为 `time_counter` 的新类型，它其实就是 `int`。它的用法与 `int` 完全一样，只不过是 `int` 的一个别名罢了。

```c
typedef int time_counter;

time_counter t = 3490;
```

它同样适用于 `struct` 或 `union`：

```c
struct foo {
    int bar;
    float baz;
};

typedef struct foo funtype;

funtype f = {1, 2}; // "funtype" 是 "struct foo" 的别名
```

也可以内联使用，不管 `struct` 或 `union` 有名还是无名都行：

```c
typedef struct {
    int bar;
    float baz;
} funtype;

funtype f = {1, 2}; // "funtype" 是这个匿名 struct 的别名
```

## 其他类型相关说明符

你可以利用这些说明符和限定符，给编译器提供更多关于类型应具备何种特性的提示。

### 存储类说明符

它们可以放在类型前面，进一步指明该类型变量的使用方式。

```c
auto int a
register int a
static int a
extern int a
thread_local int a
```

`auto` 是默认选项，所以基本上没人写它。它表示自动存储期（比如局部变量在离开作用域时会自动释放）。在 C23 中，这个关键字的含义改成了类似 C++ 的类型推导。

`register` 表示访问该变量应尽可能快。它会限制变量的某些用法，从而给编译器提供优化机会。日常编程中很少见。

`static` 在函数作用域内表示该变量的值在多次函数调用之间保持持久；在文件作用域内则表示该变量在当前源文件之外不可见。

`extern` 表示该变量引用的是在另一个源文件中声明的变量。

`_Thread_local` 表示每个线程都各自拥有该变量的一份独立副本。如果包含了 `<threads.h>`，就可以使用 `thread_local`。

### 类型限定符

它们可以放在类型前面，进一步指明该类型变量的使用方式。

```c
const int a
const int *p
int * const p
const int * const p
int * restrict p
volatile int a
atomic int a
```

`const` 表示该值不可修改。你也可以把它用在指针上：

```c
const int a = 10;          // 不能修改 "a"

const int *p = &b          // 不能修改 "p" 所指向的对象（"b"）
int *const p = &b          // 不能修改 "p"
const int *const p = &b    // 既不能修改 "p"，也不能修改它所指向的对象
```

指针上的 `restrict` 表示只有这一个指针指向目标对象，从而让编译器放开手脚做一些优化。

`volatile` 表示变量中的值随时可能发生变化，因此每次都应从内存中重新加载，而不应缓存在寄存器里。通常用于内存映射硬件（memory-mapped hardware）。

`_Atomic`（如果包含 `<stdatomic.h>` 则可用 `atomic`）告诉编译器，对该类型的读写必须以原子方式完成。（具体实现可能会根据平台和类型使用锁来达成。）

#### C23 限定伪类型：`QVoid*`、`QChar*` 等

C23 中有一些泛型函数：只要传入的某个参数带有 `const` 限定，它们就会返回带 `const` 限定的类型；否则不带。

标准规范为此发明了一种假类型，在前面加上大写的 `Q`（代表“qualified”，即“限定的”）。这不是真正的类型，无法通过编译——它纯粹是为了写文档用的。

这些伪类型包括：

- `QVoid *`
- `QChar *`
- `QWchar_t *`

例如，在字符串中查找字符的 `strchr()` 函数，在规范中的原型长这样：

```c
QChar *strchr(QChar *s, int c);
```

这到底是什么意思呢？简单说，就是如果 `s` 的类型是 `const char *`，那么函数的返回类型也会是 `const char *`。

如果 `s` 仅仅是 `char *`，那么函数的返回类型也仅仅是 `char *`。

换句话说，`s` 的 `const` 属性会在返回值中得以保留。

换个角度看，下面这一行：

```c
QChar *strchr(QChar *s, int c);
```

就等同于：

```c
char *strchr(char *s, int c);
const char *strchr(const char *s, int c);
```

省流版（TLDR）：以后看到这种写法，把开头的 `Q` 去掉，再把下一个字母改成小写，就完事了。

### 函数说明符

它们用于函数，为编译器提供额外的指导。

`_Noreturn` 表示函数永远不会返回——它要么永远运行下去，要么直接退出整个程序。如果包含了 `<stdnoreturn.h>`，可以改用 `noreturn`。

`inline` 表示调用该函数应尽可能快。其意图是将函数代码内联展开，以消除函数调用与返回的开销。编译器把 `inline` 视作建议，而非强制要求。

### 对齐说明符

你可以用 `_Alignas` 强制指定变量在内存中的对齐方式。如果包含了 `<stdalign.h>`，可以改用 `alignas`。

`alignas(0)` 没有任何效果。

```c
alignas(16) int a = 12;   // 16 字节对齐
alignas(long) int b = 34; // 与 "long" 相同的对齐方式
```

## `if` 语句

```c
if (boolean_expression) code;

if (boolean_expression) {
    code;
    code;
    code;
}

if (boolean_expression) {
    code;
    code;
} else
    code;

if (boolean_expression) {
    code;
    code;
} else if {
    code;
    code;
    code;
} else {
    code;
}
```

## `for` 语句

经典的 `for` 循环。

括号里的内容由分号隔开，分为三个部分：

- 初始化部分，仅执行一次。
- 循环体进入条件，每次进入循环体之前都会求值。
- 步进表达式，每次执行完循环体之后求值。

例如，将 `i` 初始化为 `0`，只要 `i < 10` 就进入循环体，且每次迭代结束后将 `i` 自增：

```c
for (i = 0; i < 10; i++) {
    code;
    code;
    code;
}
```

你可以通过指定类型来声明仅在循环内部有效的局部变量：

```c
for (int i = 0; i < 10; i++) {
    code;
    code;
}
```

还可以用逗号运算符把表达式分成多个部分：

```c
for (i = 0, j = 5; i < 10; i++, j *= 3) {
    code;
    code;
}
```

## `while` 语句

如果布尔表达式为假，这个循环一次都不会进入。继续条件的判断发生在进入循环体之前。

```c
while (boolean_expression) code;

while (boolean_expression) {
    code;
    code;
}
```

## `do`-`while` 语句

即便布尔表达式为假，这个循环也至少会执行一次。继续条件的判断要等到循环体执行完毕后才进行。

```c
do code while (boolean_expression);

do {
    code;
    code;
} while (boolean_expression);
```

## `switch` 语句

根据表达式的值执行相应操作。用来匹配的各个 `case` 必须是常量值。

如果存在可选的 `default` 分支，那么在所有 `case` 都不匹配时就会执行它。各个 `case` 周围不需要加花括号。

```c
switch (expression) {
    case constant:
        code;
        code;
        break;

    case constant:
        code;
        code;
        break;

    default:
        code;
        break;
}
```

如果 `switch` 中最后一个分支后面已经没有其他 `case` 了，末尾的 `break` 就可以省略。

如果没有写 `break`，执行流就会“贯穿”（fall through）到下一个 `case`。最好在那里留一行注释说明这是有意为之，免得其他开发者恨死你。

```c
switch (expression) {
    case constant:
        code;
        code;
        // 故意贯穿！

    case constant:
        code;
        break;
}
```

## `break` 语句

它用于跳出 `switch` 分支，也可以跳出任何循环。

```c
while (boolean_expression) {
    code;

    if (boolean_expression)
        break;

    code;
}
```

## `continue` 语句

它用于提前结束本次循环迭代，跳过循环体剩余部分，直接进入下一次继续条件的判断。

```c
while (boolean_expression) {
    code;
    code;

    if (boolean_expression_2)
        continue;

    // 如果 boolean_expression_2 为真，下面的代码将被跳过：

    code;
    code;
}
```

## `goto` 语句

你可以用 `goto` 跳转到同一个函数内的任意位置。（你不能跨函数 `goto`，只能跳到与 `goto` 位于同一函数内的地方。）

`goto` 的目标是一个标签（label），即标识符后面跟一个冒号（`:`）。按习惯，标签通常会顶格左对齐到页边，以便在视觉上格外醒目。

```c
{
    // 滥用 goto 的反面教材，这里本来应该写 while 循环的

    int i = 0;

loop:

    printf("%d\n", i++);

    if (i < 10)
        goto loop;
}
```

## `return` 语句

这就是从函数返回的方式。你可以有多个 `return`，也可以只有一个。

如果返回类型为 `void` 的函数执行到了末尾，就会隐式返回。

如果返回类型不是 `void`，`return` 语句就必须指定一个相同类型的返回值。

返回值周围不需要加括号（因为它是语句，不是函数）。

```c
int increment(int a)
{
    return a + 1;
}
```

## `_Static_assert` 语句

这是一种在特定常量条件不满足时阻止程序编译的机制。

```c
_Static_assert(__STDC_VERSION__ >= 201112L, "You need at least C11!")
```

## 函数

你需要为函数指定返回类型和参数类型，函数体则跟在后面的代码块里。

函数内部定义的变量都是该函数的局部变量。

```c
// 将两个数相加的函数

int add(int x, int y)
{
    int sum = x + y;

    return sum;
}
```

不返回任何值的函数应将返回类型设为 `void`。不接受任何参数的函数应把参数列表写成 `void`。

```c
// 全是副作用，一刻不停！

void foo(void)
{
    some_global = 12;
    printf("Here we go!\n");
}
```

### `main()` 函数

这是程序启动时最先运行的函数。它采用以下两种形式之一：

```c
int main(void)
int main(int argc, char *argv[])
```

第一种形式会忽略所有命令行参数。

第二种形式会把命令行参数的个数存进 `argc`，把参数本身作为字符串数组存进 `argv`。其中第一个元素 `argv[0]` 通常是可执行文件的名称。最后一个 `argv` 指针的值为 `NULL`。

`main()` 的返回值通常会作为退出状态码（exit status code）交给操作系统。如果没有写 `return`，执行到 `main()` 末尾时会隐式执行 `return 0`[^12]。

### 可变参数函数

有些函数可以接受可变数量的实参。这类函数必须至少有一个固定参数。其余参数用 `...` 表示，并可以通过 `va_start()`、`va_arg()` 和 `va_end()` 宏来读取。

下面是一个把可变数量的整数加在一起的例子。

```c
int add(int count, ...)
{
    int total = 0;
    va_list va;

    va_start(va, count);          // 从 "count" 之后的参数开始读取

    for (int i = 0; i < count; i++) {
        int n = va_arg(va, int);  // 获取下一个 int

        total += n;
    }

    va_end(va);                   // 全部完成

    return total;
}
```

# `<assert.h>` 运行时与编译期诊断

| 宏 | 说明 |
| --- | --- |
| `assert()` | 运行时断言 |
| `static_assert()` | 编译期断言 |

这个头文件里的功能专门用来对付那些“绝对不该发生的事™”。如果某件事按理绝不该成立，而你希望它一旦真的发生就立刻让程序崩溃退出，那这个头文件就是为你准备的。

断言分为两种：编译期断言（称为“静态断言”）和运行时断言。如果断言失败（也就是说，你要求必须为真的条件居然不为真），程序就会在编译期或运行时直接挂掉。

## 宏

如果你在包含 `<assert.h>` 之前定义了宏 `NDEBUG`，那么 `assert()` 宏就不会产生任何效果。你可以把 `NDEBUG` 定义成任何值，不过 `1` 看起来是个不错的选择。

由于 `assert()` 会导致程序在运行时崩溃退出，上线到生产环境时你可能并不希望出现这种行为。定义 `NDEBUG` 可以让 `assert()` 被忽略。

`NDEBUG` 对 `static_assert()` 没有任何影响。

---

## `assert()`

*条件失败时在运行时中止程序*

#### 概要

```c
#include <assert.h>

void assert(scalar expression);
```

#### 说明

你向这个宏传入一个表达式。如果该表达式求值为假，程序就会因断言失败而崩溃（通过调用 `abort()` 函数）。

说白了，你是在声明：“嘿，我假设这个条件一定为真；如果它不为真，我就不想继续跑下去了。”

这通常用在调试阶段，以确保不会出现意料之外的状况。如果你在开发过程中发现某个不该发生的条件确实出现了，那或许应该在上线生产前修改代码，妥善处理这种情况。

如果你在包含 `<assert.h>` 之前把宏 `NDEBUG` 定义为任意值，`assert()` 宏就会被忽略。在发布到生产环境前这样做是个好主意。

与 `static_assert()` 不同，这个宏不允许你打印自定义的提示消息。如果你想要这个功能，可以自己用预处理器宏手搓一个断言：

```c
#define ASSERT(c, m) \
do { \
    if (!(c)) { \
        fprintf(stderr, __FILE__ ":%d: assertion %s failed: %s\n", \
            __LINE__, #c, m); \
        exit(1); \
    } \
} while(0)
```

#### 返回值

这个宏没有返回值（因为它调用的 `abort()` 永远不会返回）。

如果设置了 `NDEBUG`，该宏会展开为 `((void)0)`，什么也不做。

#### 示例

下面这个函数用来把我们的山羊群按比例平分。但我们假设永远不会有人把 `0` 传进来。

因此我们断言 `amount != 0`……如果它真的为 0，程序就会中止。

```c
//#define NDEBUG 1  // 取消注释这一行即可禁用断言

#include <stdio.h>
#include <assert.h>

int goat_count = 10;

void divide_goat_herd_by(int amount)
{
    assert(amount != 0);

    goat_count /= amount;
}

int main(void)
{
    divide_goat_herd_by(2); // 正常

    divide_goat_herd_by(0); // 触发断言失败
}
```

在我的系统上运行这段代码并向函数传入 `0` 时，会得到如下输出（具体输出可能因系统而异）：

```
assert: assert.c:10: divide_goat_herd_by: Assertion `amount != 0' failed.
```

#### 另见

`static_assert()`、`abort()`

---

## `static_assert()`

*条件失败时在编译期中止编译*

#### 概要

```c
#include <assert.h>

static_assert(constant-expression, string-literal);
```

#### 说明

如果某个条件不为真，这个宏甚至会阻止你的程序通过编译。

而且它会把你提供的字符串字面量打印出来。

简单来说，如果 `constant-expression` 为假，编译就会立刻停止，并输出 `string-literal`。

常量表达式必须是真正意义上的常量——只能用常量值，不能用变量。字符串字面量也是如此：不能用变量，必须是双引号括起来的字面字符串。（毕竟此时程序还没运行起来，必须这样才行。）

#### 返回值

不适用，因为这是一个编译期特性。

#### 示例

这里有一个不完整的示例，假设其中某个算法在局部数组过大时会出现性能或内存问题。我们在编译期就用 `static_assert()` 拦截这种隐患。

```c
#include <stdio.h>
#include <assert.h>

#define ARRAY_SIZE 16

int main(void)
{
    static_assert(ARRAY_SIZE > 32, "ARRAY_SIZE too small");

    int a[ARRAY_SIZE];

    a[32] = 10;

    printf("%d\n", a[32]);
}
```

在我的系统上尝试编译它时，会打印出以下信息（你的输出可能有所不同）：

```
In file included from static_assert.c:2:
static_assert.c: In function ‘main’:
static_assert.c:8:5: error: static assertion failed: "ARRAY_SIZE too small"
    8 |     static_assert(ARRAY_SIZE > 32, "ARRAY_SIZE too small");
      |     ^~~~~~~~~~~~~
```

#### 另见

`assert()`

# `<complex.h>` 复数功能

本参考章节中的每个复数函数都有三种变体：`double complex`、`float complex` 和 `long double complex`。

`float` 变体以 `f` 结尾，`long double` 变体以 `l` 结尾。例如，对于复数余弦函数：

```c
ccos()   // double complex
ccosf()  // float complex
ccosl()  // long double complex
```

为简洁起见，下表仅列出 `double complex` 版本。

| 函数 | 说明 |
| --- | --- |
| `cabs()` | 计算复数绝对值 |
| `cacos()` | 计算复数反余弦 |
| `cacosh()` | 计算复数反双曲余弦 |
| `carg()` | 计算复数辐角 |
| `casin()` | 计算复数反正弦 |
| `casinh()` | 计算复数反双曲正弦 |
| `catan()` | 计算复数反正切 |
| `catanh()` | 计算复数反双曲正切 |
| `ccos()` | 计算复数余弦 |
| `ccosh()` | 计算复数双曲余弦 |
| `cexp()` | 计算以 $e$ 为底的复数指数 |
| `cimag()` | 返回复数的虚部 |
| `clog()` | 计算复数对数 |
| `CMPLX()` | 由实部和虚部类型构造复数值 |
| `conj()` | 计算复数的共轭复数 |
| `cproj()` | 计算复数的投影 |
| `creal()` | 返回复数的实部 |
| `csin()` | 计算复数正弦 |
| `csinh()` | 计算复数双曲正弦 |
| `csqrt()` | 计算复数平方根 |
| `ctan()` | 计算复数正切 |
| `ctanh()` | 计算复数双曲正切 |

你可以通过检查 `__STDC_NO_COMPLEX__` 宏来测试是否支持复数。如果该宏已定义，则说明复数不可用。

标准中可能定义了两类数：复数（complex）和纯虚数（imaginary）。据我目前所知，还没有哪个系统实现了纯虚数类型。

复数类型由一个实数值加上 $i$ 的倍数构成，分别是：

```c
float complex
double complex
long double complex
```

纯虚数类型只保存 $i$ 的倍数，分别是：

```c
float imaginary
double imaginary
long double imaginary
```

数学值 $i = \sqrt{-1}$ 由符号 `_Complex_I` 或 `_Imaginary_I`（如果存在）表示。

宏 `I` 会优先设置为 `_Imaginary_I`（如果存在），否则设置为 `_Complex_I`。

你可以用如下写法表示纯虚数字面量（如果支持）：

```c
double imaginary x = 3.4 * I;
```

你可以用常规的复数写法表示复数字面量：

```c
double complex x = 1.2 + 3.4 * I;
```

或者使用 `CMPLX()` 宏来构造：

```c
double complex x = CMPLX(1.2, 3.4); // 相当于 1.2 + 3.4 * I
```

后者的优势在于能够正确处理复数的特殊情况（比如涉及无穷大或带符号零的情况），其效果就如同存在 `_Imaginary_I` 一样，即便实际上并不存在。

所有角度值均以弧度为单位。

某些函数存在称为**支割线**（branch cuts）的不连续点。好吧，我不是数学家，所以我没法对此高谈阔论，但既然你都翻到这里了，我姑且认为你在这方面很清楚自己在做什么。

如果你的系统支持带符号零，你就可以通过符号判断自己位于支割线的哪一侧；如果不支持，那就无法判断。标准规范对此作了详细说明：

> 不支持带符号零的实现[…]无法区分支割线的两侧。这些实现应当对支割线进行映射，使得沿逆时针方向绕过支割线的有限端点逼近支割线时，函数是连续的。（此处规定的函数，其支割线都只有一个有限端点。）例如，对于平方根函数，沿逆时针方向绕过负实轴上支割线的有限端点时，是从上方逼近支割线的，因此该支割线映射到正虚轴。

最后，还有一个名为 `CX_LIMITED_RANGE` 的编译指示（pragma），可以开启或关闭（默认为关闭）。你可以用如下方式开启它：

```c
#pragma STDC CX_LIMITED_RANGE ON
```

它允许某些中间运算出现下溢、上溢或对无穷大处理不佳，大概是为了换取速度上的提升。如果你确信自己使用的数值不会发生这类错误，**并且**你正想方设法榨干每一分性能，就可以开启这个编译指示。

标准规范在这里也作了详细说明：

> 该编译指示的目的是允许实现在程序员能够确定安全的情况下使用以下公式：
>   $$(x + i y) \times (u + i v) = (x u - y v) + i (y u + x v)$$
>   $$(x + i y) / (u + i v) = [(x u + y v) + i (y u - x v)] / (u^2 + v^2)$$
>   $$|x + i y| = \sqrt{x^2 + y^2}$$

## `cacos()`, `cacosf()`, `cacosl()`

计算复数反余弦

#### 概要

```c
#include <complex.h>

double complex cacos(double complex z);
float complex cacosf(float complex z);
long double complex cacosl(long double complex z);
```

#### 说明

计算复数的反余弦。

复数 `z` 的虚部范围在 $[0, \pi]$ 内，实部无界。

在实轴上区间 $[-1, +1]$ 之外存在支割线。

#### 返回值

返回 `z` 的复数反余弦。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = cacos(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 0.195321 + -2.788006i
```

#### 另见

`ccos()`, `casin()`, `catan()`

---

## `casin()`, `casinf()`, `casinl()`

计算复数反正弦

#### 概要

```c
#include <complex.h>

double complex casin(double complex z);
float complex casinf(float complex z);
long double complex casinl(long double complex z);
```

#### 说明

计算复数的反正弦。

复数 `z` 的虚部范围在 $[-\pi/2, +\pi/2]$ 内，实部无界。

在实轴上区间 $[-1, +1]$ 之外存在支割线。

#### 返回值

返回 `z` 的复数反正弦。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = casin(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 1.375476 + 2.788006i
```

#### 另见

`csin()`, `cacos()`, `catan()`

---

## `catan()`, `catanf()`, `catanl()`

计算复数反正切

#### 概要

```c
#include <complex.h>

double complex catan(double complex z);
float complex catanf(float complex z);
long double complex catanl(long double complex z);
```

#### 说明

计算复数的反正切。

复数 `z` 的实部范围在 $[-\pi/2, +\pi/2]$ 内，虚部无界。

在虚轴上区间 $[-i, +i]$ 之外存在支割线。

#### 返回值

返回 `z` 的复数反正切。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double wheat = 8;
    double sheep = 1.5708;

    double complex x = wheat + sheep * I;

    double complex y = catan(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 1.450947 + 0.023299i
```

#### 另见

`ctan()`, `cacos()`, `casin()`

---

## `ccos()`, `ccosf()`, `ccosl()`

计算复数余弦

#### 概要

```c
#include <complex.h>

double complex ccos(double complex z);
float complex ccosf(float complex z);
long double complex ccosl(long double complex z);
```

#### 说明

计算复数的余弦。

#### 返回值

返回 `z` 的复数余弦。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = ccos(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: -0.365087 + -2.276818i
```

#### 另见

`csin()`, `ctan()`, `cacos()`

---

## `csin()`, `csinf()`, `csinl()`

计算复数正弦

#### 概要

```c
#include <complex.h>

double complex csin(double complex z);
float complex csinf(float complex z);
long double complex csinl(long double complex z);
```

#### 说明

计算复数的正弦。

#### 返回值

返回 `z` 的复数正弦。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = csin(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 2.482485 + -0.334840i
```

#### 另见

`ccos()`, `ctan()`, `casin()`

---

## `ctan()`, `ctanf()`, `ctanl()`

计算复数正切

#### 概要

```c
#include <complex.h>

double complex ctan(double complex z);
float complex ctanf(float complex z);
long double complex ctanl(long double complex z);
```

#### 说明

计算复数的正切。

#### 返回值

返回 `z` 的复数正切。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = ctan(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: -0.027073 + 1.085990i
```

#### 另见

`ccos()`, `csin()`, `catan()`

---

## `cacosh()`, `cacoshf()`, `cacoshl()`

计算复数反双曲余弦

#### 概要

```c
#include <complex.h>

double complex cacosh(double complex z);
float complex cacoshf(float complex z);
long double complex cacoshl(long double complex z);
```

#### 说明

计算复数的反双曲余弦。

在实轴上小于 1 的值处存在支割线。

返回值在实轴上为非负值，在虚轴上位于区间 $[-i \pi, +i \pi]$ 内。

#### 返回值

返回 `z` 的复数反双曲余弦。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = cacosh(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 2.788006 + 0.195321i
```

#### 另见

`casinh()`, `catanh()`, `acosh()`

---

## `casinh()`, `casinhf()`, `casinhl()`

计算复数反双曲正弦

#### 概要

```c
#include <complex.h>

double complex casinh(double complex z);
float complex casinhf(float complex z);
long double complex casinhl(long double complex z);
```

#### 说明

计算复数的反双曲正弦。

在虚轴上区间 $[-i, +i]$ 之外存在支割线。

返回值在实轴上无界，在虚轴上位于区间 $[-i \pi/2, +i \pi/2]$ 内。

#### 返回值

返回 `z` 的复数反双曲正弦。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = casinh(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 2.794970 + 0.192476i
```

#### 另见

`cacosh()`, `catanh()`, `asinh()`

---

## `catanh()`, `catanhf()`, `catanhl()`

计算复数反双曲正切

#### 概要

```c
#include <complex.h>

double complex catanh(double complex z);
float complex catanhf(float complex z);
long double complex catanhl(long double complex z);
```

#### 说明

计算复数的反双曲正切。

在实轴上区间 $[-1, +1]$ 之外存在支割线。

返回值在实轴上无界，在虚轴上位于区间 $[-i \pi/2, +i \pi/2]$ 内。

#### 返回值

返回 `z` 的复数反双曲正切。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = catanh(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 0.120877 + 1.546821i
```

#### 另见

`cacosh()`, `casinh()`, `atanh()`

---

## `ccosh()`, `ccoshf()`, `ccoshl()`

计算复数双曲余弦

#### 概要

```c
#include <complex.h>

double complex ccosh(double complex z);
float complex ccoshf(float complex z);
long double complex ccoshl(long double complex z);
```

#### 说明

计算复数的双曲余弦。

#### 返回值

返回 `z` 的复数双曲余弦。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = ccosh(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: -0.005475 + 1490.478826i
```

#### 另见

`csinh()`, `ctanh()`, `ccos()`

---

## `csinh()`, `csinhf()`, `csinhl()`

计算复数双曲正弦

#### 概要

```c
#include <complex.h>

double complex csinh(double complex z);
float complex csinhf(float complex z);
long double complex csinhl(long double complex z);
```

#### 说明

计算复数的双曲正弦。

#### 返回值

返回 `z` 的复数双曲正弦。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = csinh(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: -0.005475 + 1490.479161i
```

#### 另见

`ccosh()`, `ctanh()`, `csin()`

---

## `ctanh()`, `ctanhf()`, `ctanhl()`

计算复数双曲正切

#### 概要

```c
#include <complex.h>

double complex ctanh(double complex z);
float complex ctanhf(float complex z);
long double complex ctanhl(long double complex z);
```

#### 说明

计算复数的双曲正切。

#### 返回值

返回 `z` 的复数双曲正切。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 8 + 1.5708 * I;

    double complex y = ctanh(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 1.000000 + -0.000000i
```

#### 另见

`ccosh()`, `csinh()`, `ctan()`

---

## `cexp()`, `cexpf()`, `cexpl()`

计算以 $e$ 为底的复数指数

#### 概要

```c
#include <complex.h>

double complex cexp(double complex z);
float complex cexpf(float complex z);
long double complex cexpl(long double complex z);
```

#### 说明

计算以 $e$ 为底的 `z` 的复数指数。

#### 返回值

返回以 $e$ 为底的 `z` 的复数指数。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 1 + 2 * I;

    double complex y = cexp(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: -1.131204 + 2.471727i
```

#### 另见

`cpow()`, `clog()`, `exp()`

---

## `clog()`, `clogf()`, `clogl()`

计算复数对数

#### 概要

```c
#include <complex.h>

double complex clog(double complex z);
float complex clogf(float complex z);
long double complex clogl(long double complex z);
```

#### 说明

计算以 $e$ 为底的 `z` 的复数对数。在负实轴上存在支割线。

返回值在实轴上无界，在虚轴上位于区间 $[-i \pi, +i \pi]$ 内。

#### 返回值

返回以 $e$ 为底的 `z` 的复数对数。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 1 + 2 * I;

    double complex y = clog(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 0.804719 + 1.107149i
```

#### 另见

`cexp()`, `log()`

---

## `cabs()`, `cabsf()`, `cabsl()`

计算复数绝对值

#### 概要

```c
#include <complex.h>

double cabs(double complex z);
float cabsf(float complex z);
long double cabsl(long double complex z);
```

#### 说明

计算 `z` 的复数绝对值。

#### 返回值

返回 `z` 的复数绝对值。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 1 + 2 * I;

    double complex y = cabs(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 2.236068 + 0.000000i
```

#### 另见

`fabs()`, `abs()`

---

## `cpow()`, `cpowf()`, `cpowl()`

计算复数幂

#### 概要

```c
#include <complex.h>

double complex cpow(double complex x, double complex y);
float complex cpowf(float complex x, float complex y);
long double complex cpowl(long double complex x,
                          long double complex y);
```

#### 说明

计算复数 $x^y$。

对于 `x`，沿负实轴存在支割线。

#### 返回值

返回复数 $x^y$。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 1 + 2 * I;
    double complex y = 3 + 4 * I;

    double r = cpow(x, y);

    printf("Result: %f + %fi\n", creal(r), cimag(r));
}
```

结果：

```
Result: 0.129010 + 0.000000i
```

#### 另见

`csqrt()`, `cexp()`

---

## `csqrt()`, `csqrtf()`, `csqrtl()`

计算复数平方根

#### 概要

```c
#include <complex.h>

double complex csqrt(double complex z);
float complex csqrtf(float complex z);
long double complex csqrtl(long double complex z);
```

#### 说明

计算 `z` 的复数平方根。

沿负实轴存在支割线。

返回值位于复平面的右半平面（包含虚轴）。

#### 返回值

返回 `z` 的复数平方根。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 1 + 2 * I;

    double complex y = csqrt(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 1.272020 + 0.786151i
```

#### 另见

`cpow()`, `sqrt()`

---

## `carg()`, `cargf()`, `cargl()`

计算复数辐角

#### 概要

```c
#include <complex.h>

double carg(double complex z);
float cargf(float complex z);
long double cargl(long double complex z);
```

#### 说明

计算 `z` 的复数辐角（又称相角）。

沿负实轴存在支割线。

返回值在区间 $[-\pi, +\pi]$ 内。

#### 返回值

返回 `z` 的复数辐角。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 1 + 2 * I;

    double y = carg(x);

    printf("Result: %f\n", y);
}
```

输出：

```
Result: 1.107149
```

---

## `cimag()`, `cimagf()`, `cimagl()`

返回复数的虚部

#### 概要

```c
#include <complex.h>

double cimag(double complex z);
float cimagf(float complex z);
long double cimagl(long double complex z);
```

#### 说明

返回 `z` 的虚部。

顺带一提，标准规范在脚注中指出，任何复数 `x` 都满足以下等价关系：

```c
x == creal(x) + cimag(x) * I;
```

#### 返回值

返回 `z` 的虚部。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 1 + 2 * I;

    double y = cimag(x);

    printf("Result: %f\n", y);
}
```

输出——只有虚部：

```
Result: 2.000000
```

#### 另见

`creal()`

---

## `CMPLX()`, `CMPLXF()`, `CMPLXL()`

由实部和虚部类型构造复数值

#### 概要

```c
#include <complex.h>

double complex CMPLX(double x, double y);
float complex CMPLXF(float x, float y);
long double complex CMPLXL(long double x, long double y);
```

#### 说明

这些宏用于由实部和虚部类型构造复数值。

好吧，我知道你在想什么：“但我本来就可以用 `I` 宏从实部和虚部类型构造复数值啊，就像你马上要给我们的示例那样。”

```c
double complex x = 1 + 2 * I;
```

确实如此。

但实际情况既古怪又**复杂**（complex）。

也许 `I` 被取消定义了，或者被你重新定义了。

又或者 `I` 被定义成了 `_Complex_I`，而它并不一定能保留零值的符号。

正如标准规范所指出的，这些宏构造复数的方式就如同定义了 `_Imaginary_I` 一样（从而保留你的零值符号），即便实际上并未定义。也就是说，它们的定义等价于：

```c
#define CMPLX(x, y) ((double complex)((double)(x) + \
    _Imaginary_I * (double)(y)))

#define CMPLXF(x, y) ((float complex)((float)(x) + \
    _Imaginary_I * (float)(y)))

#define CMPLXL(x, y) ((long double complex)((long double)(x) + \
    _Imaginary_I * (long double)(y)))
```

#### 返回值

返回由给定实部 `x` 和虚部 `y` 构成的复数。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = CMPLX(1, 2); // 相当于 1 + 2 * I

    printf("Result: %f + %fi\n", creal(x), cimag(x));
}
```

输出：

```
Result: 1.000000 + 2.000000i
```

#### 另见

`creal()`, `cimag()`

---

## `conj()`, `conjf()`, `conjl()`

计算复数的共轭复数

#### 概要

```c
#include <complex.h>

double complex conj(double complex z);
float complex conjf(float complex z);
long double complex conjl(long double complex z);
```

#### 说明

该函数计算 `z` 的共轭复数[^13]。看起来它是通过反转虚部的符号来实现的，但该死的，Jim，我是个程序员，不是数学家！

#### 返回值

返回 `z` 的共轭复数。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 1 + 2 * I;

    double complex y = conj(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 1.000000 + -2.000000i
```

---

## `cproj()`, `cprojf()`, `cprojl()`

计算复数的投影

#### 概要

```c
#include <complex.h>

double complex cproj(double complex z);
float complex cprojf(float complex z);
long double complex cprojl(long double complex z);
```

#### 说明

计算 `z` 在黎曼球面[^14]上的投影。

现在这可真是彻底超出我的专业领域了。标准规范对此有如下表述，我直接逐字引用，因为我实在不够懂行，没法把这段话像模像样地改写出来。希望它对需要用到这个函数的人来说能讲得通。

> `z` 投影到 `z` 本身，唯一的例外是所有复数无穷大（甚至包括一个分量为无穷大而另一个分量为 NaN 的复数）都投影到实轴上的正无穷大。如果 `z` 包含无穷大分量，那么 `cproj(z)` 等价于
>
>
>   ```c
>   INFINITY + I * copysign(0.0, cimag(z))
>   ```

就是这么回事。

#### 返回值

返回 `z` 在黎曼球面上的投影。

#### 示例

祈祷这好歹是个还算靠谱的示例吧……

```c
#include <stdio.h>
#include <complex.h>
#include <math.h>

int main(void)
{
    double complex x = 1 + 2 * I;

    double complex y = cproj(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));

    x = INFINITY + 2 * I;
    y = cproj(x);

    printf("Result: %f + %fi\n", creal(y), cimag(y));
}
```

输出：

```
Result: 1.000000 + 2.000000i
Result: inf + 0.000000i
```

---

## `creal()`, `crealf()`, `creall()`

返回复数的实部

#### 概要

```c
#include <complex.h>

double creal(double complex z);
float crealf(float complex z);
long double creall(long double complex z);
```

#### 说明

返回 `z` 的实部。

顺带一提，标准规范在脚注中指出，任何复数 `x` 都满足以下等价关系：

```c
x == creal(x) + cimag(x) * I;
```

#### 返回值

返回 `z` 的实部。

#### 示例

```c
#include <stdio.h>
#include <complex.h>

int main(void)
{
    double complex x = 1 + 2 * I;

    double y = creal(x);

    printf("Result: %f\n", y);
}
```

输出——只有实部：

```
Result: 1.000000
```

#### 另见

`cimag()`

# `<ctype.h>` 字符分类与转换

| 函数 | 说明 |
| --- | --- |
| `isalnum()` | 测试字符是否为字母或数字 |
| `isalpha()` | 如果字符是字母则返回真 |
| `isblank()` | 测试字符是否为分隔单词的空白字符 |
| `iscntrl()` | 测试字符是否为控制字符 |
| `isdigit()` | 测试字符是否为十进制数字 |
| `isgraph()` | 测试字符是否为除空格外的可打印字符 |
| `islower()` | 测试字符是否为小写字母 |
| `isprint()` | 测试字符是否为可打印字符 |
| `ispunct()` | 测试字符是否为标点符号 |
| `isspace()` | 测试字符是否为空白字符 |
| `isupper()` | 测试字符是否为大写字母 |
| `isxdigit()` | 测试字符是否为十六进制数字 |
| `tolower()` | 将字母转换为小写 |
| `toupper()` | 将字母转换为大写 |

这组宏非常适合用来测试字符是否属于某个特定类别，例如字母、数字、控制字符等。

令人意外的是，它们接受的是 `int` 类型的参数，而不是某种 `char` 类型。这样设计是为了方便你在用整数表示 `EOF` 时直接把它传进去。但如果传入的不是 `EOF`，那么这个值必须能用 `unsigned char` 表示，否则就会触发（噔噔噔——！）未定义行为。所以，别指望把你的 UTF-8 多字节字符直接传给它们。

为了以可移植的方式避免这种未定义行为，可以把传给这些函数的参数强制转换为 `(unsigned char)`。诚然，这既烦人又难看。不过基本字符集里的所有字符值都可以放心使用，因为它们都是正值，完全放得进 `unsigned char`。

此外，这些函数的行为会随区域设置（locale）的不同而变化。

在本章的许多条目中，我都给出了一些示例。这些示例均基于 `"C"` 区域设置，如果你切换了其他区域设置，结果可能会有所不同。

请注意，宽字符有自己的一套字符分类函数，所以千万别把本章的函数用在 `wchar_t` 上——后果自负！

---

## `isalnum()`

测试字符是否为字母或数字

#### 概要

```c
#include <ctype.h>

int isalnum(int c);
```

#### 说明

测试字符是否为字母（`A`--`Z` 或 `a`--`z`）或数字（`0`--`9`）。

等价于：

```c
isalpha(c) || isdigit(c)
```

#### 返回值

如果字符是字母（`A`--`Z` 或 `a`--`z`）或数字（`0`--`9`），则返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", isalnum('a')? "yes": "no");  // yes
    printf("%s\n", isalnum('B')? "yes": "no");  // yes
    printf("%s\n", isalnum('5')? "yes": "no");  // yes
    printf("%s\n", isalnum('?')? "yes": "no");  // no
}
```

#### 另见

`isalpha()`、`isdigit()`

---

## `isalpha()`

如果字符是字母则返回真

#### 概要

```c
#include <ctype.h>

int isalpha(int c);
```

#### 说明

对于字母字符（`A`--`Z` 或 `a`--`z`）返回真。

严格来说（在 `"C"` 区域设置中）等价于：

```c
isupper(c) || islower(c)
```

再超级严格一点来说——因为我知道你肯定巴不得这事儿越复杂越好——它还可能包含某些特定区域设置下的字符，对于这些字符，以下条件为真：

```c
!iscntrl(c) && !isdigit(c) && !ispunct(c) && !isspace(c)
```

并且以下条件为真：

```c
isupper(c) || islower(c)
```

#### 返回值

如果字符是字母（`A`--`Z` 或 `a`--`z`），则返回真。

或者满足上面“说明”中提到的其他那些疯狂条件时也返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", isalpha('a')? "yes": "no");  // yes
    printf("%s\n", isalpha('B')? "yes": "no");  // yes
    printf("%s\n", isalpha('5')? "yes": "no");  // no
    printf("%s\n", isalpha('?')? "yes": "no");  // no
}
```

#### 另见

`isalnum()`

---

## `isblank()`

测试字符是否为分隔单词的空白字符

#### 概要

```c
#include <ctype.h>

int isblank(int c);
```

#### 说明

如果字符是用于在同一行内分隔单词的空白字符，则返回真。

例如空格（`' '`）或水平制表符（`'\t'`）。其他区域设置可能会定义额外的空白字符。

#### 返回值

如果字符是用于在同一行内分隔单词的空白字符，则返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", isblank(' ')? "yes": "no");   // yes
    printf("%s\n", isblank('\t')? "yes": "no");  // yes
    printf("%s\n", isblank('\n')? "yes": "no");  // no
    printf("%s\n", isblank('a')? "yes": "no");   // no
    printf("%s\n", isblank('?')? "yes": "no");   // no
}
```

#### 另见

`isspace()`

---

## `iscntrl()`

测试字符是否为控制字符

#### 概要

```c
#include <ctype.h>

int iscntrl(int c);
```

#### 说明

控制字符是由区域设置决定的不可打印字符。

在 `"C"` 区域设置中，控制字符位于 `0x00` 到 `0x1F`（紧挨着空格之前的字符）以及 `0x7F`（`DEL` 字符）的范围内。

基本上，在 `"C"` 区域设置中，只要它不是 ASCII（或码点小于 128 的 Unicode）可打印字符，那就是控制字符。

#### 返回值

如果 `c` 是控制字符，则返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", iscntrl('\t')? "yes": "no");  // yes（制表符）
    printf("%s\n", iscntrl('\n')? "yes": "no");  // yes（换行符）
    printf("%s\n", iscntrl('\r')? "yes": "no");  // yes（回车符）
    printf("%s\n", iscntrl('\a')? "yes": "no");  // yes（响铃符）
    printf("%s\n", iscntrl(' ')? "yes": "no");   // no
    printf("%s\n", iscntrl('a')? "yes": "no");   // no
    printf("%s\n", iscntrl('?')? "yes": "no");   // no
}
```

#### 另见

`isgraph()`、`isprint()`

---

## `isdigit()`

测试字符是否为十进制数字

#### 概要

```c
#include <ctype.h>

int isdigit(int c);
```

#### 说明

测试 `c` 是否为 `0`--`9` 范围内的数字。

#### 返回值

如果字符是数字则返回真——毫不意外。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", isdigit('0')? "yes": "no");  // yes
    printf("%s\n", isdigit('5')? "yes": "no");  // yes
    printf("%s\n", isdigit('a')? "yes": "no");  // no
    printf("%s\n", isdigit('B')? "yes": "no");  // no
    printf("%s\n", isdigit('?')? "yes": "no");  // no
}
```

#### 另见

`isalnum()`、`isxdigit()`

---

## `isgraph()`

测试字符是否为除空格外的可打印字符

#### 概要

```c
#include <ctype.h>

int isgraph(int c);
```

#### 说明

测试 `c` 是否为除空格（`' '`）以外的任何可打印字符。

#### 返回值

如果 `c` 是除空格（`' '`）以外的任何可打印字符，则返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", isgraph('0')? "yes": "no");   // yes
    printf("%s\n", isgraph('a')? "yes": "no");   // yes
    printf("%s\n", isgraph('B')? "yes": "no");   // yes
    printf("%s\n", isgraph('?')? "yes": "no");   // yes
    printf("%s\n", isgraph(' ')? "yes": "no");   // no
    printf("%s\n", isgraph('\n')? "yes": "no");  // no
}
```

#### 另见

`iscntrl()`、`isprint()`

---

## `islower()`

测试字符是否为小写字母

#### 概要

```c
#include <ctype.h>

int islower(int c);
```

#### 说明

测试字符是否为 `a`--`z` 范围内的小写字母。

在其他区域设置中，可能还存在其他小写字母。无论在何种情况下，要成为小写字母，以下条件都必须为真：

```c
!iscntrl(c) && !isdigit(c) && !ispunct(c) && !isspace(c)
```

#### 返回值

如果字符是小写字母，则返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", islower('c')? "yes": "no");  // yes
    printf("%s\n", islower('0')? "yes": "no");  // no
    printf("%s\n", islower('B')? "yes": "no");  // no
    printf("%s\n", islower('?')? "yes": "no");  // no
    printf("%s\n", islower(' ')? "yes": "no");  // no
}
```

#### 另见

`isupper()`、`isalpha()`、`toupper()`、`tolower()`

---

## `isprint()`

测试字符是否为可打印字符

#### 概要

```c
#include <ctype.h>

int isprint(int c);
```

#### 说明

测试字符是否为可打印字符，包括空格（`' '`）。也就是说，它和 `isgraph()` 类似，只不过没有把空格冷落在一旁。

#### 返回值

如果字符是可打印字符（包括空格 `' '`），则返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", isprint('c')? "yes": "no");   // yes
    printf("%s\n", isprint('0')? "yes": "no");   // yes
    printf("%s\n", isprint(' ')? "yes": "no");   // yes
    printf("%s\n", isprint('\r')? "yes": "no");  // no
}
```

#### 另见

`isgraph()`、`iscntrl()`

---

## `ispunct()`

测试字符是否为标点符号

#### 概要

```c
#include <ctype.h>

int ispunct(int c);
```

#### 说明

测试字符是否为标点符号。

在 `"C"` 区域设置中，这意味着：

```c
!isspace(c) && !isalnum(c)
```

在其他区域设置中，可能还存在其他标点符号（但它们同样不能是空白字符或字母数字）。

#### 返回值

如果字符是标点符号，则返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", ispunct(',')? "yes": "no");   // yes
    printf("%s\n", ispunct('!')? "yes": "no");   // yes
    printf("%s\n", ispunct('c')? "yes": "no");   // no
    printf("%s\n", ispunct('0')? "yes": "no");   // no
    printf("%s\n", ispunct(' ')? "yes": "no");   // no
    printf("%s\n", ispunct('\n')? "yes": "no");  // no
}
```

#### 另见

`isspace()`、`isalnum()`

---

## `isspace()`

测试字符是否为空白字符

#### 概要

```c
#include <ctype.h>

int isspace(int c);
```

#### 说明

测试 `c` 是否为空白字符。空白字符包括：

- 空格（`' '`）
- 换页符（`'\f'`）
- 换行符（`'\n'`）
- 回车符（`'\r'`）
- 水平制表符（`'\t'`）
- 垂直制表符（`'\v'`）

其他区域设置可能会指定其他空白字符。对于所有空白字符，`isalnum()` 都返回假。

#### 返回值

如果字符是空白字符，则返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", isspace(' ')? "yes": "no");   // yes
    printf("%s\n", isspace('\n')? "yes": "no");  // yes
    printf("%s\n", isspace('\t')? "yes": "no");  // yes
    printf("%s\n", isspace(',')? "yes": "no");   // no
    printf("%s\n", isspace('!')? "yes": "no");   // no
    printf("%s\n", isspace('c')? "yes": "no");   // no
}
```

#### 另见

`isblank()`

---

## `isupper()`

测试字符是否为大写字母

#### 概要

```c
#include <ctype.h>

int isupper(int c);
```

#### 说明

测试字符是否为 `A`--`Z` 范围内的大写字母。

在其他区域设置中，可能还存在其他大写字母。无论在何种情况下，要成为大写字母，以下条件都必须为真：

```c
!iscntrl(c) && !isdigit(c) && !ispunct(c) && !isspace(c)
```

#### 返回值

如果字符是大写字母，则返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //             v
    printf("%s\n", isupper('B')? "yes": "no");  // yes
    printf("%s\n", isupper('c')? "yes": "no");  // no
    printf("%s\n", isupper('0')? "yes": "no");  // no
    printf("%s\n", isupper('?')? "yes": "no");  // no
    printf("%s\n", isupper(' ')? "yes": "no");  // no
}
```

#### 另见

`islower()`、`isalpha()`、`toupper()`、`tolower()`

---

## `isxdigit()`

测试字符是否为十六进制数字

#### 概要

```c
#include <ctype.h>

int isxdigit(int c);
```

#### 说明

如果字符是十六进制数字，则返回真。也就是 `0`--`9`、`a`--`f` 或 `A`--`F`。

#### 返回值

如果字符是十六进制数字，则返回真。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 测试这个字符
    //              v
    printf("%s\n", isxdigit('B')? "yes": "no");  // yes
    printf("%s\n", isxdigit('c')? "yes": "no");  // yes
    printf("%s\n", isxdigit('2')? "yes": "no");  // yes
    printf("%s\n", isxdigit('G')? "yes": "no");  // no
    printf("%s\n", isxdigit('?')? "yes": "no");  // no
}
```

#### 另见

`isdigit()`

---

## `tolower()`

将字母转换为小写

#### 概要

```c
#include <ctype.h>

int tolower(int c);
```

#### 说明

如果该字符是大写字母（即 `isupper(c)` 为真），此函数返回对应的小写字母。

不同的区域设置可能拥有不同的大小写字母。

#### 返回值

对于大写字母，返回其对应的小写值。如果该字符不是大写字母，则原样返回。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 转换这个字符
    //             v
    printf("%c\n", tolower('B'));  // b（转为小写！）
    printf("%c\n", tolower('e'));  // e（不变）
    printf("%c\n", tolower('!'));  // !（不变）
}
```

#### 另见

`toupper()`、`islower()`、`isupper()`

---

## `toupper()`

将字母转换为大写

#### 概要

```c
#include <ctype.h>

int toupper(int c);
```

#### 说明

如果该字符是小写字母（即 `islower(c)` 为真），此函数返回对应的大写字母。

不同的区域设置可能拥有不同的大小写字母。

#### 返回值

对于小写字母，返回其对应的大写值。如果该字符不是小写字母，则原样返回。

#### 示例

```c
#include <stdio.h>
#include <ctype.h>

int main(void)
{
    // 转换这个字符
    //             v
    printf("%c\n", toupper('B'));  // B（不变）
    printf("%c\n", toupper('e'));  // E（转为大写！）
    printf("%c\n", toupper('!'));  // !（不变）
}
```

#### 另见

`tolower()`、`islower()`、`isupper()`

# `<errno.h>` 错误信息

| 变量 | 说明 |
| --- | --- |
| `errno` | 保存上一次调用的错误状态 |

这个头文件定义了一个单独的变量[^15] `errno`，可以用来检查是否发生了错误。

程序启动时 `errno` 会被初始化为 `0`，但没有任何库函数会将其重新设为 `0`。如果你打算单靠它来检查错误，就必须在调用函数前先把它设为 `0`，调用后再去检查。不仅如此，如果没有发生错误，所有库函数都会保持 `errno` 的值不变。

不过在大多数情况下，你会先从所调用的函数那里收到某种出错指示，然后再检查 `errno` 看看具体出了什么问题。

它通常会与 `perror()` 配合使用，以获取与特定错误对应的人类可读错误信息。

**重要安全提示**：永远不要自己定义一个名为 `errno` 的变量——那是未定义行为。

请注意，C 标准规范为 `errno` 定义的取值屈指可数。Unix 定义了一大堆额外的值[^16]，Windows 也是如此[^17]。

---

## `errno`

保存上一次调用的错误状态

#### 概要

```c
errno  // 类型未定义，但可赋值
```

#### 说明

指示上一次调用的错误状态（注意并非所有函数调用都会设置这个值）。

| 值 | 说明 |
| --- | --- |
| `0` | 无错误 |
| `EDOM` | 定义域错误（来自数学函数） |
| `EILSEQ` | 编码错误（来自字符转换） |
| `ERANGE` | 值域错误（来自数学函数） |

如果你调用了不少数学函数，可能会遇到 `EDOM` 或 `ERANGE`。

在使用多字节/宽字符转换函数时，你可能会碰到 `EILSEQ`。

此外，你的系统还可能定义任意数量的其他 `errno` 取值，它们全都以字母 `E` 开头。

趣味冷知识：你可以在 `#ifdef` 等预处理指令中使用 `EDOM`、`EILSEQ` 和 `ERANGE`。不过说实话，除了检查它们是否存在之外，我也不太清楚你还能拿这干嘛。

#### 示例

下面这段代码会打印一条错误信息，因为传给 `acos()` 的 `2.0` 超出了该函数的定义域。

```c
#include <stdio.h>
#include <math.h>
#include <errno.h>

int main(void)
{
    double x;

    errno = 0;  // 调用前确保已清零

    x = acos(2.0);  // 传给 acos() 的无效参数

    if (errno == EDOM)
        perror("acos");
    else
        printf("Answer is %f\n", x);

    return 0;
}
```

输出：

```
acos: Numerical argument out of domain
```

下面这段代码（在我的系统上）会打印一条错误信息，因为把 `1e+30` 传给 `exp()` 产生的结果超出了 `double` 的表示范围。

```c
#include <stdio.h>
#include <math.h>
#include <errno.h>

int main(void)
{
    double x;

    errno = 0;  // 调用前确保已清零

    x = exp(1e+30);  // 传入一个大得离谱的数

    if (errno == ERANGE)
        perror("exp");
    else
        printf("Answer is %f\n", x);

    return 0;
}
```

输出：

```
exp: Numerical result out of range
```

这个示例尝试将一个无效字符转换为宽字符，结果失败了。这会把 `errno` 设为 `EILSEQ`。接着我们使用 `perror()` 打印出错误信息。

```c
#include <stdio.h>
#include <string.h>
#include <wchar.h>
#include <errno.h>
#include <locale.h>

int main(void)
{
    setlocale(LC_ALL, "");

    char *bad_str = "\xff";  // 在当前区域设置下很可能是无效字符
    wchar_t wc;
    size_t result;
    mbstate_t ps;

    memset(&ps, 0, sizeof ps);

    result = mbrtowc(&wc, bad_str, 1, &ps);

    if (result == (size_t)(-1))
        perror("mbrtowc");  // mbrtowc: Illegal byte sequence
    else
        printf("Converted to L'%lc'\n", wc);

    return 0;
}
```

输出：

```
mbrtowc: Invalid or incomplete multibyte or wide character
```

#### 另见

`perror()`、`mbrtoc16()`、`c16rtomb()`、`mbrtoc32()`、`c32rtomb()`、`fgetwc()`、`fputwc()`、`mbrtowc()`、`wcrtomb()`、`mbsrtowcs()`、`wcsrtombs()`、`<math.h>`

# `<fenv.h>` 浮点异常与环境

| 函数 | 说明 |
| --- | --- |
| `feclearexcept()` | 清除浮点异常 |
| `fegetexceptflag()` | 保存浮点异常标志 |
| `fesetexceptflag()` | 恢复浮点异常标志 |
| `feraiseexcept()` | 通过软件触发浮点异常 |
| `fetestexcept()` | 测试是否发生了异常 |
| `fegetround()` | 获取舍入方向 |
| `fesetround()` | 设置舍入方向 |
| `fegetenv()` | 保存整个浮点环境 |
| `fesetenv()` | 恢复整个浮点环境 |
| `feholdexcept()` | 保存浮点状态并进入非停止模式 |
| `feupdateenv()` | 恢复浮点环境并应用近期发生的异常 |

## 类型与宏

本头文件定义了两种类型：

| 类型 | 说明 |
| --- | --- |
| `fenv_t` | 整个浮点环境 |
| `fexcept_t` | 一组浮点异常 |

“环境”可以理解为浮点处理系统在当前时刻的状态，其中包括异常标志、舍入模式等。它是一个不透明类型（opaque type），所以你不能直接访问其内部成员，必须通过对应的函数来操作。

如果你的系统上存在相关函数（它们有可能并不存在！），那么还会定义以下宏来表示不同的异常：

| 宏 | 说明 |
| --- | --- |
| `FE_DIVBYZERO` | 除以零 |
| `FE_INEXACT` | 结果不精确，已进行舍入 |
| `FE_INVALID` | 定义域错误 |
| `FE_OVERFLOW` | 数值上溢 |
| `FE_UNDERFLOW` | 数值下溢 |
| `FE_ALL_EXCEPT` | 以上所有异常的组合 |

其设计思路是，你可以用按位或（bitwise-OR）把这些宏组合起来表示多个异常，例如 `FE_INVALID|FE_OVERFLOW`。

下面带有 `excepts` 参数的函数都会接受这些值。

关于哪些函数会在何时触发哪些异常，请参见 `<math.h>`。

## 编译指令（Pragmas）

正常情况下，C 编译器可以自由进行各种优化，这可能会导致异常标志的状态与你预想的不一致。因此，如果你打算使用这部分功能，务必加上这条编译指令（pragma）：

```c
#pragma STDC FENV_ACCESS ON
```

如果你把它放在全局作用域中，它会一直生效，直到你显式关闭为止：

```c
#pragma STDC FENV_ACCESS OFF
```

如果你把它放在块作用域（block scope）中，则必须出现在任何语句或声明之前。在这种情况下，它的作用范围一直持续到该代码块结束（或者直到被显式关闭为止）。

提醒一句：截至本书撰写时，我手头的两个编译器（`gcc` 和 `clang`）都还不支持这条指令，因此虽然我编译了下面的代码，但并没有经过特别充分的测试。

---

## `feclearexcept()`

清除浮点异常

#### 概要

```c
#include <fenv.h>

int feclearexcept(int excepts);
```

#### 说明

如果发生了浮点异常，可以用这个函数将其清除。

将 `excepts` 设为需要清除的异常的按位或列表。

传入 `0` 不会产生任何效果。

#### 返回值

成功时返回 `0`，失败时返回非零值。

#### 示例

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

int main(void)
{
    #pragma STDC FENV_ACCESS ON

    double f = sqrt(-1);

    int r = feclearexcept(FE_INVALID);

    printf("%d %f\n", r, f);
}
```

#### 另见

`feraiseexcept()`、`fetestexcept()`

---

## `fegetexceptflag()` `fesetexceptflag()`

保存或恢复浮点异常标志

#### 概要

```c
#include <fenv.h>

int fegetexceptflag(fexcept_t *flagp, int excepts);

int fesetexceptflag(fexcept_t *flagp, int excepts);
```

#### 说明

使用这两个函数可以将当前的浮点异常状态保存到变量中，或从变量中恢复。

将 `excepts` 设为你想要保存或恢复状态的那组异常。将其设为 `FE_ALL_EXCEPT` 将保存或恢复全部状态。

请注意，`fexcept_t` 是一个不透明类型——你并不知道里面具体存了什么。

将 `excepts` 设为 `0` 则不会产生任何效果。

#### 返回值

成功或 `excepts` 为 `0` 时返回 `0`。

失败时返回非零值。

#### 示例

这个程序先保存当前状态（在任何错误发生之前），然后故意通过计算 $\sqrt{-1}$ 来引发一个定义域错误。

之后，它将浮点状态恢复到错误发生之前，从而清除了该错误。

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

int main(void)
{
    #pragma STDC FENV_ACCESS ON

    fexcept_t flag;

    fegetexceptflag(&flag, FE_ALL_EXCEPT);  // 保存状态

    double f = sqrt(-1);  // 我猜这行不通
    printf("%f\n", f);    // "nan"

    if (fetestexcept(FE_INVALID))
        printf("1: Domain error\n");     // 会打印这一行！
    else
        printf("1: No domain error\n");

    fesetexceptflag(&flag, FE_ALL_EXCEPT);  // 恢复到出错之前

    if (fetestexcept(FE_INVALID))
        printf("2: Domain error\n");
    else
        printf("2: No domain error\n");  // 会打印这一行！
}
```

---

## `feraiseexcept()`

通过软件触发浮点异常

#### 概要

```c
#include <fenv.h>

int feraiseexcept(int excepts);
```

#### 说明

该函数尝试触发一个浮点异常，就像它真的发生了一样。

你可以同时指定多个要触发的异常。

如果触发了 `FE_UNDERFLOW` 或 `FE_OVERFLOW`，C 也可能顺带触发 `FE_INEXACT`。

如果 `FE_UNDERFLOW` 或 `FE_OVERFLOW` 与 `FE_INEXACT` 同时被触发，那么在幕后，`FE_UNDERFLOW` 或 `FE_OVERFLOW` 会先于 `FE_INEXACT` 被触发。

其他异常的触发顺序是未定义的。

#### 返回值

如果所有指定的异常都已触发，或者 `excepts` 为 `0`，则返回 `0`。

否则返回非零值。

#### 示例

这段代码故意触发一个除以零异常，然后再检测它。

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

int main(void)
{
    #pragma STDC FENV_ACCESS ON

    feraiseexcept(FE_DIVBYZERO);

    if (fetestexcept(FE_DIVBYZERO) == FE_DIVBYZERO)
        printf("Detected division by zero\n");  // 会打印这一行！！
    else
        printf("This is fine.\n");
}
```

#### 另见

`feclearexcept()`、`fetestexcept()`

---

## `fetestexcept()`

测试是否发生了异常

#### 概要

```c
#include <fenv.h>

int fetestexcept(int excepts);
```

#### 说明

将你想要测试的异常通过按位或组合起来放入 `excepts`。

#### 返回值

返回已触发异常的按位或组合值。

#### 示例

这段代码故意触发一个除以零异常，然后再检测它。

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

int main(void)
{
    #pragma STDC FENV_ACCESS ON

    feraiseexcept(FE_DIVBYZERO);

    if (fetestexcept(FE_DIVBYZERO) == FE_DIVBYZERO)
        printf("Detected division by zero\n");  // 会打印这一行！！
    else
        printf("This is fine.\n");
}
```

#### 另见

`feclearexcept()`、`feraiseexcept()`

---

## `fegetround()` `fesetround()`

获取或设置舍入方向

#### 概要

```c
#include <fenv.h>

int fegetround(void);

int fesetround(int round);
```

#### 说明

使用这两个函数可以获取或设置多种数学函数所使用的舍入方向。

基本上，当一个函数要对某个数进行“舍入”时，它需要知道该怎么舍入。默认情况下，它会按我们通常预期的那样处理：如果小数部分小于 `0.5`，就向靠近零的方向舍入；否则就向远离零的方向舍入。

| 宏 | 说明 |
| --- | --- |
| `FE_TONEAREST` | 舍入到最接近的整数（默认值） |
| `FE_TOWARDZERO` | 始终向零的方向舍入 |
| `FE_DOWNWARD` | 向更小的相邻整数方向舍入 |
| `FE_UPWARD` | 向更大的相邻整数方向舍入 |

某些实现不支持自定义舍入模式。如果支持，就会定义上述宏。

请注意，`round()` 函数始终采用“向最近整数舍入”的方式，不会理会当前的舍入模式。

#### 返回值

`fegetround()` 返回当前的舍入方向，出错时返回负值。

`fesetround()` 成功时返回 `0`，失败时返回非零值。

#### 示例

这段代码对几个数字进行了舍入：

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

// 用于打印舍入模式的辅助函数
const char *rounding_mode_str(int mode)
{
    switch (mode) {
        case FE_TONEAREST:  return "FE_TONEAREST";
        case FE_TOWARDZERO: return "FE_TOWARDZERO";
        case FE_DOWNWARD:   return "FE_DOWNWARD";
        case FE_UPWARD:     return "FE_UPWARD";
    }

    return "Unknown";
}

int main(void)
{
    #pragma STDC FENV_ACCESS ON

    int rm;

    rm = fegetround();

    printf("%s\n", rounding_mode_str(rm));     // 打印当前模式
    printf("%f %f\n", rint(2.1), rint(2.7));   // 试着舍入一下

    fesetround(FE_TOWARDZERO);                 // 设置新模式

    rm = fegetround();

    printf("%s\n", rounding_mode_str(rm));     // 打印新模式
    printf("%f %f\n", rint(2.1), rint(2.7));   // 再试一次！
}
```

输出：

```
FE_TONEAREST
2.000000 3.000000
FE_TOWARDZERO
2.000000 2.000000
```

#### 另见

`nearbyint()`、`nearbyintf()`、`nearbyintl()`、`rint()`、`rintf()`、`rintl()`、`lrint()`、`lrintf()`、`lrintl()`、`llrint()`、`llrintf()`、`llrintl()`

---

## `fegetenv()` `fesetenv()`

保存或恢复整个浮点环境

#### 概要

```c
#include <fenv.h>

int fegetenv(fenv_t *envp);
int fesetenv(const fenv_t *envp);
```

#### 说明

你可以调用 `fegetenv()` 保存整个浮点环境（异常标志、舍入方向等），再用 `fesetenv()` 将其恢复。

如果你想在函数调用结束后恢复原有状态——也就是对调用者隐藏期间发生过的浮点异常或环境改动——就可以使用这对函数。

#### 返回值

`fegetenv()` 和 `fesetenv()` 成功时返回 `0`，否则返回非零值。

#### 示例

这个示例先保存环境，然后折腾一番舍入模式和异常，最后再恢复环境。环境恢复后，可以看到舍入模式又回到了默认值，异常也被清除了。

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

void show_status(void)
{
    printf("Rounding is FE_TOWARDZERO: %d\n",
        fegetround() == FE_TOWARDZERO);

    printf("FE_DIVBYZERO is set: %d\n",
        fetestexcept(FE_DIVBYZERO) != 0);
}

int main(void)
{
    #pragma STDC FENV_ACCESS ON

    fenv_t env;

    fegetenv(&env);                // 保存环境

    fesetround(FE_TOWARDZERO);     // 修改舍入模式
    feraiseexcept(FE_DIVBYZERO);   // 触发一个异常

    show_status();

    fesetenv(&env);                // 恢复环境

    show_status();
}
```

输出：

```
Rounding is FE_TOWARDZERO: 1
FE_DIVBYZERO is set: 1
Rounding is FE_TOWARDZERO: 0
FE_DIVBYZERO is set: 0
```

#### 另见

`feholdexcept()`、`feupdateenv()`

---

## `feholdexcept()`

保存浮点状态并进入非停止模式

#### 概要

```c
#include <fenv.h>

int feholdexcept(fenv_t *envp);
```

#### 说明

它与 `fegetenv()` 基本相同，区别在于它还会将当前环境更新为非停止模式（non-stop mode），也就是说遇到任何异常都不会中止程序。

系统会一直保持这种状态，直到你调用 `fesetenv()` 或 `feupdateenv()` 恢复原有状态。

#### 返回值

#### 示例

这个示例先保存环境并进入非停止模式，然后折腾一番舍入模式和异常，最后再恢复环境。环境恢复后，可以看到舍入模式又回到了默认值，异常也被清除了。同时，程序也会退出非停止模式。

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

void show_status(void)
{
    printf("Rounding is FE_TOWARDZERO: %d\n",
        fegetround() == FE_TOWARDZERO);

    printf("FE_DIVBYZERO is set: %d\n",
        fetestexcept(FE_DIVBYZERO) != 0);
}

int main(void)
{
    #pragma STDC FENV_ACCESS ON

    fenv_t env;

    // 保存环境，并设置为遇到异常不中止
    feholdexcept(&env);

    fesetround(FE_TOWARDZERO);     // 修改舍入模式
    feraiseexcept(FE_DIVBYZERO);   // 触发一个异常

    show_status();

    fesetenv(&env);                // 恢复环境

    show_status();
}
```

#### 另见

`fegetenv()`、`fesetenv()`、`feupdateenv()`

---

## `feupdateenv()`

恢复浮点环境并应用近期发生的异常

#### 概要

```c
#include <fenv.h>

int feupdateenv(const fenv_t *envp);
```

#### 说明

它与 `fesetenv()` 类似，不同之处在于它会修改传入的环境，把这期间新发生的异常也更新进去。

假设你有一个可能触发异常的函数，但你想对调用者隐藏这些异常。一种做法是：

1. 用 `fegetenv()` 或 `feholdexcept()` 保存环境。
1. 执行可能触发异常的操作。
1. 用 `fesetenv()` 恢复环境，从而隐藏第 2 步中发生的异常。

但这样会把**所有**异常都藏起来。如果你只想隐藏其中一部分呢？那就可以像下面这样使用 `feupdateenv()`：

1. 用 `fegetenv()` 或 `feholdexcept()` 保存环境。
1. 执行可能触发异常的操作。
1. 调用 `feclearexcept()` 清除你想对调用者隐藏的那些异常。
1. 调用 `feupdateenv()` 恢复先前的环境，并把其他已经发生的异常更新到该环境中。

所以，相比单纯的 `fegetenv()`/`fesetenv()`，这是一种更强大的环境恢复方式。

#### 返回值

成功时返回 `0`，否则返回非零值。

#### 示例

这个程序先保存状态，触发几个异常，然后清除其中一个异常，最后恢复并更新状态。

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

void show_status(void)
{
    printf("FE_DIVBYZERO: %d\n", fetestexcept(FE_DIVBYZERO) != 0);
    printf("FE_INVALID  : %d\n", fetestexcept(FE_INVALID) != 0);
    printf("FE_OVERFLOW : %d\n\n", fetestexcept(FE_OVERFLOW) != 0);
}

int main(void)
{
    #pragma STDC FENV_ACCESS ON

    fenv_t env;

    feholdexcept(&env);  // 保存环境

    // 假装这里发生了一些糟糕的数学运算：
    feraiseexcept(FE_DIVBYZERO);  // 触发一个异常
    feraiseexcept(FE_INVALID);    // 触发一个异常
    feraiseexcept(FE_OVERFLOW);   // 触发一个异常

    show_status();

    feclearexcept(FE_INVALID);

    feupdateenv(&env);  // 恢复环境

    show_status();
}
```

在输出中，一开始没有任何异常；接着出现了我们触发的三个异常；最后在恢复并更新环境之后，可以看到被我们清除的那个异常（`FE_INVALID`）并没有被应用上去：

```
FE_DIVBYZERO: 0
FE_INVALID  : 0
FE_OVERFLOW : 0

FE_DIVBYZERO: 1
FE_INVALID  : 1
FE_OVERFLOW : 1

FE_DIVBYZERO: 1
FE_INVALID  : 0
FE_OVERFLOW : 1
```

#### 另见

`fegetenv()`、`fesetenv()`、`feholdexcept()`、`feclearexcept()`

# `<float.h>` 浮点数限制

| 宏 | 最小量级 | 说明 |
| --- | --- | --- |
| `FLT_ROUNDS` |  | 当前舍入模式 |
| `FLT_EVAL_METHOD` |  | 用于求值的类型 |
| `FLT_HAS_SUBNORM` |  | `float` 对次正规数的支持 |
| `DBL_HAS_SUBNORM` |  | `double` 对次正规数的支持 |
| `LDBL_HAS_SUBNORM` |  | `long double` 对次正规数的支持 |
| `FLT_RADIX` | `2` | 浮点基数（底） |
| `FLT_MANT_DIG` |  | `float` 中以 `FLT_RADIX` 为底的有效数字位数 |
| `DBL_MANT_DIG` |  | `double` 中以 `FLT_RADIX` 为底的有效数字位数 |
| `LDBL_MANT_DIG` |  | `long double` 中以 `FLT_RADIX` 为底的有效数字位数 |
| `FLT_DECIMAL_DIG` | `6` | 编码一个 `float` 所需的十进制数字位数 |
| `DBL_DECIMAL_DIG` | `10` | 编码一个 `double` 所需的十进制数字位数 |
| `LDBL_DECIMAL_DIG` | `10` | 编码一个 `long double` 所需的十进制数字位数 |
| `DECIMAL_DIG` | `10` | 编码所支持的最宽浮点数所需的十进制数字位数 |
| `FLT_DIG` | `6` | 可安全存储在 `float` 中的十进制数字位数 |
| `DBL_DIG` | `10` | 可安全存储在 `double` 中的十进制数字位数 |
| `LDBL_DIG` | `10` | 可安全存储在 `long double` 中的十进制数字位数 |
| `FLT_MIN_EXP` |  | `FLT_RADIX` 的 `FLT_MIN_EXP-1` 次幂是最小的正规化 `float` |
| `DBL_MIN_EXP` |  | `FLT_RADIX` 的 `DBL_MIN_EXP-1` 次幂是最小的正规化 `double` |
| `LDBL_MIN_EXP` |  | `FLT_RADIX` 的 `LDBL_MIN_EXP-1` 次幂是最小的正规化 `long double` |
| `FLT_MIN_10_EXP` | `-37` | 使 `10` 的该次幂为正规化 `float` 的最小指数 |
| `DBL_MIN_10_EXP` | `-37` | 使 `10` 的该次幂为正规化 `double` 的最小指数 |
| `LDBL_MIN_10_EXP` | `-37` | 使 `10` 的该次幂为正规化 `long_double` 的最小指数 |
| `FLT_MAX_EXP` |  | `FLT_RADIX` 的 `FLT_MAX_EXP-1` 次幂是最大的有限 `float` |
| `DBL_MAX_EXP` |  | `FLT_RADIX` 的 `DBL_MAX_EXP-1` 次幂是最大的有限 `double` |
| `LDBL_MAX_EXP` |  | `FLT_RADIX` 的 `LDBL_MAX_EXP-1` 次幂是最大的有限 `long double` |
| `FLT_MAX_10_EXP` | `-37` | 使 `10` 的该次幂为有限 `float` 的最小指数 |
| `DBL_MAX_10_EXP` | `-37` | 使 `10` 的该次幂为有限 `double` 的最小指数 |
| `LDBL_MAX_10_EXP` | `-37` | 使 `10` 的该次幂为有限 `long_double` 的最小指数 |
| `FLT_MAX` | `1E+37` | 最大的有限 `float` |
| `DBL_MAX` | `1E+37` | 最大的有限 `double` |
| `LDBL_MAX` | `1E+37` | 最大的有限 `long double` |

| 宏 | 最大值 | 说明 |
| --- | --- | --- |
| `FLT_EPSILON` | `1E-5` | `1` 与下一个可表示的更大 `float` 之间的差值 |
| `DBL_EPSILON` | `1E-9` | `1` 与下一个可表示的更大 `double` 之间的差值 |
| `LDBL_EPSILON` | `1E-9` | `1` 与下一个可表示的更大 `long double` 之间的差值 |
| `FLT_MIN` | `1E-37` | 最小的正正规化 `float` |
| `DBL_MIN` | `1E-37` | 最小的正正规化 `double` |
| `LDBL_MIN` | `1E-37` | 最小的正正规化 `long double` |
| `FLT_TRUE_MIN` | `1E-37` | 最小的正 `float` |
| `DBL_TRUE_MIN` | `1E-37` | 最小的正 `double` |
| `LDBL_TRUE_MIN` | `1E-37` | 最小的正 `long double` |

这里的最小值和最大值都来自 C 标准规范——它们代表了你在所有平台上至少可以期待的底线。你那台超厉害的机器可能还要强得多呢！

## 背景知识

在 C 语言如何表示浮点数这件事上，标准规范留了很大的自由度。这个头文件则明确给出了这些数字的限制。

规范提供了一个可以描述任意浮点数的数学模型，我知道你肯定会爱不释手的。它长这样：

$$x = s b^e sum_(k=1)^p f_k b^(-k), quad e_\text{min} \le  e \le  e_\text{max}$$

其中：

| 变量 | 含义 |
| --- | --- |
| $s$ | 符号，$-1$ 或 $1$ |
| $b$ | 基数（底），在你的系统上大概率是 `2` |
| $e$ | 指数 |
| $p$ | 精度：这个数中有多少位以 $b$ 为底的数字 |
| $f_k$ | 这个数的各位数字，即有效数（尾数） |

不过我们还是先开心地把上面那堆公式抛到脑后一秒钟吧。

假设你的计算机使用二进制（基数为 `2`）来表示浮点数（它大概率确实是）。再假设下面的例子中，由 1 和 0 组成的数字是二进制，其余则是十进制。

长话短说，浮点数就像下面这个例子所示：

$$-0.10100101 \times 2^5 = -10100.101 = -20.625$$

这就是你的小数部分乘以基数的指数次幂。指数控制着小数点的位置——它会到处“浮动”！

## `FLT_ROUNDS` 详情

这个宏告诉你当前的舍入模式。你可以通过调用 `fesetround()` 来更改它。

| 模式 | 说明 |
| --- | --- |
| `-1` | 无法确定 |
| `0` | 向零舍入 |
| `1` | 向最近值舍入 |
| `2` | 向正无穷大舍入 |
| `3` | 向负无穷大……甚至更远处舍入！ |

与这个头文件中的其他所有宏不同，`FLT_ROUNDS` 可能不是一个常量表达式。

## `FLT_EVAL_METHOD` 详情

这个宏基本上告诉你浮点数在表达式中是如何提升为不同类型的。

| 方法 | 说明 |
| --- | --- |
| `-1` | 无法确定 |
| `0` | 所有运算和常量都按其各自类型的精度求值 |
| `1` | 将 `float` 和 `double` 运算作为 `double` 求值，将 `long double` 运算作为 `long double` 求值 |
| `2` | 所有运算和常量都作为 `long double` 求值 |

## 次正规数

宏 `FLT_HAS_SUBNORM`、`DBL_HAS_SUBNORM` 和 `LDBL_HAS_SUBNORM` 都能让你知道这些类型是否支持次正规数[^18]。

| 值 | 说明 |
| --- | --- |
| `-1` | 无法确定 |
| `0` | 该类型不支持次正规数 |
| `1` | 该类型支持次正规数 |

## 我能用多少位小数？

这取决于你想做什么。

稳妥的做法是：只要你在 `float` 中使用的十进制数字位数不超过 `FLT_DIG`，就万事大吉。（对于 `double` 和 `long double`，分别对应 `DBL_DIG` 和 `LDBL_DIG`。）

我这里说的“使用”，指的是打印输出、写在代码里、从键盘读取等等。

你可以用 `printf()` 配合 `%g` 格式说明符来打印出这么多位有效数字：

```c
#include <stdio.h>
#include <float.h>

int main(void)
{
    float pi = 3.1415926535897932384626433832795028841971;

    // 对于 %g 或 %G，精度指的是有效数字的位数：

    printf("%.*g\n", FLT_DIG, pi); // 在我机器上是：3.14159

    // 但 %f 会打印出太多位，因为精度指的是小数点右侧的位数——
    // 它不把小数点左侧的数字算在内：

    printf("%.*f\n", FLT_DIG, pi); // 在我机器上是：3.14159... 3 ???
}
```

好了，到此结束——别走开，敬请收看《我能用多少位小数？》的精彩大结局！

因为十进制和二进制（你常见的 `FLT_RADIX`）不太合得来，你的 `float` 里其实可以容纳超过 `FLT_DIG` 位的十进制数字；底层的存储位能延伸得更远一点。只是这些多出来的位可能会以你意想不到的方式舍入。

但是，如果你想把一个浮点数转换成十进制，然后再把它原封不动地转换回完全相同的浮点数，那么对于 `float`，你就需要 `FLT_DECIMAL_DIG` 位数字，以确保把那些额外的存储位也表示出来。（对应的类型则分别使用 `DBL_DECIMAL_DIG` 和 `LDBL_DECIMAL_DIG`。）

下面这段示例输出展示了实际存储的值末尾可能会多出几位小数。

```c
#include <stdio.h>
#include <math.h>
#include <assert.h>
#include <float.h>

int main(void)
{
    printf("FLT_DIG = %d\n", FLT_DIG);
    printf("FLT_DECIMAL_DIG = %d\n\n", FLT_DECIMAL_DIG);

    assert(FLT_DIG == 6); // 下面的代码以此为前提

    for (float x = 0.123456; x < 0.12346; x += 0.000001) {
        printf("As written: %.*g\n", FLT_DIG, x);
        printf("As stored: %.*g\n\n", FLT_DECIMAL_DIG, x);
    }
}
```

在我的机器上，从 `0.123456` 开始每次递增 `0.000001`，输出如下：

```text
FLT_DIG = 6
FLT_DECIMAL_DIG = 9

As written: 0.123456
As stored: 0.123456001

As written: 0.123457
As stored: 0.123457

As written: 0.123458
As stored: 0.123457998

As written: 0.123459
As stored: 0.123458996

As written: 0.12346
As stored: 0.123459995
```

你可以看到，实际存储的值并不总是我们预期的那个值，因为二进制无法精确表示所有十进制小数。它能做的最好办法就是多存几位，然后再舍入。

另外注意，尽管我们试图让 `for` 循环在 `0.123460` 之前停下来，但它实际上还是把这个值也算进去跑了一遍，因为那个数实际存储的版本是 `0.123459995`，它仍然小于 `0.123460`。

浮点数是不是很有意思？

## 综合示例

下面这个程序可以打印出特定机器上的详细浮点数参数：

```c
#include <stdio.h>
#include <float.h>

int main(void)
{
    printf("FLT_RADIX: %d\n", FLT_RADIX);
    printf("FLT_ROUNDS: %d\n", FLT_ROUNDS);
    printf("FLT_EVAL_METHOD: %d\n", FLT_EVAL_METHOD);
    printf("DECIMAL_DIG: %d\n\n", DECIMAL_DIG);

    printf("FLT_HAS_SUBNORM: %d\n", FLT_HAS_SUBNORM);
    printf("FLT_MANT_DIG: %d\n", FLT_MANT_DIG);
    printf("FLT_DECIMAL_DIG: %d\n", FLT_DECIMAL_DIG);
    printf("FLT_DIG: %d\n", FLT_DIG);
    printf("FLT_MIN_EXP: %d\n", FLT_MIN_EXP);
    printf("FLT_MIN_10_EXP: %d\n", FLT_MIN_10_EXP);
    printf("FLT_MAX_EXP: %d\n", FLT_MAX_EXP);
    printf("FLT_MAX_10_EXP: %d\n", FLT_MAX_10_EXP);
    printf("FLT_MIN: %.*e\n", FLT_DECIMAL_DIG, FLT_MIN);
    printf("FLT_MAX: %.*e\n", FLT_DECIMAL_DIG, FLT_MAX);
    printf("FLT_EPSILON: %.*e\n", FLT_DECIMAL_DIG, FLT_EPSILON);
    printf("FLT_TRUE_MIN: %.*e\n\n", FLT_DECIMAL_DIG, FLT_TRUE_MIN);

    printf("DBL_HAS_SUBNORM: %d\n", DBL_HAS_SUBNORM);
    printf("DBL_MANT_DIG: %d\n", DBL_MANT_DIG);
    printf("DBL_DECIMAL_DIG: %d\n", DBL_DECIMAL_DIG);
    printf("DBL_DIG: %d\n", DBL_DIG);
    printf("DBL_MIN_EXP: %d\n", DBL_MIN_EXP);
    printf("DBL_MIN_10_EXP: %d\n", DBL_MIN_10_EXP);
    printf("DBL_MAX_EXP: %d\n", DBL_MAX_EXP);
    printf("DBL_MAX_10_EXP: %d\n", DBL_MAX_10_EXP);
    printf("DBL_MIN: %.*e\n", DBL_DECIMAL_DIG, DBL_MIN);
    printf("DBL_MAX: %.*e\n", DBL_DECIMAL_DIG, DBL_MAX);
    printf("DBL_EPSILON: %.*e\n", DBL_DECIMAL_DIG, DBL_EPSILON);
    printf("DBL_TRUE_MIN: %.*e\n\n", DBL_DECIMAL_DIG, DBL_TRUE_MIN);

    printf("LDBL_HAS_SUBNORM: %d\n", LDBL_HAS_SUBNORM);
    printf("LDBL_MANT_DIG: %d\n", LDBL_MANT_DIG);
    printf("LDBL_DECIMAL_DIG: %d\n", LDBL_DECIMAL_DIG);
    printf("LDBL_DIG: %d\n", LDBL_DIG);
    printf("LDBL_MIN_EXP: %d\n", LDBL_MIN_EXP);
    printf("LDBL_MIN_10_EXP: %d\n", LDBL_MIN_10_EXP);
    printf("LDBL_MAX_EXP: %d\n", LDBL_MAX_EXP);
    printf("LDBL_MAX_10_EXP: %d\n", LDBL_MAX_10_EXP);
    printf("LDBL_MIN: %.*Le\n", LDBL_DECIMAL_DIG, LDBL_MIN);
    printf("LDBL_MAX: %.*Le\n", LDBL_DECIMAL_DIG, LDBL_MAX);
    printf("LDBL_EPSILON: %.*Le\n", LDBL_DECIMAL_DIG, LDBL_EPSILON);
    printf("LDBL_TRUE_MIN: %.*Le\n\n", LDBL_DECIMAL_DIG, LDBL_TRUE_MIN);

    printf("sizeof(float): %zu\n", sizeof(float));
    printf("sizeof(double): %zu\n", sizeof(double));
    printf("sizeof(long double): %zu\n", sizeof(long double));
}
```

在我的机器上的输出如下：

```text
FLT_RADIX: 2
FLT_ROUNDS: 1
FLT_EVAL_METHOD: 0
DECIMAL_DIG: 21

FLT_HAS_SUBNORM: 1
FLT_MANT_DIG: 24
FLT_DECIMAL_DIG: 9
FLT_DIG: 6
FLT_MIN_EXP: -125
FLT_MIN_10_EXP: -37
FLT_MAX_EXP: 128
FLT_MAX_10_EXP: 38
FLT_MIN: 1.175494351e-38
FLT_MAX: 3.402823466e+38
FLT_EPSILON: 1.192092896e-07
FLT_TRUE_MIN: 1.401298464e-45

DBL_HAS_SUBNORM: 1
DBL_MANT_DIG: 53
DBL_DECIMAL_DIG: 17
DBL_DIG: 15
DBL_MIN_EXP: -1021
DBL_MIN_10_EXP: -307
DBL_MAX_EXP: 1024
DBL_MAX_10_EXP: 308
DBL_MIN: 2.22507385850720138e-308
DBL_MAX: 1.79769313486231571e+308
DBL_EPSILON: 2.22044604925031308e-16
DBL_TRUE_MIN: 4.94065645841246544e-324

LDBL_HAS_SUBNORM: 1
LDBL_MANT_DIG: 64
LDBL_DECIMAL_DIG: 21
LDBL_DIG: 18
LDBL_MIN_EXP: -16381
LDBL_MIN_10_EXP: -4931
LDBL_MAX_EXP: 16384
LDBL_MAX_10_EXP: 4932
LDBL_MIN: 3.362103143112093506263e-4932
LDBL_MAX: 1.189731495357231765021e+4932
LDBL_EPSILON: 1.084202172485504434007e-19
LDBL_TRUE_MIN: 3.645199531882474602528e-4951

sizeof(float): 4
sizeof(double): 8
sizeof(long double): 16
```

# `<inttypes.h>` 更多整数转换

| 函数 | 说明 |
| --- | --- |
| `imaxabs()` | 计算 `intmax_t` 的绝对值 |
| `imaxdiv()` | 计算 `intmax_t` 的商和余数 |
| `strtoimax()` | 将字符串转换为 `intmax_t` 类型 |
| `strtoumax()` | 将字符串转换为 `uintmax_t` 类型 |
| `wcstoimax()` | 将宽字符串转换为 `intmax_t` 类型 |
| `wcstoumax()` | 将宽字符串转换为 `uintmax_t` 类型 |

这个头文件提供最大宽度整数的转换、最大宽度整数的除法，同时还为 `<stdint.h>` 中定义的各种类型提供用于 `printf()` 和 `scanf()` 的格式说明符。

本头文件会自动包含 `<stdint.h>`。

## 宏

这些宏用于在使用诸如 `int_least16_t` 之类的类型时配合 `printf()` 和 `scanf()`……毕竟该用什么格式说明符呢？

先从 `printf()` 说起——所有这些宏都以 `PRI` 开头，后面紧跟你平时打印该类型时用的格式说明符，最后再加上位数。

例如，64 位整数的格式说明符是 `PRId64`——其中的 `d` 是因为你通常用 `"%d"` 来打印整数。

无符号 16 位整数可以用 `PRIu16` 来打印。

这些宏会展开为字符串字面量。我们可以利用 C 语言自动拼接相邻字符串字面量的特性，像下面这样使用这些说明符：

```c
#include <stdio.h> // 用于 printf()
#include <inttypes.h>

int main(void)
{
    int16_t x = 32;

    printf("The value is %" PRId16 "!\n", x);
}
```

上面第 8 行并没有施展什么魔法。事实上，如果我直接把这个宏的值打印出来：

```c
printf("%s\n", PRId16);
```

在我的系统上会得到：

```text
hd
```

这正是 `printf()` 中表示“短有符号整数”的格式说明符。

所以回到第 8 行，经过字符串字面量拼接之后，它就完全等同于我直接写了：

```c
printf("The value is %hd!\n", x);
```

下面是所有可用于 `printf()` 格式说明符的宏表格……将其中的 **N** 替换为位数，通常是 8、16、32 或 64。

| 定宽 | 最小宽度 | 最快 | 最大宽度 | 指针 |
| --- | --- | --- | --- | --- |
| `PRId`**N** | `PRIdLEAST`**N** | `PRIdFAST`**N** | `PRIdMAX` | `PRIdPTR` |
| `PRIi`**N** | `PRIiLEAST`**N** | `PRIiFAST`**N** | `PRIiMAX` | `PRIiPTR` |
| `PRIo`**N** | `PRIoLEAST`**N** | `PRIoFAST`**N** | `PRIoMAX` | `PRIoPTR` |
| `PRIu`**N** | `PRIuLEAST`**N** | `PRIuFAST`**N** | `PRIuMAX` | `PRIuPTR` |
| `PRIx`**N** | `PRIxLEAST`**N** | `PRIxFAST`**N** | `PRIxMAX` | `PRIxPTR` |
| `PRIX`**N** | `PRIXLEAST`**N** | `PRIXFAST`**N** | `PRIXMAX` | `PRIXPTR` |

再次注意中间那个小写字母（或 `X`）正对应着你平时传给 `printf()` 的常见格式说明符：`d`、`i`、`o`、`u`、`x` 和 `X`。

而对于 `scanf()`，我们也有一套类似的宏用来读入这些不同类型：

| 定宽 | 最小宽度 | 最快 | 最大宽度 | 指针 |
| --- | --- | --- | --- | --- |
| `SCNd`**N** | `SCNdLEAST`**N** | `SCNdFAST`**N** | `SCNdMAX` | `SCNdPTR` |
| `SCNi`**N** | `SCNiLEAST`**N** | `SCNiFAST`**N** | `SCNiMAX` | `SCNiPTR` |
| `SCNo`**N** | `SCNoLEAST`**N** | `SCNoFAST`**N** | `SCNoMAX` | `SCNoPTR` |
| `SCNu`**N** | `SCNuLEAST`**N** | `SCNuFAST`**N** | `SCNuMAX` | `SCNuPTR` |
| `SCNx`**N** | `SCNxLEAST`**N** | `SCNxFAST`**N** | `SCNxMAX` | `SCNxPTR` |

规律很简单：对于 `<stdint.h>` 中定义的每一种类型，这里都会定义相应的 `printf()` 和 `scanf()` 宏。

---

## `imaxabs()`

计算 `intmax_t` 的绝对值

#### 概要

```c
#include <inttypes.h>

intmax_t imaxabs(intmax_t j);
```

#### 说明

当你需要求系统上最大整数类型的绝对值时，这个函数就是为你准备的。

标准规范指出，如果该数的绝对值无法表示，则行为未定义。在二进制补码系统中，如果你试图对最小可能负数取绝对值，就会发生这种情况。

#### 返回值

返回输入值的绝对值，即 $|j|$。

#### 示例

```c
#include <stdio.h>
#include <inttypes.h>

int main(void)
{
    intmax_t j = -3490;

    printf("%jd\n", imaxabs(j)); // 3490
}
```

#### 另见

`fabs()`

---

## `imaxdiv()`

计算 `intmax_t` 的商和余数

#### 概要

```c
#include <inttypes.h>

imaxdiv_t imaxdiv(intmax_t numer, intmax_t denom);
```

#### 说明

当你想在一次运算中同时完成整数除法和取余时，这个函数就能帮你搞定。

它计算 `numer/denom` 和 `numer%denom`，并将结果封装在一个 `imaxdiv_t` 类型的结构体中返回。

这个结构体包含两个 `imaxdiv_t` 字段——`quot` 和 `rem`，供你取出想要的结果。

#### 返回值

返回一个包含该运算商和余数的 `imaxdiv_t` 结构体。

#### 示例

```c
#include <stdio.h>
#include <inttypes.h>

int main(void)
{
    intmax_t numer = INTMAX_C(3490);
    intmax_t denom = INTMAX_C(17);

    imaxdiv_t r = imaxdiv(numer, denom);

    printf("Quotient: %jd, remainder: %jd\n", r.quot, r.rem);
}
```

输出：

```text
Quotient: 205, remainder: 5
```

#### 另见

`remquo()`

---

## `strtoimax()` `strtoumax()`

将字符串转换为 `intmax_t` 和 `uintmax_t` 类型

#### 概要

```c
#include <inttypes.h>

intmax_t strtoimax(const char * restrict nptr, char ** restrict endptr,
                   int base);

uintmax_t strtoumax(const char * restrict nptr, char ** restrict endptr,
                    int base);
```

#### 说明

它们的工作方式与 `strtol()` 系列函数完全一样，只是返回值为 `intmax_t` 或 `uintmax_t`。

详情请参阅 `strtol()` 参考页。

#### 返回值

以 `intmax_t` 或 `uintmax_t` 形式返回转换后的字符串数值。

如果结果超出范围，返回值将视情况为 `INTMAX_MAX`、`INTMAX_MIN` 或 `UINTMAX_MAX`，同时 `errno` 变量会被设为 `ERANGE`。

#### 示例

下面的示例先将一个十进制数转换为 `intmax_t`，然后尝试转换一个非法的二进制数，并捕获该错误。

```c
#include <stdio.h>
#include <inttypes.h>

int main(void)
{
    intmax_t r;
    char *endptr;

    // 合法的十进制数
    r = strtoimax("123456789012345", &endptr, 10);

    if (*endptr != '\0')
        printf("Invalid digit: %c\n", *endptr);
    else
        printf("Value is %jd\n", r);

    // 下面的二进制数包含一个非法数字
    r = strtoimax("0100102010101101", &endptr, 2);

    if (*endptr != '\0')
        printf("Invalid digit: %c\n", *endptr);
    else
        printf("Value is %jd\n", r);
}
```

输出：

```text
Value is 123456789012345
Invalid digit: 2
```

#### 另见

`strtol()`, `errno`

---

## `wcstoimax()` `wcstoumax()`

将宽字符串转换为 `intmax_t` 和 `uintmax_t` 类型

#### 概要

```c
#include <stddef.h> // 用于 wchar_t
#include <inttypes.h>

intmax_t wcstoimax(const wchar_t * restrict nptr,
                   wchar_t ** restrict endptr, int base);

uintmax_t wcstoumax(const wchar_t * restrict nptr,
                    wchar_t ** restrict endptr, int base);
```

#### 说明

它们的工作方式与 `wcstol()` 系列函数完全一样，只是返回值为 `intmax_t` 或 `uintmax_t`。

详情请参阅 `wcstol()` 参考页。

#### 返回值

以 `intmax_t` 或 `uintmax_t` 形式返回转换后的宽字符串数值。

如果结果超出范围，返回值将视情况为 `INTMAX_MAX`、`INTMAX_MIN` 或 `UINTMAX_MAX`，同时 `errno` 变量会被设为 `ERANGE`。

#### 示例

下面的示例先将一个十进制数转换为 `intmax_t`，然后尝试转换一个非法的二进制数，并捕获该错误。

```c
#include <wchar.h>
#include <inttypes.h>

int main(void)
{
    intmax_t r;
    wchar_t *endptr;

    // 合法的十进制数
    r = wcstoimax(L"123456789012345", &endptr, 10);

    if (*endptr != '\0')
        wprintf(L"Invalid digit: %lc\n", *endptr);
    else
        wprintf(L"Value is %jd\n", r);

    // 下面的二进制数包含一个非法数字
    r = wcstoimax(L"0100102010101101", &endptr, 2);

    if (*endptr != '\0')
        wprintf(L"Invalid digit: %lc\n", *endptr);
    else
        wprintf(L"Value is %jd\n", r);
}
```

```text
Value is 123456789012345
Invalid digit: 2
```

#### 另见

`wcstol()`, `errno`

# `<iso646.h>` 替代运算符拼写

ISO-646 是一种与 ASCII 非常相似的字符编码标准，但它缺少了几个很关键的字符，比如 `|`、`^` 和 `~`。

由于这些字符在 C 语言中是运算符或运算符的一部分，这个头文件定义了一批宏，以防你的键盘上找不到这些字符。（而且 C++ 也可以使用这些相同的替代拼写。）

| 运算符 | `<iso646.h>` 等价宏 |
| --- | --- |
| `&&` | `and` |
| `&=` | `and_eq` |
| `&` | `bitand` |
| `|` | `bitor` |
| `~` | `compl` |
| `!` | `not` |
| `!=` | `not_eq` |
| `||` | `or` |
| `|=` | `or_eq` |
| `^` | `xor` |
| `^=` | `xor_eq` |

有趣的是，这里并没有对应 `==` 的 `eq`，而 `&` 和 `!` 尽管本来就在 ISO-646 里，却也被收录进来了。

使用示例：

```c
#include <stdio.h>
#include <iso646.h>

int main(void)
{
    int x = 12;
    int y = 30;

    if (x == 12 and y not_eq 40)
        printf("Now we know.\n");
}
```

我个人从来没见过有人包含这个头文件，但我相信偶尔还是会有人用它的。

# `<limits.h>` 数值限制

重要提示：下表中的“最小量级”是 C 标准规范所允许的最低下限。你那台牛气冲天的系统上的实际数值很可能远远超过下面这些值。

| 宏 | 最小量级 | 说明 |
| --- | --- | --- |
| `CHAR_BIT` | `8` | 一个字节中的位数 |
| `SCHAR_MIN` | `-127` | `signed char` 的最小值 |
| `SCHAR_MAX` | `127` | `signed char` 的最大值 |
| `UCHAR_MAX` | `255` | `unsigned char` 的最大值[^19] |
| `CHAR_MIN` | `0` 或 `SCHAR_MIN` | 详见下文 |
| `CHAR_MAX` | `SCHAR_MAX` 或 `UCHAR_MAX` | 详见下文 |
| `MB_LEN_MAX` | `1` | 任意区域设置下多字节字符的最大字节数 |
| `SHRT_MIN` | `-32767` | `short` 的最小值 |
| `SHRT_MAX` | `32767` | `short` 的最大值 |
| `USHRT_MAX` | `65535` | `unsigned short` 的最大值 |
| `INT_MIN` | `-32767` | `int` 的最小值 |
| `INT_MAX` | `32767` | `int` 的最大值 |
| `UINT_MAX` | `65535` | `unsigned int` 的最大值 |
| `LONG_MIN` | `-2147483647` | `long` 的最小值 |
| `LONG_MAX` | `2147483647` | `long` 的最大值 |
| `ULONG_MAX` | `4294967295` | `unsigned long` 的最大值 |
| `LLONG_MIN` | `-9223372036854775807` | `long long` 的最小值 |
| `LLONG_MAX` | `9223372036854775807` | `long long` 的最大值 |
| `ULLONG_MAX` | `18446744073709551615` | `unsigned long long` 的最大值 |

## `CHAR_MIN` 和 `CHAR_MAX`

说到 `CHAR_MIN` 和 `CHAR_MAX` 这两个宏，它们的值完全取决于你的 `char` 类型默认是有符号还是无符号的。还记得 C 语言把这事留给了具体实现去决定吗？不记得了？好吧，它确实是这么规定的。

因此，如果 `char` 默认是有符号的，那么 `CHAR_MIN` 和 `CHAR_MAX` 的值就与 `SCHAR_MIN` 和 `SCHAR_MAX` 相同。

而如果它是无符号的，那么 `CHAR_MIN` 和 `CHAR_MAX` 的值就与 `0` 和 `UCHAR_MAX` 相同。

附带好处：你可以在运行时检查 `CHAR_MIN` 是否等于 `0`，从而判断当前系统的 `char` 是有符号还是无符号的。

```c
#include <stdio.h>
#include <limits.h>

int main(void)
{
    printf("chars are %ssigned\n", CHAR_MIN == 0? "un": "");
}
```

在我的系统上，`char` 是有符号的。

## 选择正确的类型

如果你想让代码具备极佳的可移植性，就根据上表选择一个确保至少能满足你需求大小的类型。

话虽如此，大量代码不管好坏（多半是坏），都默认假设 `int` 是 32 位的，而实际上标准只保证它至少有 16 位。

如果你需要确切保证位宽，去看看 `<stdint.h>` 中的 `int_leastN_t` 类型吧。

## 二进制补码去哪儿了？

如果你看得很仔细，而且本身对这方面已有先验知识，你可能会觉得我把上面那些宏的最小值写错了。

“难道 `short` 的范围是 `32767` 到 `-32767`？不应该是到 `-32768` 吗？”

不，我没写错。标准规范列出的是这些宏的最小量级，而一些老古董系统对有符号数可能采用过不同的编码方式，最小值也就只能到这儿了。

如今几乎所有现代系统都使用二进制补码[^20]来表示有符号数，在那种系统里 `short` 的范围就是从 `32767` 到 `-32768`。你的系统大概率也是如此。

## 演示程序

下面这个程序用来打印出这些宏的值：

```c
#include <stdio.h>
#include <limits.h>

int main(void)
{
    printf("CHAR_BIT = %d\n", CHAR_BIT);
    printf("SCHAR_MIN = %d\n", SCHAR_MIN);
    printf("SCHAR_MAX = %d\n", SCHAR_MAX);
    printf("UCHAR_MAX = %d\n", UCHAR_MAX);
    printf("CHAR_MIN = %d\n", CHAR_MIN);
    printf("CHAR_MAX = %d\n", CHAR_MAX);
    printf("MB_LEN_MAX = %d\n", MB_LEN_MAX);
    printf("SHRT_MIN = %d\n", SHRT_MIN);
    printf("SHRT_MAX = %d\n", SHRT_MAX);
    printf("USHRT_MAX = %u\n", USHRT_MAX);
    printf("INT_MIN = %d\n", INT_MIN);
    printf("INT_MAX = %d\n", INT_MAX);
    printf("UINT_MAX = %u\n", UINT_MAX);
    printf("LONG_MIN = %ld\n", LONG_MIN);
    printf("LONG_MAX = %ld\n", LONG_MAX);
    printf("ULONG_MAX = %lu\n", ULONG_MAX);
    printf("LLONG_MIN = %lld\n", LLONG_MIN);
    printf("LLONG_MAX = %lld\n", LLONG_MAX);
    printf("ULLONG_MAX = %llu\n", ULLONG_MAX);
}
```

在我的 64 位 Intel 系统上使用 clang 编译运行，输出如下：

```text
CHAR_BIT = 8
SCHAR_MIN = -128
SCHAR_MAX = 127
UCHAR_MAX = 255
CHAR_MIN = -128
CHAR_MAX = 127
MB_LEN_MAX = 6
SHRT_MIN = -32768
SHRT_MAX = 32767
USHRT_MAX = 65535
INT_MIN = -2147483648
INT_MAX = 2147483647
UINT_MAX = 4294967295
LONG_MIN = -9223372036854775808
LONG_MAX = 9223372036854775807
ULONG_MAX = 18446744073709551615
LLONG_MIN = -9223372036854775808
LLONG_MAX = 9223372036854775807
ULLONG_MAX = 18446744073709551615
```

看起来我的系统大概率使用二进制补码编码来表示有符号数，我的 `char` 是有符号的，而且我的 `int` 是 32 位的。

# `<locale.h>` 区域设置处理

| 函数 | 说明 |
| --- | --- |
| `setlocale()` | 设置区域设置 |
| `localeconv()` | 获取当前区域设置的信息 |

所谓“区域设置（locale）”，就是程序根据其在这个星球上所处的地理位置应当如何运行的各种细节。

例如，在某个区域设置中，一笔金额可能会被打印为 `$123`，而在另一个区域设置中则是 `€123`。

又或者，一个区域设置使用 ASCII 编码，而另一个使用 UTF-8 编码。

默认情况下，程序运行在 `"C"` 区域设置中。它只包含一组采用单字节编码的基本字符。如果你试图在 C 区域设置下打印 UTF-8 字符，屏幕上什么也不会输出。你必须先切换到一个合适的区域设置。

## `setlocale()`

设置区域设置

#### 概要

```c
#include <locale.h>

char *setlocale(int category, const char *locale);
```

#### 说明

为指定的 `category` 设置区域设置。

`category` 可以是以下值之一：

| 类别 | 说明 |
| --- | --- |
| `LC_ALL` | 以下所有类别 |
| `LC_COLLATE` | 影响 `strcoll()` 和 `strxfrm()` 函数 |
| `LC_CTYPE` | 影响 `<ctype.h>` 中的函数 |
| `LC_MONETARY` | 影响 `localeconv()` 返回的货币信息 |
| `LC_NUMERIC` | 影响格式化 I/O 和格式化字符串函数的小数点，以及 `localeconv()` 返回的货币信息 |
| `LC_TIME` | 影响 `strftime()` 和 `wcsftime()` 函数 |

你可以传给 `locale` 参数的可移植值有三种；传入任何其他字符串都是实现定义的，且不可移植。

| 区域设置 | 说明 |
| --- | --- |
| `"C"` | 将程序设置为 C 区域设置 |
| `""` | （空字符串）将程序设置为当前系统的原生区域设置 |
| `NULL` | 不做任何更改；仅返回当前区域设置 |
| 其他 | 将程序设置为实现定义的区域设置 |

我敢打赌，最常见的调用方式是下面这句：

```c
// 将所有区域设置项都设为本地的原生区域设置

setlocale(LC_ALL, "");
```

方便的是，`setlocale()` 会返回刚刚设好的区域设置，因此你可以看到自己系统上的实际区域设置是什么。

#### 返回值

成功时，返回一个指向表示当前区域设置的字符串的指针。你不得修改这个字符串，而且它可能会被后续的 `setlocale()` 调用所改变。

失败时，返回 `NULL`。

#### 示例

在这里，我们先获取当前的区域设置，然后将其设置为原生区域设置，并打印出它究竟是什么。

```c
#include <stdio.h>
#include <locale.h>

int main(void)
{
    char *loc;

    // 获取当前区域设置
    loc = setlocale(LC_ALL, NULL);

    printf("Starting locale: %s\n", loc);

    // 将区域设置设为原生区域设置（并获取其值）
    loc = setlocale(LC_ALL, "");

    printf("Native locale: %s\n", loc);
}
```

在我的系统上的输出：

```text
Starting locale: C
Native locale: en_US.UTF-8
```

请注意，我的原生区域设置（在一台 Linux 机器上）可能与你看到的不同。

不过，在我的系统上我可以毫不费力地显式指定它，或者指定我已安装的任何其他区域设置：

```c
loc = setlocale(LC_ALL, "en_US.UTF-8"); // 不可移植
```

但还是那句话，你的系统上可能定义了不同的区域设置。

#### 另见

`localeconv()`, `strcoll()`, `strxfrm()`, `strftime()`, `wcsftime()`, `printf()`, `scanf()`, `<ctype.h>`

---

## `localeconv()`

获取当前区域设置的信息

#### 概要

```c
#include <locale.h>

struct lconv *localeconv(void);
```

#### 说明

这个函数只是返回一个指向 `struct lconv` 的指针，但它依然相当强悍。

返回的结构体中包含了关于区域设置的大量信息。以下是 `struct lconv` 的各个字段及其含义。

先说几个命名惯例。在下面的字段名中，`_p_` 表示“正数（positive）”，`_n_` 表示“负数（negative）”，而 `int_` 表示“国际（international）”。虽然其中很多字段的类型是 `char` 或 `char*`，但大多数（或者它们指向的字符串）实际上都是当作整数来处理的[^21]。

在继续之前，先要知道 `CHAR_MAX`（来自 `<limits.h>`）是 `char` 中所能保存的最大值。下面很多 `char` 类型的值都用它来表示该值在当前区域设置中不可用。

| 字段 | 说明 |
| --- | --- |
| `char *mon_decimal_point` | 货币的小数点字符，例如 `"."`。 |
| `char *mon_thousands_sep` | 货币的千位分隔符，例如 `","`。 |
| `char *mon_grouping` | 货币的分组描述（见下文）。 |
| `char *positive_sign` | 货币的正号，例如 `"+"` 或 `""`。 |
| `char *negative_sign` | 货币的负号，例如 `"-"`。 |
| `char *currency_symbol` | 货币符号，例如 `"$"`。 |
| `char frac_digits` | 打印货币金额时，小数点后要打印多少位数字，例如 `2`。 |
| `char p_cs_precedes` | 对于非负货币金额，如果 `currency_symbol` 位于数值之前则为 `1`，位于之后则为 `0`。 |
| `char n_cs_precedes` | 对于负货币金额，如果 `currency_symbol` 位于数值之前则为 `1`，位于之后则为 `0`。 |
| `char p_sep_by_space` | 决定非负金额中货币符号与数值之间的空格分隔方式（见下文）。 |
| `char n_sep_by_space` | 决定负金额中货币符号与数值之间的空格分隔方式（见下文）。 |
| `char p_sign_posn` | 决定非负值中 `positive_sign` 的位置。 |
| `char p_sign_posn` | 决定负值中 `positive_sign` 的位置。 |
| `char *int_curr_symbol` | 国际货币符号，例如 `"USD "`。 |
| `char int_frac_digits` | `frac_digits` 的国际版本。 |
| `char int_p_cs_precedes` | `p_cs_precedes` 的国际版本。 |
| `char int_n_cs_precedes` | `n_cs_precedes` 的国际版本。 |
| `char int_p_sep_by_space` | `p_sep_by_space` 的国际版本。 |
| `char int_n_sep_by_space` | `n_sep_by_space` 的国际版本。 |
| `char int_p_sign_posn` | `p_sign_posn` 的国际版本。 |
| `char int_n_sign_posn` | `n_sign_posn` 的国际版本。 |

尽管其中很多字段的类型都是 `char`，但里面存储的值应当作为整数来访问。

所有 `sep_by_space` 变体都用于控制货币符号周围的空格。有效值如下：

| 值 | 说明 |
| --- | --- |
| `0` | 货币符号与数值之间没有空格。 |
| `1` | 用空格将货币符号（以及符号位，如果有的话）与数值隔开。 |
| `2` | 如果正负号与货币符号相邻，则用空格将它们隔开；否则用空格将正负号与数值隔开。 |

所有 `sign_posn` 变体由以下值决定：

| 值 | 说明 |
| --- | --- |
| `0` | 用圆括号将数值和货币符号括起来。 |
| `1` | 将正负号字符串放在货币符号和数值前面。 |
| `2` | 将正负号字符串放在货币符号和数值后面。 |
| `3` | 将正负号字符串紧贴在货币符号前面。 |
| `4` | 将正负号字符串紧贴在货币符号后面。 |

#### 返回值

返回一个指向包含区域设置信息的结构体的指针。

程序不得修改这个结构体。

后续对 `localeconv()` 的调用可能会覆盖这个结构体，使用 `LC_ALL`、`LC_MONETARY` 或 `LC_NUMERIC` 调用 `setlocale()` 时也同样可能将其覆盖。

#### 示例

下面这个程序用来打印原生区域设置的详细信息。

```c
#include <stdio.h>
#include <locale.h>
#include <limits.h> // 用于 CHAR_MAX

void print_grouping(char *mg)
{
    int done = 0;

    while (!done) {
        if (*mg == CHAR_MAX)
            printf("CHAR_MAX ");
        else
            printf("%c ", *mg + '0');
        done = *mg == CHAR_MAX || *mg == 0;
        mg++;
    }
}

int main(void)
{
    setlocale(LC_ALL, "");

    struct lconv *lc = localeconv();

    printf("mon_decimal_point : %s\n", lc->mon_decimal_point);
    printf("mon_thousands_sep : %s\n", lc->mon_thousands_sep);
    printf("mon_grouping : ");
    print_grouping(lc->mon_grouping);
    printf("\n");
    printf("positive_sign : %s\n", lc->positive_sign);
    printf("negative_sign : %s\n", lc->negative_sign);
    printf("currency_symbol : %s\n", lc->currency_symbol);
    printf("frac_digits : %c\n", lc->frac_digits);
    printf("p_cs_precedes : %c\n", lc->p_cs_precedes);
    printf("n_cs_precedes : %c\n", lc->n_cs_precedes);
    printf("p_sep_by_space : %c\n", lc->p_sep_by_space);
    printf("n_sep_by_space : %c\n", lc->n_sep_by_space);
    printf("p_sign_posn : %c\n", lc->p_sign_posn);
    printf("p_sign_posn : %c\n", lc->p_sign_posn);
    printf("int_curr_symbol : %s\n", lc->int_curr_symbol);
    printf("int_frac_digits : %c\n", lc->int_frac_digits);
    printf("int_p_cs_precedes : %c\n", lc->int_p_cs_precedes);
    printf("int_n_cs_precedes : %c\n", lc->int_n_cs_precedes);
    printf("int_p_sep_by_space: %c\n", lc->int_p_sep_by_space);
    printf("int_n_sep_by_space: %c\n", lc->int_n_sep_by_space);
    printf("int_p_sign_posn : %c\n", lc->int_p_sign_posn);
    printf("int_n_sign_posn : %c\n", lc->int_n_sign_posn);
}
```

在我的系统上的输出：

```text
mon_decimal_point : .
mon_thousands_sep : ,
mon_grouping : 3 3 0
positive_sign :
negative_sign : -
currency_symbol : $
frac_digits : 2
p_cs_precedes : 1
n_cs_precedes : 1
p_sep_by_space : 0
n_sep_by_space : 0
p_sign_posn : 1
p_sign_posn : 1
int_curr_symbol : USD
int_frac_digits : 2
int_p_cs_precedes : 1
int_n_cs_precedes : 1
int_p_sep_by_space: 1
int_n_sep_by_space: 1
int_p_sign_posn : 1
int_n_sign_posn : 1
```

#### 另见

`setlocale()`

# `<math.h>` 数学函数

下面列出的许多函数都有如下所述的 `float` 和 `long double` 变体（例如 `pow()`、`powf()`、`powl()`）。为了不把你的眼珠子看化，下表省略了 `float` 和 `long double` 变体。

| 函数 | 说明 |
| --- | --- |
| `acos()` | 计算一个数的反余弦。 |
| `acosh()` | 计算反双曲余弦。 |
| `asin()` | 计算一个数的反正弦。 |
| `asinh()` | 计算反双曲正弦。 |
| `atan()`、`atan2()` | 计算一个数的反正切。 |
| `atanh()` | 计算反双曲正切。 |
| `cbrt()` | 计算立方根。 |
| `ceil()` | 向上取整——返回不小于给定数的最小整数。 |
| `copysign()` | 将一个值的符号复制到另一个值中。 |
| `cos()` | 计算一个数的余弦。 |
| `cosh()` | 计算双曲余弦。 |
| `erf()` | 计算给定值的误差函数。 |
| `erfc()` | 计算给定值的互补误差函数。 |
| `exp()` | 计算 $e$ 的幂。 |
| `exp2()` | 计算 $2$ 的幂。 |
| `expm1()` | 计算 $e^x - 1$。 |
| `fabs()` | 计算绝对值。 |
| `fdim()` | 返回两个数的正差值，下限截断为 `0`。 |
| `floor()` | 计算不大于给定值的最大整数。 |
| `fma()` | 浮点乘加（Floating multiply and add，又称“快速”乘加）。 |
| `fmax()`、`fmin()` | 返回两个数的最大值或最小值。 |
| `fmod()` | 计算浮点余数。 |
| `fpclassify()` | 返回给定浮点数的分类。 |
| `frexp()` | 将一个数分解为尾数部分和指数部分（以 $2$ 为底的幂）。 |
| `hypot()` | 计算直角三角形斜边的长度。 |
| `ilogb()` | 返回浮点数的指数。 |
| `isfinite()` | 如果该数不是无穷大或 NaN，则返回真。 |
| `isgreater()` | 如果一个参数大于另一个参数，则返回真。 |
| `isgreatereequal()` | 如果一个参数大于或等于另一个参数，则返回真。 |
| `isinf()` | 如果该数是无穷大，则返回真。 |
| `isless()` | 如果一个参数小于另一个参数，则返回真。 |
| `islesseequal()` | 如果一个参数小于或等于另一个参数，则返回真。 |
| `islessgreater()` | 测试一个浮点数是否小于或大于另一个浮点数。 |
| `isnan()` | 如果该数是非数值（Not-a-Number），则返回真。 |
| `isnormal()` | 如果该数是正规数，则返回真。 |
| `isunordered()` | 如果任一浮点参数为 NaN，该宏返回真。 |
| `ldexp()` | 将一个数乘以 $2$ 的整数次幂。 |
| `lgamma()` | 计算 $\|Gamma(x)\|$ 的自然对数。 |
| `log()` | 计算自然对数。 |
| `log10()` | 计算以 $10$ 为底的对数。 |
| `log2()` | 计算以 $2$ 为底的对数。 |
| `logb()` | 在给定 `FLT_RADIX` 下提取一个数的指数。 |
| `log1p()` | 计算一个数加 $1$ 后的自然对数。 |
| `lrint()` | 按当前舍入方向将 $x$ 舍入为整数并返回。 |
| `lround()`、`llround()` | 用传统的四舍五入方式对数取整，并返回一个整数。 |
| `modf()` | 提取一个数的整数部分和小数部分。 |
| `nan()` | 返回 `NAN`。 |
| `nearbyint()` | 按当前舍入方向对值进行舍入。 |
| `nextafter()` | 获取下一个（或上一个）可表示的浮点值。 |
| `nexttoward()` | 获取下一个（或上一个）可表示的浮点值。 |
| `pow()` | 计算一个值的幂。 |
| `remainder()` | 按 IEC 60559 风格计算余数。 |
| `remquo()` | 计算余数以及（部分）商。 |
| `rint()` | 按当前舍入方向对值进行舍入。 |
| `round()` | 用传统的四舍五入方式对数取整。 |
| `scalbn()`、`scalbln()` | 高效计算 $x \times r^n$，其中 $r$ 为 `FLT_RADIX`。 |
| `signbit()` | 返回一个数的符号。 |
| `sin()` | 计算一个数的正弦。 |
| `sqrt()` | 计算一个数的平方根。 |
| `tan()` | 计算一个数的正切。 |
| `tanh()` | 计算双曲正切。 |
| `tgamma()` | 计算伽马函数 $Gamma(x)$。 |
| `trunc()` | 截断浮点数的小数部分。 |

你们最喜欢的科目来啦：数学！大家好，我是数学博士，今天我要让数学变得既有趣又简单！

[呕吐声]

好吧，我知道对在座的某些人来说，数学算不上什么最棒的东西，但这些不过是一些能快速轻松帮你完成数学计算的函数——不管这些数学是你懂的、想要的，还是根本不在乎的。差不多也就这么回事了。

## 数学函数惯用法

这些数学函数中有许多都存在三种形式，分别对应函数使用的参数和/或返回类型：`float`、`double` 或 `long double`。

`float` 对应的替代形式是在函数名末尾加上 `f`。

`long double` 对应的替代形式是在函数名末尾加上 `l`。

例如，计算 $x^y$ 的 `pow()` 函数就存在以下几种形式：

```c
double pow(double x, double y);             // double
float powf(float x, float y);               // float
long double powl(long double x, long double y); // long double
```

请记住，向形参传值的效果就如同对其进行赋值一样。因此，如果你把一个 `double` 传给 `powf()`，它会选择最接近的 `float` 来存放这个 `double`。如果这个 `double` 放不下，就会发生未定义行为。

## 数学类型

在 `<math.h>` 中我们有两个令人激动的新类型：

- `float_t`
- `double_t`

`float_t` 类型至少和 `float` 一样精确，而 `double_t` 类型至少和 `double` 一样精确。

引入这些类型的初衷是，它们能够代表为了追求最高速度而存储数字的最有效方式。

它们的实际类型因实现而异，但可以通过宏 `FLT_EVAL_METHOD` 的值来确定。

| `FLT_EVAL_METHOD` | `float_t` 类型 | `double_t` 类型 |
| --- | --- | --- |
| `0` | `float` | `double` |
| `1` | `double` | `double` |
| `2` | `long double` | `long double` |
| 其他 | 由实现定义 | 由实现定义 |

对于 `FLT_EVAL_METHOD` 的所有已定义值，`float_t` 都是所有浮点计算中使用的最低精度类型。

## 数学宏

实际上这里定义了不少宏，但大多数我们都会在下面各自对应的参考条目中介绍。

不过这里先提两个：

`NAN` 表示非数值（Not-A-Number）。

定义在 `<float.h>` 中的是 `FLT_RADIX`：浮点数所使用的数制基数。它通常是 `2`，但也可能是其他值。

## 数学错误

众所周知，数学永远不会出任何差错……除了什么都可能出错！

因此，使用其中某些函数时可能会遇到以下几种错误：

- **值域错误（Range errors）**：指某个结果超出了结果类型所能存储的范围。
- **定义域错误（Domain errors）**：指你传入了一个在该函数上没有定义结果的参数。
- **极点错误（Pole errors）**：指当 $x$ 趋近于给定参数时，函数的极限为无穷大。
- **上溢错误（Overflow errors）**：指结果非常大，若不引入巨大的舍入误差就无法存储。
- **下溢错误（Underflow errors）**：与上溢错误类似，只不过是针对非常小的数。

现在，当这些错误发生时，C 数学库可以做两件事之一：

- 将 `errno` 设置为某个值，或者……
- 引发一个浮点异常。

具体发生什么可能因系统而异。你可以通过查看变量 `math_errhandling` 的值来进行检查。它会等同于下列值之一[^22]：

| `math_errhandling` | 说明 |
| --- | --- |
| `MATH_ERRNO` | 系统使用 `errno` 报告数学错误。 |
| `MATH_ERREXCEPT` | 系统使用异常报告数学错误。 |
| `MATH_ERRNO | MATH_ERREXCEPT` | 系统两者都用！（那是按位或！） |

你不允许修改 `math_errhandling`。

有关异常如何工作及其含义的更完整说明，请参阅 `<fenv.h>` 一节。

## 数学编译指令

简而言之，编译指令（pragma）提供了各种控制编译器行为的方法。在这里，我们讨论的是控制 C 数学库的工作方式。

具体来说，我们有一个可以关闭和开启的编译指令 `FP_CONTRACT`。

这是什么意思呢？

首先，请记住表达式中的任何运算都可能引入舍入误差。因此，表达式的每一步都可能引入更多的舍入误差。

但如果编译器知道一种绝密招数，可以把你写的表达式转换成一条单指令，从而减少运算步骤、避免中间舍入误差的产生呢？

它能这么用吗？我的意思是，这样做得到的结果，会与你让舍入误差在每一步都落定下来的结果有所不同……

正因为结果会有所不同，你可以告诉编译器你是否允许它这么做。

如果你想允许它：

```c
#pragma STDC FP_CONTRACT ON
```

而如果想禁止它：

```c
#pragma STDC FP_CONTRACT OFF
```

如果你在全局作用域中执行此操作，它会一直保持你设定的状态，直到你再次更改它。

如果你在块作用域中执行此操作，当该块结束时，它会恢复为块外部的值。

`FP_CONTRACT` 编译指令的初始值因系统而异。

---

## `fpclassify()`

返回给定浮点数的分类。

#### 概要

```c
#include <math.h>

int fpclassify(any_floating_type x);
```

#### 说明

这个浮点数代表的究竟是什么实体？都有哪些可能呢？

我们习惯了浮点数是像 `3.14` 或 `3490.0001` 这样的普通老实数。

但浮点数也可以表示诸如无穷大或非数值（`NAN`）之类的东西。这个函数会告诉你参数属于哪一种浮点数类型。

这是一个宏，因此你可以将它用于 `float`、`double`、`long double` 或任何类似的类型。

#### 返回值

根据参数的分类返回以下宏之一：

| 分类 | 说明 |
| --- | --- |
| `FP_INFINITE` | 该数是无穷大。 |
| `FP_NAN` | 该数是非数值（`NAN`）。 |
| `FP_NORMAL` | 只是一个普通数。 |
| `FP_SUBNORMAL` | 该数是次正规数（sub-normal number）。 |
| `FP_ZERO` | 该数是零。 |

对次正规数的讨论超出了本指南的范围，也是大多数开发者一辈子都不会打交道的东西。简而言之，它是一种表示非常小的数的方式，而这些数通常会下舍入为零。如果你想了解更多，请参阅维基百科关于非规格化数（denormal numbers）的页面[^23]。

#### 示例

打印各种数字的分类。

```c
#include <stdio.h>
#include <math.h>

const char *get_classification(double n)
{
    switch (fpclassify(n)) {
        case FP_INFINITE:  return "infinity";
        case FP_NAN:       return "not a number";
        case FP_NORMAL:    return "normal";
        case FP_SUBNORMAL: return "subnormal";
        case FP_ZERO:      return "zero";
    }

    return "unknown";
}

int main(void)
{
    printf("    1.23: %s\n", get_classification(1.23));
    printf("     0.0: %s\n", get_classification(0.0));
    printf("sqrt(-1): %s\n", get_classification(sqrt(-1)));
    printf("1/tan(0): %s\n", get_classification(1/tan(0)));
    printf("  1e-310: %s\n", get_classification(1e-310)); // 非常小！
}
```

输出[^24]：

```
    1.23: normal
     0.0: zero
sqrt(-1): not a number
1/tan(0): infinity
  1e-310: subnormal
```

#### 另见

`isfinite()`、`isinf()`、`isnan()`、`isnormal()`、`signbit()`

---

## `isfinite()`、`isinf()`、`isnan()`、`isnormal()`

如果一个数符合某种分类，则返回真。

#### 概要

```c
#include <math.h>

int isfinite(any_floating_type x);

int isinf(any_floating_type x);

int isnan(any_floating_type x);

int isnormal(any_floating_type x);
```

#### 说明

这些是 `fpclassify()` 的辅助宏。既然是宏，它们适用于任何浮点类型。

| 宏 | 说明 |
| --- | --- |
| `isfinite()` | 如果该数不是无穷大或 NaN，则返回真。 |
| `isinf()` | 如果该数是无穷大，则返回真。 |
| `isnan()` | 如果该数是非数值（Not-a-Number），则返回真。 |
| `isnormal()` | 如果该数是正规数，则返回真。 |

有关正规数和次正规数的更多肤浅讨论，请参阅 `fpclassify()`。

#### 返回值

真返回非零值，假返回零。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf(" isfinite(1.23): %d\n", isfinite(1.23));     // 1
    printf(" isinf(1/tan(0)): %d\n", isinf(1/tan(0)));   // 1
    printf(" isnan(sqrt(-1)): %d\n", isnan(sqrt(-1)));   // 1
    printf("isnormal(1e-310): %d\n", isnormal(1e-310));  // 0
}
```

#### 另见

`fpclassify()`、`signbit()`

---

## `signbit()`

返回一个数的符号。

#### 概要

```c
#include <math.h>

int signbit(any_floating_type x);
```

#### 说明

这个宏接受任意浮点数，并返回一个指示该数符号（正或负）的值。

#### 返回值

如果符号为负则返回 `1`，否则返回 `0`。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%d\n", signbit(3490.0)); // 0
    printf("%d\n", signbit(-37.0));  // 1
}
```

#### 另见

`fpclassify()`、`isfinite()`、`isinf()`、`isnan()`、`isnormal()`、`copysign()`

---

## `acos()`、`acosf()`、`acosl()`

计算一个数的反余弦。

#### 概要

```c
#include <math.h>

double acos(double x);
float acosf(float x);
long double acosl(long double x);
```

#### 说明

计算一个数的反余弦，结果以弧度表示。（也就是余弦值为 `x` 的那个值。）该数必须位于 `-1.0` 到 `1.0` 的范围内。

给那些已经不记得的朋友提个醒：弧度（radian）是另一种度量角度的方式，就像角度（degree）一样。要在角度和弧度之间互相转换，可以使用以下代码：

```c
pi = 3.14159265358979;
degrees = radians * 180 / pi;
radians = degrees * pi / 180;
```

#### 返回值

返回 `x` 的反余弦，除非 `x` 超出范围。在超出范围的情况下，`errno` 将被设为 `EDOM`，且返回值为 NaN。不同变体返回不同的类型。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    double acosx;
    long double ldacosx;

    acosx = acos(0.2);
    ldacosx = acosl(0.3L);

    printf("%f\n", acosx);
    printf("%Lf\n", ldacosx);
}
```

#### 另见

`asin()`、`atan()`、`atan2()`、`cos()`

---

## `asin()`、`asinf()`、`asinl()`

计算一个数的反正弦。

#### 概要

```c
#include <math.h>

double asin(double x);
float asinf(float x);
long double asinl(long double x);
```

#### 说明

计算一个数的反正弦，结果以弧度表示。（也就是正弦值为 `x` 的那个值。）该数必须位于 `-1.0` 到 `1.0` 的范围内。

给那些已经不记得的朋友提个醒：弧度是另一种度量角度的方式，就像角度一样。要在角度和弧度之间互相转换，可以使用以下代码：

```c
pi = 3.14159265358979;
degrees = radians * 180 / pi;
radians = degrees * pi / 180;
```

#### 返回值

返回 `x` 的反正弦，除非 `x` 超出范围。在超出范围的情况下，`errno` 将被设为 `EDOM`，且返回值为 NaN。不同变体返回不同的类型。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    double asinx;
    long double ldasinx;

    asinx = asin(0.2);
    ldasinx = asinl(0.3L);

    printf("%f\n", asinx);
    printf("%Lf\n", ldasinx);
}
```

#### 另见

`acos()`、`atan()`、`atan2()`、`sin()`

---

## `atan()`、`atanf()`、`atanl()`、`atan2()`、`atan2f()`、`atan2l()`

计算一个数的反正切。

#### 概要

```c
#include <math.h>

double atan(double x);
float atanf(float x);
long double atanl(long double x);

double atan2(double y, double x);
float atan2f(float y, float x);
long double atan2l(long double y, long double x);
```

#### 说明

计算一个数的反正切，结果以弧度表示。（也就是正切值为 `x` 的那个值。）

`atan2()` 变体与将 `y / x` 作为参数调用 `atan()` 几乎一样……只不过 `atan2()` 会利用这两个值来确定结果所在的正确象限。

给那些已经不记得的朋友提个醒：弧度是另一种度量角度的方式，就像角度一样。要在角度和弧度之间互相转换，可以使用以下代码：

```c
pi = 3.14159265358979;
degrees = radians * 180 / pi;
radians = degrees * pi / 180;
```

#### 返回值

`atan()` 系列函数返回 `x` 的反正切，结果介于 `PI/2` 和 `-PI/2` 之间。`atan2()` 系列函数返回一个介于 `PI` 和 `-PI` 之间的角度。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    double atanx;
    long double ldatanx;

    atanx = atan(0.7);
    ldatanx = atanl(0.3L);

    printf("%f\n", atanx);
    printf("%Lf\n", ldatanx);

    atanx = atan2(7, 10);
    ldatanx = atan2l(3L, 10L);

    printf("%f\n", atanx);
    printf("%Lf\n", ldatanx);
}
```

#### 另见

`tan()`、`asin()`、`atan()`

---

## `cos()`、`cosf()`、`cosl()`

计算一个数的余弦。

#### 概要

```c
#include <math.h>

double cos(double x)
float cosf(float x)
long double cosl(long double x)
```

#### 说明

计算值 `x` 的余弦，其中 `x` 以弧度表示。

给那些已经不记得的朋友提个醒：弧度是另一种度量角度的方式，就像角度一样。要在角度和弧度之间互相转换，可以使用以下代码：

```c
pi = 3.14159265358979;
degrees = radians * 180 / pi;
radians = degrees * pi / 180;
```

#### 返回值

返回 `x` 的余弦。不同变体返回不同的类型。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    double cosx;
    long double ldcosx;

    cosx = cos(3490.0); // 转啊转，转不停！
    ldcosx = cosl(3.490L);

    printf("%f\n", cosx);
    printf("%Lf\n", ldcosx);
}
```

#### 另见

`sin()`、`tan()`、`acos()`

---

## `sin()`、`sinf()`、`sinl()`

计算一个数的正弦。

#### 概要

```c
#include <math.h>

double sin(double x);
float sinf(float x);
long double sinl(long double x);
```

#### 说明

计算值 `x` 的正弦，其中 `x` 以弧度表示。

给那些已经不记得的朋友提个醒：弧度是另一种度量角度的方式，就像角度一样。要在角度和弧度之间互相转换，可以使用以下代码：

```c
pi = 3.14159265358979;
degrees = radians * 180 / pi;
radians = degrees * pi / 180;
```

#### 返回值

返回 `x` 的正弦。不同变体返回不同的类型。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    double sinx;
    long double ldsinx;

    sinx = sin(3490.0); // 转啊转，转不停！
    ldsinx = sinl(3.490L);

    printf("%f\n", sinx);
    printf("%Lf\n", ldsinx);
}
```

#### 另见

`cos()`、`tan()`、`asin()`

---

## `tan()`、`tanf()`、`tanl()`

计算一个数的正切。

#### 概要

```c
#include <math.h>

double tan(double x)
float tanf(float x)
long double tanl(long double x)
```

#### 说明

计算值 `x` 的正切，其中 `x` 以弧度表示。

给那些已经不记得的朋友提个醒：弧度是另一种度量角度的方式，就像角度一样。要在角度和弧度之间互相转换，可以使用以下代码：

```c
pi = 3.14159265358979;
degrees = radians * 180 / pi;
radians = degrees * pi / 180;
```

#### 返回值

返回 `x` 的正切。不同变体返回不同的类型。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    double tanx;
    long double ldtanx;

    tanx = tan(3490.0); // 转啊转，转不停！
    ldtanx = tanl(3.490L);

    printf("%f\n", tanx);
    printf("%Lf\n", ldtanx);
}
```

#### 另见

`sin()`、`cos()`、`atan()`、`atan2()`

---

## `acosh()`、`acoshf()`、`acoshl()`

计算反双曲余弦。

#### 概要

```c
#include <math.h>

double acosh(double x);

float acoshf(float x);

long double acoshl(long double x);
```

#### 说明

三角函数爱好者可以欢呼了！C 语言有反双曲余弦！

这些函数返回 `x` 的非负反双曲余弦，`x` 必须大于或等于 `1`。

#### 返回值

返回位于区间 $[0, +\infty]$ 内的反双曲余弦。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("acosh 1.8 = %f\n", acosh(1.8)); // 1.192911
}
```

#### 另见

`asinh()`

---

## `asinh()`、`asinhf()`、`asinhl()`

计算反双曲正弦。

#### 概要

```c
#include <math.h>

double asinh(double x);

float asinhf(float x);

long double asinhl(long double x);
```

#### 说明

三角函数爱好者可以欢呼了！C 语言有反双曲正弦！

这些函数返回 `x` 的反双曲正弦。

#### 返回值

返回反双曲正弦。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("asinh 1.8 = %f\n", asinh(1.8)); // 1.350441
}
```

#### 另见

`acosh()`

---

## `atanh()`、`atanhf()`、`atanhl()`

计算反双曲正切。

#### 概要

```c
#include <math.h>

double atanh(double x);

float atanhf(float x);

long double atanhl(long double x);
```

#### 说明

这些函数计算 `x` 的反双曲正切，`x` 必须位于区间 $[-1, +1]$ 内。恰好传入 $-1$ 或 $+1$ 可能会导致极点错误。

#### 返回值

返回 `x` 的反双曲正切。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("atanh 0.5 = %f\n", atanh(0.5)); // 0.549306
}
```

#### 另见

`acosh()`、`asinh()`

---

## `cosh()`、`coshf()`、`coshl()`

计算双曲余弦。

#### 概要

```c
#include <math.h>

double cosh(double x);

float coshf(float x);

long double coshl(long double x);
```

#### 说明

不出所料，这些函数计算 `x` 的双曲余弦。如果 `x` 过大，可能会发生值域错误。

#### 返回值

返回 `x` 的双曲余弦。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("cosh 0.5 = %f\n", cosh(0.5)); // 1.127626
}
```

#### 另见

`sinh()`、`tanh()`

---

## `sinh()`、`sinhf()`、`sinhl()`

计算双曲正弦。

#### 概要

```c
#include <math.h>

double sinh(double x);

float sinhf(float x);

long double sinhl(long double x);
```

#### 说明

不出所料，这些函数计算 `x` 的双曲正弦。如果 `x` 过大，可能会发生值域错误。

#### 返回值

返回 `x` 的双曲正弦。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("sinh 0.5 = %f\n", sinh(0.5)); // 0.521095
}
```

#### 另见

`sinh()`、`tanh()`

---

## `tanh()`、`tanhf()`、`tanhl()`

计算双曲正切。

#### 概要

```c
#include <math.h>

double tanh(double x);

float tanhf(float x);

long double tanhl(long double x);
```

#### 说明

不出所料，这些函数计算 `x` 的双曲正切。

谢天谢地，这是我要写的最后一个与三角函数相关的手册页了。

#### 返回值

返回 `x` 的双曲正切。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("tanh 0.5 = %f\n", tanh(0.5)); // 0.462117
}
```

#### 另见

`cosh()`、`sinh()`

---

## `exp()`、`expf()`、`expl()`

计算 $e$ 的幂。

#### 概要

```c
#include <math.h>

double exp(double x);

float expf(float x);

long double expl(long double x);
```

#### 说明

计算 $e^x$，其中 $e$ 是欧拉数[^25]。

数字 $e$ 以莱昂哈德·欧拉（Leonhard Euler，生于 1707 年 4 月 15 日）命名——他干的诸多事迹之一，就是让这本参考页比原本需要的更长了。

#### 返回值

返回 $e^x$。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("exp(1) = %f\n", exp(1)); // 2.718282
    printf("exp(2) = %f\n", exp(2)); // 7.389056
}
```

#### 另见

`exp2()`、`expm1()`、`pow()`、`log()`

---

## `exp2()`、`exp2f()`、`exp2l()`

计算 $2$ 的幂。

#### 概要

```c
#include <math.h>

double exp2(double x);

float exp2f(float x);

long double exp2l(long double x);
```

#### 说明

这些函数计算 $2$ 的幂。非常令人激动，因为计算机最讲究的就是 $2$ 的幂！

它们很可能比用 `pow()` 来做同样的事更快。

它们也同样支持小数指数。

如果 `x` 过大，会发生值域错误。

#### 返回值

`exp2()` 返回 $2^x$。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("2^3 = %f\n", exp2(3));     // 2^3 = 8.000000
    printf("2^8 = %f\n", exp2(8));     // 2^8 = 256.000000
    printf("2^0.5 = %f\n", exp2(0.5)); // 2^0.5 = 1.414214
}
```

#### 另见

`exp()`、`pow()`

---

## `expm1()`、`expm1f()`、`expm1l()`

计算 $e^x - 1$。

#### 概要

```c
#include <math.h>

double expm1(double x);

float expm1f(float x);

long double expm1l(long double x);
```

#### 说明

它和 `exp()` 如出一辙，只不过——剧情反转！——它会把结果再减去一。

有关 $e$ 是什么的更多讨论，请参阅 `exp()` 手册页。

如果 `x` 极其巨大，可能会发生值域错误。

对于接近零的较小 `x` 值，`expm1(x)` 可能比直接计算 `exp(x)-1` 更精确。

#### 返回值

返回 $e^x - 1$。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%f\n", expm1(2.34)); // 9.381237
}
```

#### 另见

`exp()`

---

## `frexp()`、`frexpf()`、`frexpl()`

将一个数分解为尾数部分和指数部分（以 $2$ 为底的幂）。

#### 概要

```c
#include <math.h>

double frexp(double value, int *exp);

float frexpf(float value, int *exp);

long double frexpl(long double value, int *exp);
```

#### 说明

如果你有一个浮点数，可以把它分解成尾数（小数）部分和指数部分（以 $2$ 为底的幂）。

例如，如果你有数字 `1234.56`，它可以写成 $2$ 的幂的倍数形式，如下所示：

$$1234.56 = 0.6028125 \times 2^(11)$$

而你可以用这个函数拿到该等式中的 `0.6028125` 和 `11` 这两部分。

至于为什么要这么做，我有一个简单的回答：我不知道。我找不到它的用途。K&R2 以及我能查到的其他所有资料都只讲了怎么用，而没讲你为什么可能想用它。

C99 Rationale 文档如是说：

> 函数 `frexp`、`ldexp` 和 `modf` 是供标准库其余部分使用的底层原语。曾有人出于与弃用 `ecvt`、`fcvt` 和 `gcvt` 相同的理由主张将它们移除，但支持者将它们保留了下来供一般用途使用。它们的使用存在问题：在非二进制架构上，`ldexp` 可能会损失精度，而 `frexp` 可能会效率低下。

好了，就是这么回事。万一你用得上呢。

#### 返回值

`frexp()` 返回 `value` 的尾数部分，范围在 `0.5`（含）到 `1`（不含）之间，或为 `0`。同时，它会将以 $2$ 为底的指数存储在 `exp` 所指向的变量中。

如果你传入零，返回值以及 `exp` 所指向的变量都将为零。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    double frac;
    int expt;

    frac = frexp(1234.56, &expt);
    printf("1234.56 = %.7f x 2^%d\n", frac, expt);
}
```

输出：

```
1234.56 = 0.6028125 x 2^11
```

#### 另见

`ldexp()`、`ilogb()`、`modf()`

---

## `ilogb()`、`ilogbf()`、`ilogbl()`

返回浮点数的指数。

#### 概要

```c
#include <math.h>

int ilogb(double x);

int ilogbf(float x);

int ilogbl(long double x);
```

#### 说明

这会给出给定数字的指数……它有点古怪，因为指数取决于 `FLT_RADIX` 的值。如今它通常都是 `2`——但并不保证！

它实际返回的是 $log_r |x|$，其中 $r$ 是 `FLT_RADIX`。

对于无效的 `x` 值，或当返回值超出返回类型的范围时，可能会发生定义域错误或值域错误。

#### 返回值

根据 `FLT_RADIX` 确定的给定数绝对值的指数。

具体来说，即 $log_r |x|$，其中 $r$ 是 `FLT_RADIX`。

如果你传入 `0`，它会返回 `FP_ILOGB0`。

如果你传入无穷大，它会返回 `INT_MAX`。

如果你传入 NaN，它会返回 `FP_ILOGBNAN`。

规范接着说，`FP_ILOGB0` 的值要么是 `INT_MIN`，要么是 `-INT_MAX`。而 `FP_ILOGBNAN` 的值应当是 `INT_MAX` 或 `INT_MIN`——如果这多少有点用的话。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%d\n", ilogb(257)); // 8
    printf("%d\n", ilogb(256)); // 8
    printf("%d\n", ilogb(255)); // 7
}
```

#### 另见

`frexp()`、`logb()`

---

## `ldexp()`、`ldexpf()`、`ldexpl()`

将一个数乘以 $2$ 的整数次幂。

#### 概要

```c
#include <math.h>

double ldexp(double x, int exp);

float ldexpf(float x, int exp);

long double ldexpl(long double x, int exp);
```

#### 说明

这些函数将给定的数 `x` 乘以 $2$ 的 `exp` 次幂。

#### 返回值

返回 $x \times 2^(italic(\text{exp}))$。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("1 x 2^10 = %f\n", ldexp(1, 10));
    printf("5.67 x 2^7 = %f\n", ldexp(5.67, 7));
}
```

输出：

```
1 x 2^10 = 1024.000000
5.67 x 2^7 = 725.760000
```

#### 另见

`exp()`

---

## `log()`、`logf()`、`logl()`

计算自然对数。

#### 概要

```c
#include <math.h>

double log(double x);

float logf(float x);

long double logl(long double x);
```

#### 说明

自然对数！于是举国欢腾。

这些函数计算一个数以 $e$ 为底的对数，$log_e x$，即 $ln x$。

换句话说，对于给定的 $x$，求解满足 $x = e^y$ 的 $y$。

#### 返回值

给定值以 $e$ 为底的对数，$log_e x$，即 $ln x$。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    const double e = 2.718281828459045;

    printf("%f\n", log(3490.2)); // 8.157714
    printf("%f\n", log(e));      // 1.000000
}
```

#### 另见

`exp()`、`log10()`、`log1p()`

---

## `log10()`、`log10f()`、`log10l()`

计算一个数以 $10$ 为底的对数。

#### 概要

```c
#include <math.h>

double log10(double x);

float log10f(float x);

long double log10l(long double x);
```

#### 说明

正当你在想可能得动用对数运算法则来算这个东西时，一个函数从天而降把你救了出来。

这些函数计算一个数以 $10$ 为底的对数，$log_(10) x$。

换句话说，对于给定的 $x$，求解满足 $x = 10^y$ 的 $y$。

#### 返回值

返回 `x` 以 $10$ 为底的对数，$log_(10) x$。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%f\n", log10(3490.2)); // 3.542850
    printf("%f\n", log10(10));     // 1.000000
}
```

#### 另见

`pow()`、`log()`

---

## `log1p()`、`log1pf()`、`log1pl()`

计算一个数加 $1$ 后的自然对数。

#### 概要

```c
#include <math.h>

double log1p(double x);

float log1pf(float x);

long double log1pl(long double x);
```

#### 说明

此函数计算 $log_e (1 + x)$，即 $ln(1 + x)$。

它的作用就如同调用：

```c
log(1 + x)
```

只不过对于较小的 `x` 值，它可能会更精确。

所以如果你的 `x` 数量级很小，请用这个函数。

#### 返回值

返回 $log_e (1 + x)$，即 $ln(1 + x)$。

#### 示例

计算一些较大和较小的对数值，看看 `log1p()` 与 `log()` 之间的差异：

```c
#include <stdio.h>
#include <float.h> // 用于 LDBL_DECIMAL_DIG
#include <math.h>

int main(void)
{
    printf("Big log1p()  : %.*Lf\n", LDBL_DECIMAL_DIG-1, log1pl(9));
    printf("Big log()    : %.*Lf\n", LDBL_DECIMAL_DIG-1, logl(1 + 9));

    printf("Small log1p(): %.*Lf\n", LDBL_DECIMAL_DIG-1, log1pl(0.01));
    printf("Small log()  : %.*Lf\n", LDBL_DECIMAL_DIG-1, logl(1 + 0.01));
}
```

在我系统上的输出：

```
Big log1p()  : 2.30258509299404568403
Big log()    : 2.30258509299404568403
Small log1p(): 0.00995033085316808305
Small log()  : 0.00995033085316809164
```

#### 另见

`log()`

---

## `log2()`、`log2f()`、`log2l()`

计算一个数以 $2$ 为底的对数。

#### 概要

```c
#include <math.h>

double log2(double x);

float log2f(float x);

long double log2l(long double x);
```

#### 说明

哇哦！你以为对数函数已经讲完了吗？我们才刚刚开始呢！

这个函数计算 $log_2 x$。也就是说，计算满足 $x = 2^y$ 的 $y$。

我就爱这些 $2$ 的幂！

#### 返回值

返回给定值以 $2$ 为底的对数，$log_2 x$。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%f\n", log2(3490.2)); // 11.769094
    printf("%f\n", log2(256));    // 8.000000
}
```

#### 另见

`log()`

---

## `logb()`、`logbf()`、`logbl()`

在给定 `FLT_RADIX` 下提取一个数的指数。

#### 概要

```c
#include <math.h>

double logb(double x);

float logbf(float x);

long double logbl(long double x);
```

#### 说明

此函数返回该数以 `FLT_RADIX` 为基数时的指数的整数部分，即 $log_r |x|$ 的整数部分，其中 $r$ 为 `FLT_RADIX`。小数部分会被截断。

如果该数是次正规数[^26]，`logb()` 会将其视作正规数一样处理。

如果 `x` 为 `0`，可能会发生定义域错误或极点错误。

#### 返回值

此函数返回 $log_r |x|$ 的整数部分，其中 $r$ 为 `FLT_RADIX`。

#### 示例

```c
#include <stdio.h>
#include <float.h> // 用于 FLT_RADIX
#include <math.h>

int main(void)
{
    printf("FLT_RADIX = %d\n", FLT_RADIX);
    printf("%f\n", logb(3490.2));
    printf("%f\n", logb(256));
}
```

输出：

```
FLT_RADIX = 2
11.000000
8.000000
```

#### 另见

`ilogb()`

---

## `modf()`、`modff()`、`modfl()`

提取一个数的整数部分和小数部分。

#### 概要

```c
#include <math.h>

double modf(double value, double *iptr);

float modff(float value, float *iptr);

long double modfl(long double value, long double *iptr);
```

#### 说明

如果你有一个浮点数，比如 `123.456`，这个函数会提取出它的整数部分（`123.0`）和小数部分（`0.456`）。这跟杰森·斯坦森（Jason Statham）最新动作大片的剧情一模一样，纯属巧合。

整数部分和小数部分都会保留传入的 `value` 的符号。

整数部分会存储在 `iptr` 所指向的地址中。

有关标准库中为何包含此函数，请参阅 `frexp()` 中的说明。

#### 返回值

这些函数返回该数的小数部分。整数部分存储在 `iptr` 所指向的地址中。整数部分和小数部分都会保留传入的 `value` 的符号。

#### 示例

```c
#include <stdio.h>
#include <math.h>

void print_parts(double x)
{
    double i, f;

    f = modf(x, &i);

    printf("Entire number  : %f\n", x);
    printf("Integral part  : %f\n", i);
    printf("Fractional part: %f\n\n", f);
}

int main(void)
{
    print_parts(123.456);
    print_parts(-123.456);
}
```

输出：

```
Entire number  : 123.456000
Integral part  : 123.000000
Fractional part: 0.456000

Entire number  : -123.456000
Integral part  : -123.000000
Fractional part: -0.456000
```

#### 另见

`frexp()`

---

## `scalbn()`, `scalbnf()`, `scalbnl()`, `scalbln()`, `scalblnf()`, `scalblnl()`

高效地计算 $x \times r^n$，其中 $r$ 为 `FLT_RADIX`。

#### 概要

```c
#include <math.h>

double scalbn(double x, int n);
float scalbnf(float x, int n);
long double scalbnl(long double x, int n);
double scalbln(double x, long int n);
float scalblnf(float x, long int n);
long double scalblnl(long double x, long int n);
```

#### 说明

这组函数高效地计算 $x \times r^n$，其中 $r$ 是 `FLT_RADIX`。

如果 `FLT_RADIX` 恰好为 `2`（但这并不保证！），那么它的效果就和 `exp2()` 一样。

这组函数的名字对你来说应该一目了然。很明显，它们都以前缀“scalb”开头，意思是……

……好吧，我招了！我完全不知道它是什么意思。我查遍了资料也没找到答案！

不过我们可以来看看后缀：

| 后缀 | 含义 |
| --- | --- |
| `n` | `scalbn()`——指数 `n` 为 `int` |
| `nf` | `scalbnf()`——`scalbn()` 的 `float` 版本 |
| `nl` | `scalbnl()`——`scalbn()` 的 `long double` 版本 |
| `ln` | `scalbln()`——指数 `n` 为 `long int` |
| `lnf` | `scalblnf()`——`scalbln()` 的 `float` 版本 |
| `lnl` | `scalblnl()`——`scalbln()` 的 `long double` 版本 |

所以虽然我对“scalb”依然一头雾水，但至少把后缀这部分搞明白了。

对于较大的数值，可能会发生值域错误（range error）。

#### 返回值

返回 $x \times r^n$，其中 $r$ 为 `FLT_RADIX`。

#### 示例

```c
#include <stdio.h>
#include <math.h>
#include <float.h>

int main(void)
{
    printf("FLT_RADIX = %d\n\n", FLT_RADIX);
    printf("scalbn(3, 8) = %f\n", scalbn(2, 8));
    printf("scalbnf(10.2, 20) = %f\n", scalbnf(10.2, 20));
}
```

在我的系统上的输出：

```
FLT_RADIX = 2

scalbn(3, 8) = 512.000000
scalbn(10.2, 20.7) = 10695475.200000
```

#### 另见

`exp2()`, `pow()`

---

## `cbrt()`, `cbrtf()`, `cbrtl()`

计算立方根。

#### 概要

```c
#include <math.h>

double cbrt(double x);
float cbrtf(float x);
long double cbrtl(long double x);
```

#### 说明

计算 `x` 的立方根，即 $x^(1/3)$、$root(3, x)$。

#### 返回值

返回 `x` 的立方根，即 $x^(1/3)$、$root(3, x)$。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("cbrt(1729.03) = %f\n", cbrt(1729.03));
}
```

输出：

```
cbrt(1729.03) = 12.002384
```

#### 另见

`sqrt()`, `pow()`

---

## `fabs()`, `fabsf()`, `fabsl()`

计算绝对值。

#### 概要

```c
#include <math.h>

double fabs(double x);
float fabsf(float x);
long double fabsl(long double x);
```

#### 说明

这组函数直截了当地返回 `x` 的绝对值，也就是 $|x|$。

如果你对绝对值的概念有点生疏，其实意思就是不管 `x` 是不是负数，结果都是正数。它只是把负号剥掉而已。

#### 返回值

返回 `x` 的绝对值，即 $|x|$。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("fabs(3490.0) = %f\n", fabs(3490.0));    // 3490.000000
    printf("fabs(-3490.0) = %f\n", fabs(3490.0));   // 3490.000000
}
```

#### 另见

`abs()`, `copysign()`, `imaxabs()`

---

## `hypot()`, `hypotf()`, `hypotl()`

计算三角形斜边的长度。

#### 概要

```c
#include <math.h>

double hypot(double x, double y);
float hypotf(float x, float y);
long double hypotl(long double x, long double y);
```

#### 说明

勾股定理[^27]的粉丝们欢呼吧！这就是你们翘首以盼的函数！

如果你知道直角三角形两条直角边的长度 `x` 和 `y`，就可以用这个函数算出斜边（最长、斜着的那条边）的长度。

具体来说，它计算的是两条直角边平方和的平方根：$\sqrt{x^2 + y^2}$。

#### 返回值

返回两条直角边长为 `x` 和 `y` 的直角三角形的斜边长度：$\sqrt{x^2 + y^2}$。

#### 示例

```c
printf("%f\n", hypot(3, 4));  // 5.000000
```

#### 另见

`sqrt()`

---

## `pow()`, `powf()`, `powl()`

计算一个值的幂。

#### 概要

```c
#include <math.h>

double pow(double x, double y);
float powf(float x, float y);
long double powl(long double x, long double y);
```

#### 说明

计算 `x` 的 `y` 次幂：$x^y$。

这些参数可以是小数。

#### 返回值

返回 `x` 的 `y` 次幂：$x^y$。

在以下情况下可能会发生定义域错误（domain error）：

- `x` 是有限负数且 `y` 是有限非整数；
- `x` 为零且 `y` 为零。

如果 `x` 为零且 `y` 为负数，可能会发生定义域错误或极点错误（pole error）。

对于较大的数值，可能会发生值域错误。

#### 示例

```c
printf("%f\n", pow(3, 4));     // 3^4 = 81.000000
printf("%f\n", pow(2, 0.5));   // 2 的平方根 = 1.414214
```

#### 另见

`exp()`, `exp2()`, `sqrt()`, `cbrt()`

---

## `sqrt()`

计算一个数的平方根。

#### 概要

```c
#include <math.h>

double sqrt(double x);
float sqrtf(float x);
long double sqrtl(long double x);
```

#### 说明

计算一个数的平方根：$\sqrt{x}$。对于不知道什么是平方根的读者，我可不打算解释。只需记住，一个数的平方根给出的值，在自身平方（自己乘以自己）后会得到原来的那个数。

好吧，行——我终究还是解释了一遍，但那只是因为我想显摆一下。我又没给你举什么例子，比如九的平方根是三，因为三乘以三等于九之类的。没有例子。我讨厌例子！

我想你大概还想要点真正实用的信息。这里还是老一套的三兄弟函数——它们都用来算平方根，只是接收的参数类型不同。说实话，相当直白。

如果 `x` 为负数，会发生定义域错误。

#### 返回值

返回（我知道这对你来说肯定是个大惊喜）`x` 的平方根：$\sqrt{x}$。

#### 示例

```c
// sqrt() 的使用示例

float something = 10;

double x1 = 8.2, y1 = -5.4;
double x2 = 3.8, y2 = 34.9;
double dx, dy;

printf("square root of 10 is %.2f\n", sqrtf(something));

dx = x2 - x1;
dy = y2 - y1;
printf("distance between points (x1, y1) and (x2, y2): %.2f\n",
    sqrt(dx*dx + dy*dy));
```

输出为：

```
square root of 10 is 3.16
distance between points (x1, y1) and (x2, y2): 40.54
```

#### 另见

`hypot()`, `pow()`

---

## `erf()`, `erff()`, `erfl()`

计算给定值的误差函数。

#### 概要

```c
#include <math.h>

double erfc(double x);
float erfcf(float x);
long double erfcl(long double x);
```

#### 说明

这组函数计算一个值的误差函数[^28]。

#### 返回值

返回 `x` 的误差函数值：

$$2 / \sqrt{\pi} integral_0^x e^(-t^2) \,d t$$

#### 示例

```c
for (float i = -2; i <= 2; i += 0.5)
    printf("% .1f: %f\n", i, erf(i));
```

输出：

```
-2.0: -0.995322
-1.5: -0.966105
-1.0: -0.842701
-0.5: -0.520500
 0.0: 0.000000
 0.5: 0.520500
 1.0: 0.842701
 1.5: 0.966105
 2.0: 0.995322
```

#### 另见

`erfc()`

---

## `erfc()`, `erfcf()`, `erfcl()`

计算一个值的互补误差函数。

#### 概要

```c
#include <math.h>

double erfc(double x);
float erfcf(float x);
long double erfcl(long double x);
```

#### 说明

这组函数计算一个值的互补误差函数[^29]。

这等价于：

```c
1 - erf(x)
```

如果 `x` 过大，可能会发生值域错误。

#### 返回值

返回 `1 - erf(x)`，即：

$$2 / \sqrt{\pi} integral_x^\infty e^(-t^2) \,d t$$

#### 示例

```c
for (float i = -2; i <= 2; i += 0.5)
    printf("% .1f: %f\n", i, erfc(i));
```

输出：

```
-2.0: 1.995322
-1.5: 1.966105
-1.0: 1.842701
-0.5: 1.520500
 0.0: 1.000000
 0.5: 0.479500
 1.0: 0.157299
 1.5: 0.033895
 2.0: 0.004678
```

#### 另见

`erf()`

---

## `lgamma()`, `lgammaf()`, `lgammal()`

计算 $|Gamma(x)|$ 的自然对数。

#### 概要

```c
#include <math.h>

double lgamma(double x);
float lgammaf(float x);
long double lgammal(long double x);
```

#### 说明

计算伽马函数[^30] $x$ 的绝对值的自然对数，即 $log_e |Gamma(x)|$。

如果 `x` 过大，可能会发生值域错误。

如果 `x` 为非正数，可能会发生极点错误。

#### 返回值

返回 $log_e |Gamma(x)|$。

#### 示例

```c
for (float i = 0.5; i <= 4; i += 0.5)
    printf("%.1f: %f\n", i, lgamma(i));
```

输出：

```
0.5: 0.572365
1.0: 0.000000
1.5: -0.120782
2.0: 0.000000
2.5: 0.284683
3.0: 0.693147
3.5: 1.200974
4.0: 1.791759
```

#### 另见

`tgamma()`

---

## `tgamma()`, `tgammaf()`, `tgammal()`

计算伽马函数 $Gamma(x)$。

#### 概要

```c
#include <math.h>

double tgamma(double x);
float tgammaf(float x);
long double tgammal(long double x);
```

#### 说明

计算 `x` 的伽马函数[^31]，$Gamma(x)$。

如果 `x` 为非正数，可能会发生定义域错误或极点错误。

如果 `x` 过大或过小，可能会发生值域错误。

#### 返回值

返回 `x` 的伽马函数值，$Gamma(x)$。

#### 示例

```c
for (float i = 0.5; i <= 4; i += 0.5)
    printf("%.1f: %f\n", i, tgamma(i));
```

输出：

```
0.5: 1.772454
1.0: 1.000000
1.5: 0.886227
2.0: 1.000000
2.5: 1.329340
3.0: 2.000000
3.5: 3.323351
4.0: 6.000000
```

#### 另见

`lgamma()`

---

## `ceil()`, `ceilf()`, `ceill()`

向上取整——返回不小于给定数值的下一个整数。

#### 概要

```c
#include <math.h>

double ceil(double x);
float ceilf(float x);
long double ceill(long double x);
```

#### 说明

返回 `x` 的上取整值（ceiling）：$ceil(x)$。

也就是不小于 `x` 的下一个整数。

当心这个小坑：它并不只是简单的“向上舍入”。好吧，对正数来说确实如此，但对负数来说，它实际上是在向零舍入。（因为上取整函数要找的是下一个更大的整数，而 $-4$ 比 $-5$ 大。）

#### 返回值

返回不小于 `x` 的下一个最大整数。

#### 示例

注意对于负数，它朝着零的方向取整，也就是朝着下一个更大的整数方向——就像正数也是朝着下一个更大的整数方向一样。

```c
printf("%f\n", ceil(4.0));   // 4.000000
printf("%f\n", ceil(4.1));   // 5.000000
printf("%f\n", ceil(-2.0));  // -2.000000
printf("%f\n", ceil(-2.1));  // -2.000000
printf("%f\n", ceil(-3.1));  // -3.000000
```

#### 另见

`floor()`, `round()`

---

## `floor()`, `floorf()`, `floorl()`

计算不大于给定值的最大整数。

#### 概要

```c
#include <math.h>

double floor(double x);
float floorf(float x);
long double floorl(long double x);
```

#### 说明

返回给定值的下取整值（floor）：$floor(x)$。它与 `ceil()` 相反。

也就是不大于 `x` 的最大整数。

对于正数，这就像是向下舍入：`4.5` 变成 `4.0`。

对于负数，这就像是向上舍入：`-3.6` 变成 `-4.0`。

无论哪种情况，得到的结果都是不大于给定数的最大整数。

#### 返回值

返回不大于 `x` 的最大整数：$floor(x)$。

#### 示例

注意与正数不同，负数实际上是向远离零的方向舍入的。

```c
printf("%f\n", floor(4.0));   // 4.000000
printf("%f\n", floor(4.1));   // 4.000000
printf("%f\n", floor(-2.0));  // -2.000000
printf("%f\n", floor(-2.1));  // -3.000000
printf("%f\n", floor(-3.1));  // -4.000000
```

#### 另见

`ceil()`, `round()`

---

## `nearbyint()`, `nearbyintf()`, `nearbyintl()`

按当前舍入方向对数值进行舍入。

#### 概要

```c
#include <math.h>

double nearbyint(double x);
float nearbyintf(float x);
long double nearbyintl(long double x);
```

#### 说明

该函数按当前舍入方向将 `x` 舍入到最接近的整数。

舍入方向可以通过 `<fenv.h>` 中的 `fesetround()` 进行设置。

`nearbyint()` 不会引发“不精确（inexact）”浮点异常。

#### 返回值

返回按当前舍入方向舍入后的 `x`。

#### 示例

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

int main(void)
{
    #pragma STDC FENV_ACCESS ON   // 如果支持的话

    fesetround(FE_TONEAREST);     // 向最接近值舍入

    printf("%f\n", nearbyint(3.14));   // 3.000000
    printf("%f\n", nearbyint(3.74));   // 4.000000

    fesetround(FE_TOWARDZERO);    // 向零舍入

    printf("%f\n", nearbyint(1.99));   // 1.000000
    printf("%f\n", nearbyint(-1.99));  // -1.000000
}
```

#### 另见

`rint()`, `lrint()`, `round()`, `fesetround()`, `fegetround()`

---

## `rint()`, `rintf()`, `rintl()`

按当前舍入方向对数值进行舍入。

#### 概要

```c
#include <math.h>

double rint(double x);
float rintf(float x);
long double rintl(long double x);
```

#### 说明

这组函数的工作方式和 `nearbyint()` 一模一样，唯一的区别是它可能会引发“不精确（inexact）”浮点异常。

#### 返回值

返回按当前舍入方向舍入后的 `x`。

#### 示例

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

int main(void)
{
    #pragma STDC FENV_ACCESS ON

    fesetround(FE_TONEAREST);

    printf("%f\n", rint(3.14));   // 3.000000
    printf("%f\n", rint(3.74));   // 4.000000

    fesetround(FE_TOWARDZERO);

    printf("%f\n", rint(1.99));   // 1.000000
    printf("%f\n", rint(-1.99));  // -1.000000
}
```

#### 另见

`nearbyint()`, `lrint()`, `round()`, `fesetround()`, `fegetround()`

---

## `lrint()`, `lrintf()`, `lrintl()`, `llrint()`, `llrintf()`, `llrintl()`

按当前舍入方向将 `x` 舍入并以整数形式返回。

#### 概要

```c
#include <math.h>

long int lrint(double x);
long int lrintf(float x);
long int lrintl(long double x);

long long int llrint(double x);
long long int llrintf(float x);
long long int llrintl(long double x);
```

#### 说明

按当前舍入方向对浮点数进行舍入，但这次返回的不是浮点数而是整数。你知道的，就是为了换换花样。

它们有两种变体：

- `lrint()`——返回 `long int`
- `llrint()`——返回 `long long int`

如果结果超出返回类型的表示范围，可能会发生定义域错误或值域错误。

#### 返回值

按当前舍入方向将 `x` 舍入后得到的整数值。

#### 示例

```c
#include <stdio.h>
#include <math.h>
#include <fenv.h>

int main(void)
{
    #pragma STDC FENV_ACCESS ON

    fesetround(FE_TONEAREST);

    printf("%ld\n", lrint(3.14));   // 3
    printf("%ld\n", lrint(3.74));   // 4

    fesetround(FE_TOWARDZERO);

    printf("%ld\n", lrint(1.99));   // 1
    printf("%ld\n", lrint(-1.99));  // -1
}
```

#### 另见

`nearbyint()`, `rint()`, `round()`, `fesetround()`, `fegetround()`

---

## `round()`, `roundf()`, `roundl()`

用最经典的老办法对数字进行四舍五入。

#### 概要

```c
#include <math.h>

double round(double x);
float roundf(float x);
long double roundl(long double x);
```

#### 说明

将数字舍入到最接近的整数值。

遇到正好一半（`.5`）的情况时，向远离零的方向舍入（即按绝对值“向上舍入”）。

当前舍入方向的那套绝地控心术对这个函数不管用。

#### 返回值

`x` 舍入后的值。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%f\n", round(3.14));   // 3.000000
    printf("%f\n", round(3.5));    // 4.000000

    printf("%f\n", round(-1.5));   // -2.000000
    printf("%f\n", round(-1.14));  // -1.000000
}
```

#### 另见

`lround()`, `nearbyint()`, `rint()`, `lrint()`, `trunc()`

---

## `lround()`, `lroundf()`, `lroundl()`, `llround()`, `llroundf()`, `llroundl()`

用最经典的老办法对数字进行四舍五入，并返回整数。

#### 概要

```c
#include <math.h>

long int lround(double x);
long int lroundf(float x);
long int lroundl(long double x);

long long int llround(double x);
long long int llroundf(float x);
long long int llroundl(long double x);
```

#### 说明

这组函数和 `round()` 完全一样，只不过返回的是整数。

恰好在中间的值会向远离零的方向舍入，例如 $1.5$ 舍入为 $2$，$-1.5$ 舍入为 $-2$。

这些函数按返回类型分组：

- `lround()`——返回 `long int`
- `llround()`——返回 `long long int`

如果舍入后的值无法存入返回类型中，可能会发生定义域错误或值域错误。

#### 返回值

以整数形式返回 `x` 舍入后的值。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%ld\n", lround(3.14));   // 3
    printf("%ld\n", lround(3.5));    // 4

    printf("%ld\n", lround(-1.5));   // -2
    printf("%ld\n", lround(-1.14));  // -1
}
```

#### 另见

`round()`, `nearbyint()`, `rint()`, `lrint()`, `trunc()`

---

## `trunc()`, `truncf()`, `truncl()`

截断浮点数的小数部分。

#### 概要

```c
#include <math.h>

double trunc(double x);
float truncf(float x);
long double truncl(long double x);
```

#### 说明

这组函数直接砍掉浮点数的小数部分。搞定。

换句话说，它们总是向零舍入。

#### 返回值

返回截断后的浮点数。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%f\n", trunc(3.14));   // 3.000000
    printf("%f\n", trunc(3.8));    // 3.000000

    printf("%f\n", trunc(-1.5));   // -1.000000
    printf("%f\n", trunc(-1.14));  // -1.000000
}
```

#### 另见

`round()`, `lround()`, `nearbyint()`, `rint()`, `lrint()`

---

## `fmod()`, `fmodf()`, `fmodl()`

计算浮点余数。

#### 概要

```c
#include <math.h>

double fmod(double x, double y);
float fmodf(float x, float y);
long double fmodl(long double x, long double y);
```

#### 说明

返回 $x/y$ 的余数。结果的符号与 `x` 相同。

在底层，它执行的计算是：

```c
x - trunc(x / y) * y
```

不过直接把它当成余数来理解可能更轻松。

#### 返回值

返回 $x/y$ 的余数，且符号与 `x` 相同。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%f\n", fmod(-9.2, 5.1));  // -4.100000
    printf("%f\n", fmod(9.2, 5.1));   // 4.100000
}
```

#### 另见

`remainder()`

---

## `remainder()`, `remainderf()`, `remainderl()`

按 IEC 60559 风格计算余数。

#### 概要

```c
#include <math.h>

double remainder(double x, double y);
float remainderf(float x, float y);
long double remainderl(long double x, long double y);
```

#### 说明

这个函数和 `fmod()` 很相似，但并不完全相同。如果你希望余数像里程表那样循环回绕，那么 `fmod()` 大概才是你想要的。

C 标准引用了 IEC 60559 对其工作原理的定义：

> 当 $y \ne  0$ 时，无论当前舍入模式如何，余数 $r = x \text{REM} y$ 由数学关系式 $r = x - n y$ 定义，其中 $n$ 是最接近 $x/y$ 精确值的整数；每当 $|n - x/y| = 1/2$ 时，取 $n$ 为偶数。若 $r = 0$，其符号应与 $x$ 相同。

希望这能帮你把事情彻底搞明白！

好吧，可能并没有。简单来说，要点如下：

你知道用 `fmod()` 对某个数（比如 `2.0`）取模时，得到的结果落在 `0.0` 到 `2.0` 之间吧？而且如果你不断增大被取模的数，你会看到结果一路爬升到 `2.0`，然后像汽车里程表一样回绕到 `0.0`。

`remainder()` 的工作方式也差不多，只不过当 `y` 为 `2.0` 时，它的回绕范围是从 `-1.0` 到 `1.0`，而不是从 `0.0` 到 `2.0`。

换句话说，这个函数的值域是从 `-y/2` 到 `y/2`。与值域为 `0.0` 到 `y` 的 `fmod()` 相比，`remainder()` 的输出只是整体向下平移了半个 `y`。

此外，零对任何数求余都是 `0`。

但如果 `y` 为零，该函数可能会返回零，或者发生定义域错误。

#### 返回值

`x` 对 `y` 求余的 IEC 60559 结果。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%f\n", remainder(3.7, 4));  // -0.300000
    printf("%f\n", remainder(4.3, 4));  // 0.300000
}
```

#### 另见

`fmod()`, `remquo()`

---

## `remquo()`, `remquof()`, `remquol()`

计算余数以及（部分）商。

#### 概要

```c
#include <math.h>

double remquo(double x, double y, int *quo);
float remquof(float x, float y, int *quo);
long double remquol(long double x, long double y, int *quo);
```

#### 说明

这是个挺古怪的小家伙。

首先，它的返回值是余数，和 `remainder()` 函数完全一样，所以可以先去看看那个条目。

而商则通过 `quo` 指针带回来。

或者说至少带回一部分。你至少能拿到商的 3 个比特位。

可这是为什么呢？

原因有两点。

一是某些非常大的浮点数相除得到的商，很容易就庞大到连 `long long unsigned int` 都装不下。所以本来就很可能需要砍掉一部分。

但只给 3 位？这能有什么用？那才只能表示 0 到 7 啊！

C99 Rationale（标准设计说明）文档里是这么说的：

> `remquo` 函数旨在用于实现能够利用商的少数低位比特的参数归约（argument reduction）。注意 `x` 相对于 `y` 的量级可能非常大，以至于精确表示整个商并不现实。

所以……实现参数归约……利用几个低位比特……好——吧。

CPPReference 对此有如下解释[^32]，说得太精彩了，我直接整段照搬：

> 当实现周期可以精确表示为浮点值的周期函数时，这个函数非常有用：在为非常大的 `x` 计算 $sin(\pi x)$ 时，直接调用 `sin` 可能会产生很大的误差；但如果先用 `remquo` 对函数参数进行归约，商的低位比特就可以用来确定结果在周期内的符号和八分圆（octant），而余数则可以用来高精度地计算函数值。

这下清楚了。如果你还有其他用得上它的场景……恭喜你！`:)`

#### 返回值

返回值与 `remainder` 相同：`x` 对 `y` 求余的 IEC 60559 结果。

此外，商的至少最低 3 位会以与 `x/y` 相同的符号存入 `quo` 中。

#### 示例

CPPReference[^33] 上有一个很棒的 `cos()` 示例，展示了一个真正的使用场景。

不过我就不直接“偷”过来了，这里只贴一个简单的例子，你可以去他们的网站看真正的实战代码。

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    int quo;
    double rem;

    rem = remquo(12.75, 2.25, &quo);

    printf("%d remainder %f\n", quo, rem);  // 6 remainder -0.750000
}
```

#### 另见

`remainder()`, `imaxdiv()`

---

## `copysign()`, `copysignf()`, `copysignl()`

将一个值的符号复制到另一个值上。

#### 概要

```c
#include <math.h>

double copysign(double x, double y);
float copysignf(float x, float y);
long double copysignl(long double x, long double y);
```

#### 说明

这组函数返回一个数值，其绝对值大小来自 `x`，而符号来自 `y`。你可以用它们把一个数的符号强制变成另一个数的符号。

当然，`x` 和 `y` 本身都不会被修改。结果保存在返回值中。

#### 返回值

返回一个具有 `x` 的大小和 `y` 的符号的值。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    double x = 34.9;
    double y = -999.9;
    double z = 123.4;

    printf("%f\n", copysign(x, y));  // -34.900000
    printf("%f\n", copysign(x, z));  // 34.900000
}
```

#### 另见

`signbit()`

---

## `nan()`, `nanf()`, `nanl()`

返回 `NAN`。

#### 概要

```c
#include <math.h>

double nan(const char *tagp);
float nanf(const char *tagp);
long double nanl(const char *tagp);
```

#### 说明

这组函数返回一个静默 NaN（quiet NaN）[^34]。它的生成方式等价于以 `"NAN"`（或其变体）为参数调用 `strtod()`。

`tagp` 指向一个字符串，其内容可以有多种情况，包括空字符串。字符串的内容决定了具体实现可能返回哪种 NaN 变体。

哪种版本的 NaN？你以前甚至想过，针对一个“根本不是数”的东西，居然还能钻研到这么细的牛角尖里吗？

情况 1：传入空字符串，此时以下两者等价：

```c
nan("");
strtod("NAN()", NULL);
```

情况 2：字符串仅包含数字 `0-9`、小写字母 `a-z`、大写字母 `A-Z` 和/或下划线：

```c
nan("goats");
strtod("NAN(goats)", NULL);
```

情况 3：字符串包含其他任何字符，此时该内容会被忽略：

```c
nan("!");
strtod("NAN", NULL);
```

至于 `strtod()` 对括号里的那些值会怎么处理，请参阅 `strtod()` 参考页。剧透一下：这是由具体实现定义的（implementation-defined）。

#### 返回值

返回请求的静默 NaN；如果你的系统不支持此类值，则返回 `0`。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%f\n", nan(""));       // nan
    printf("%f\n", nan("goats"));  // nan
    printf("%f\n", nan("!"));      // nan
}
```

#### 另见

`strtod()`

---

## `nextafter()`, `nextafterf()`, `nextafterl()`

获取下一个（或上一个）可表示的浮点值。

#### 概要

```c
#include <math.h>

double nextafter(double x, double y);
float nextafterf(float x, float y);
long double nextafterl(long double x, long double y);
```

#### 说明

你可能已经知道，浮点数并不能表示所有可能的实数。它是有精度限制的。

正因为如此，在任意一个浮点数之后或之前，都存在一个“下一个”和“上一个”可表示的数。

这组函数就返回这个下一个（或上一个）可表示的数。也就是说，在给定数值和返回的下一个数值之间，不存在任何其他可表示的浮点数。

它的判定方式是从 `x` 出发朝 `y` 的方向前进，回答的问题是：“从 `x` 朝 `y` 的方向走，下一个可表示的数是什么？”

#### 返回值

返回从 `x` 朝 `y` 方向的下一个可表示的浮点值。

如果 `x` 等于 `y`，则返回 `y`。嗯，我想那也就等于返回了 `x`。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%.*f\n", DBL_DECIMAL_DIG, nextafter(0.5, 1.0));
    printf("%.*f\n", DBL_DECIMAL_DIG, nextafter(0.349, 0.0));
}
```

在我的系统上的输出：

```
0.50000000000000011
0.34899999999999992
```

#### 另见

`nexttoward()`

---

## `nexttoward()`, `nexttowardf()`, `nexttowardl()`

获取下一个（或上一个）可表示的浮点值。

#### 概要

```c
#include <math.h>

double nexttoward(double x, long double y);
float nexttowardf(float x, long double y);
long double nexttowardl(long double x, long double y);
```

#### 说明

这组函数与 `nextafter()` 相同，唯一区别是第二个参数始终是 `long double` 类型。

#### 返回值

返回值与 `nextafter()` 相同，只是当 `x` 等于 `y` 时，返回强制转换为该函数返回类型的 `y`。

#### 示例

```c
#include <stdio.h>
#include <float.h>
#include <math.h>

int main(void)
{
    printf("%.*f\n", DBL_DECIMAL_DIG, nexttoward(0.5, 1.0));
    printf("%.*f\n", DBL_DECIMAL_DIG, nexttoward(0.349, 0.0));
}
```

在我的系统上的输出：

```
0.50000000000000011
0.34899999999999992
```

#### 另见

`nextafter()`

---

## `fdim()`, `fdimf()`, `fdiml()`

返回两个数的正差值，下限截断为 0。

#### 概要

```c
#include <math.h>

double fdim(double x, double y);
float fdimf(float x, float y);
long double fdiml(long double x, long double y);
```

#### 说明

`x` 和 `y` 的正差值就是它们的差……只不过如果这个差小于 `0`，就会被截断钳制为 `0`。

这组函数可能会引发值域错误。

#### 返回值

如果 `x - y` 的差大于 `0`，则返回该差值；否则返回 `0`。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%f\n", fdim(10.0, 3.0));  // 7.000000
    printf("%f\n", fdim(3.0, 10.0));  // 0.000000，被钳制为 0
}
```

---

## `fmax()`, `fmaxf()`, `fmaxl()`, `fmin()`, `fminf()`, `fminl()`

返回两个数中的较大值或较小值。

#### 概要

```c
#include <math.h>

double fmax(double x, double y);
float fmaxf(float x, float y);
long double fmaxl(long double x, long double y);

double fmin(double x, double y);
float fminf(float x, float y);
long double fminl(long double x, long double y);
```

#### 说明

直截了当地说，这组函数返回给定两个数中的最小值或最大值。

如果其中一个数是 NaN，函数会返回那个非 NaN 的数。如果两个参数都是 NaN，函数则返回 NaN。

#### 返回值

返回最小值或最大值，并按上述规则处理 NaN。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%f\n", fmin(10.0, 3.0));  // 3.000000
    printf("%f\n", fmax(3.0, 10.0));  // 10.000000
}
```

---

## `fma()`, `fmaf()`, `fmal()`

浮点（又称“快速”）乘加运算。

#### 概要

```c
#include <math.h>

double fma(double x, double y, double z);
float fmaf(float x, float y, float z);
long double fmal(long double x, long double y, long double z);
```

#### 说明

它执行 $(x \times y) + z$ 运算，但方式非常巧妙：它就像拥有无限精度一样完成整个计算，然后才根据当前舍入模式将最终结果舍入到目标数据类型。

相比之下，如果你自己动手算，运算过程中的每一步都可能发生舍入。

此外，某些架构的 CPU 直接提供了专门执行这种计算的指令，因此可以算得飞快。（如果硬件不支持，就会慢得多。）

你可以通过检查宏 `FP_FAST_FMA` 是否被设为 `1`，来判断你的 CPU 是否支持快速版本。（`fma()` 的 `float` 和 `long double` 变体可以分别通过 `FP_FAST_FMAF` 和 `FP_FAST_FMAL` 来检测。）

这组函数可能会引发值域错误。

#### 返回值

返回 `(x * y) + z`。

#### 示例

```c
printf("%f\n", fma(1.0, 2.0, 3.0));  // 5.000000
```

---

## `isgreater()`, `isgreaterequal()`, `isless()`, `islessequal()`

浮点数比较宏。

#### 概要

```c
#include <math.h>

int isgreater(any_floating_type x, any_floating_type y);
int isgreaterequal(any_floating_type x, any_floating_type y);
int isless(any_floating_type x, any_floating_type y);
int islessequal(any_floating_type x, any_floating_type y);
```

#### 说明

这组宏用于比较浮点数。正因为它们是宏，我们可以传入任意浮点类型。

你可能会想，用普通的比较运算符不就已经能做到吗——你说得没错！

不过有一个例外：如果一个或多个操作数是 NaN，普通比较运算符会引发“无效（invalid）”浮点异常，而这组宏不会。

注意，你只能向这些宏传入浮点类型。传入整数或其他任何类型都属于未定义行为。

#### 返回值

`isgreater()` 返回 `x > y` 的结果。

`isgreaterequal()` 返回 `x >= y` 的结果。

`isless()` 返回 `x < y` 的结果。

`islessequal()` 返回 `x <= y` 的结果。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%d\n", isgreater(10.0, 3.0));       // 1
    printf("%d\n", isgreaterequal(10.0, 10.0)); // 1
    printf("%d\n", isless(10.0, 3.0));          // 0
    printf("%d\n", islessequal(10.0, 3.0));     // 0
}
```

#### 另见

`islessgreater()`, `isunordered()`

---

## `islessgreater()`

测试一个浮点数是否小于或大于另一个浮点数。

#### 概要

```c
#include <math.h>

int islessgreater(any_floating_type x, any_floating_type y);
```

#### 说明

这个宏和 `isgreater()` 那一伙人差不多，只是如果把它也塞进上面那一节，小节标题就太长了。所以它独自占了一席之地。

如果 $x < y$ 或 $x > y$，则返回真。

尽管它是一个宏，但我们可以放心：`x` 和 `y` 都只会被求值一次。

而且就算 `x` 或 `y` 是 NaN，它也不会像普通比较运算符那样抛出“无效（invalid）”异常。

如果传入非浮点类型，其行为是未定义的。

#### 返回值

返回 `(x < y) || (x > y)`。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%d\n", islessgreater(10.0, 3.0));   // 1
    printf("%d\n", islessgreater(10.0, 30.0));  // 1
    printf("%d\n", islessgreater(10.0, 10.0));  // 0
}
```

#### 另见

`isgreater()`, `isgreaterequal()`, `isless()`, `islessequal()`, `isunordered()`

---

## `isunordered()`

若任一浮点参数为 NaN，则该宏返回真。

#### 概要

```c
#include <math.h>

int isunordered(any_floating_type x, any_floating_type y);
```

#### 说明

C 标准中写道：

> `isunordered` 宏用于判断其参数是否无序（unordered）。

看吧？早跟你说过 C 语言很简单！

标准里也进一步解释了：只要参数中有一个或两个都是 NaN，它们就是无序的。

#### 返回值

如果一个或两个参数为 NaN，则该宏返回真。

#### 示例

```c
#include <stdio.h>
#include <math.h>

int main(void)
{
    printf("%d\n", isunordered(1.0, 2.0));         // 0
    printf("%d\n", isunordered(1.0, sqrt(-1)));    // 1
    printf("%d\n", isunordered(NAN, 30.0));        // 1
    printf("%d\n", isunordered(NAN, NAN));         // 1
}
```

#### 另见

`isgreater()`, `isgreaterequal()`, `isless()`, `islessequal()`, `islessgreater()`

# `<setjmp.h>` 非局部跳转

这些函数可以让你把调用栈“倒带”回之前的某个位置，不过坑可不少。它们平时很少用到。

| 函数 | 说明 |
| --- | --- |
| `longjmp()` | 返回到先前放置的书签处 |
| `setjmp()` | 在当前位置放置书签以便稍后返回 |

此外还提供了一个全新的不透明类型 `jmp_buf`，用来保存施展这个“魔术”所需的全部信息。

如果你希望在调用 `longjmp()` 之后，自动局部变量的值仍然保持正确，就需要在调用 `setjmp()` 的地方将它们声明为 `volatile`。

## `setjmp()`

*保存当前位置以便稍后返回*

#### 概要

```c
#include <setjmp.h>

int setjmp(jmp_buf env);
```

#### 说明

这就是你用来保存当前位置的函数，方便之后用 `longjmp()` 跳回来。你可以把它想象成预先设好一个传送目的地，留待日后使用。

简单来说，调用它时传给它一个 `env`，它会把日后返回这里所需的全部信息都填进去。等你后面想瞬间传送回来时，再把这个 `env` 传给 `longjmp()` 就行了。

真正奇妙的地方在于，这个函数可以通过两种不同的方式返回：

1. 在你首次调用它来设置跳转目的地时，它会返回 `0`。
1. 当你因为调用 `longjmp()` 而真正“传送”回这里时，它会返回一个非零值。

你可以通过检查它的返回值，来判断当前属于哪一种情况。

你只能在以下少数几种受限的场景中调用 `setjmp()`：

1. 作为一条独立的表达式语句：

```c
setjmp(env);
```

如果你真的想这么干的话，也可以把它强制转换为 `(void)`。

1. 作为 `if` 或 `switch` 语句中完整的控制表达式：

```c
if (setjmp(env)) { ... }

switch (setjmp(env)) { ... }
```

但下面这种写法不行，因为它在这里并不是完整的控制表达式：

```c
if (x == 2 && setjmp()) { ... }  // 未定义行为
```

1. 与上面的第 2 条相同，只不过额外与一个整型常量进行比较：

```c
if (setjmp(env) == 0) { ... }

if (setjmp(env) > 2) { ... }
```

1. 作为逻辑非运算符（`!`）的操作数：

```c
if (!setjmp(env)) { ... }
```

除此之外的任何用法都是——你猜对了——未定义行为！

`setjmp()` 既可能是宏，也可能是函数，但无论哪种情况，你都按同样的方式使用它即可。

#### 返回值

这个函数的返回值很有意思，它有两种可能：

如果这次是用来设置跳转点的直接调用，则 `setjmp()` 返回 `0`。

如果是因为调用了 `longjmp()` 而回到这里，则返回非零值（具体来说，就是传入 `longjmp()` 函数的那个值）。

#### 示例

下面这个程序先调用 `setjmp()` 做好设置（此时返回 `0`），接着向下嵌套调用几层函数，最后通过 `longjmp()` 直接“短路”正常的返回路径，跳回之前调用 `setjmp()` 的位置。这一次它传入了值 `3490`，于是 `setjmp()` 就会返回这个值。

```c
#include <stdio.h>
#include <setjmp.h>

jmp_buf env;

void depth2(void)
{
    printf("Entering depth 2\n");
    longjmp(env, 3490);  // 跳回 setjmp()！！
    printf("Leaving depth 2\n");  // 这行不会执行
}

void depth1(void)
{
    printf("Entering depth 1\n");
    depth2();
    printf("Leaving depth 1\n");  // 这行不会执行
}

int main(void)
{
    switch (setjmp(env)) {
        case 0:
            printf("Calling into functions, setjmp() returned 0\n");
            depth1();
            printf("Returned from functions\n");  // 这行不会执行
            break;

        case 3490:
            printf("Bailed back to main, setjmp() returned 3490\n");
            break;
    }
}
```

运行后输出如下：

```text
Calling into functions, setjmp() returned 0
Entering depth 1
Entering depth 2
Bailed back to main, setjmp() returned 3490
```

注意，`case 0` 里的第二个 `printf()` 并没有运行，它被 `longjmp()` 直接跳过去了！

#### 另见

`longjmp()`

---

## `longjmp()`

*返回到先前的 `setjmp()` 位置*

#### 概要

```c
#include <setjmp.h>

_Noreturn void longjmp(jmp_buf env, int val);
```

#### 说明

这个函数会返回到调用历史中先前某次 `setjmp()` 的调用点，并且让 `setjmp()` 返回你传给 `longjmp()` 的 `val`。

传给 `longjmp()` 的 `env`，应当与先前传给 `setjmp()` 的是同一个。

这么做潜藏着一大堆隐患，所以你一定要格外小心，切忌做出以下任何操作，以免触发未定义行为：

1. 如果对应的 `setjmp()` 是在另一个线程中调用的，不要调用 `longjmp()`。
1. 如果你压根没有先调用 `setjmp()`，不要调用 `longjmp()`。
1. 如果当初调用 `setjmp()` 的那个函数已经执行结束了，不要调用 `longjmp()`。
1. 如果调用 `setjmp()` 时作用域内存在变长数组（VLA），且该作用域已经结束，不要调用 `longjmp()`。
1. 如果在 `setjmp()` 和 `longjmp()` 之间的任何活动作用域中存在变长数组（VLA），不要调用 `longjmp()`。这里有一条很实用的经验法则：千万别把 VLA 和 `longjmp()` 混在一起用。

虽然 `longjmp()` 会尽量把机器状态恢复到调用 `setjmp()` 时的样子（包括局部变量），但下面这些东西并不会随之“起死回生”：

- 可能已经被修改过的非 `volatile` 局部变量
- 浮点状态标志
- 已打开的文件
- 抽象机的其他任何组件

#### 返回值

这个函数同样很奇特——它是 C 语言里极少数永远不会返回的函数之一！

#### 示例

下面这个程序先调用 `setjmp()` 做好设置（此时返回 `0`），接着向下嵌套调用几层函数，最后通过 `longjmp()` 直接“短路”正常的返回路径，跳回之前调用 `setjmp()` 的位置。这一次它传入了值 `3490`，于是 `setjmp()` 就会返回这个值。

```c
#include <stdio.h>
#include <setjmp.h>

jmp_buf env;

void depth2(void)
{
    printf("Entering depth 2\n");
    longjmp(env, 3490);  // 跳回 setjmp()！！
    printf("Leaving depth 2\n");  // 这行不会执行
}

void depth1(void)
{
    printf("Entering depth 1\n");
    depth2();
    printf("Leaving depth 1\n");  // 这行不会执行
}

int main(void)
{
    switch (setjmp(env)) {
        case 0:
            printf("Calling into functions, setjmp() returned 0\n");
            depth1();
            printf("Returned from functions\n");  // 这行不会执行
            break;

        case 3490:
            printf("Bailed back to main, setjmp() returned 3490\n");
            break;
    }
}
```

运行后输出如下：

```text
Calling into functions, setjmp() returned 0
Entering depth 1
Entering depth 2
Bailed back to main, setjmp() returned 3490
```

注意，`case 0` 里的第二个 `printf()` 并没有运行，它被 `longjmp()` 直接跳过去了！

#### 另见

`setjmp()`

# `<signal.h>` 信号处理

| 函数 | 说明 |
| --- | --- |
| `signal()` | 为指定信号设置信号处理函数 |
| `raise()` | 触发一个信号 |

以一种“勉强算可移植”的方式来处理信号！

触发信号的原因多种多样，比如按下 `CTRL-C`、外部程序发来终止请求、内存访问违例等等。

你的操作系统很可能还额外定义了一大堆其他信号。

正如下文所示，这套机制的功能相当有限。如果你使用的是 Unix 系统，你的操作系统几乎肯定提供了比 C 标准库强大得多的信号处理能力。不妨了解一下 `sigaction`[^35]。

## `signal()`

*为指定信号设置信号处理函数*

#### 概要

```c
#include <signal.h>

void (*signal(int sig, void (*func)(int)))(int);
```

#### 说明

瞧瞧这个函数声明，够劲吧？

咱们先别管那串吓人的语法，聊聊这个函数到底是干嘛的。

当某个信号被触发时，总得发生点什么。这个函数让你决定信号到来时采取以下三种动作之一：

- 忽略该信号
- 执行默认操作
- 调用一个指定的函数

`signal()` 函数接收两个参数。第一个参数 `sig` 是要处理的信号名称。

| 信号 | 说明 |
| --- | --- |
| `SIGABRT` | 调用 `abort()` 时触发 |
| `SIGFPE` | 浮点算术异常 |
| `SIGILL` | CPU 试图执行非法指令 |
| `SIGINT` | 中断信号，例如按下 `CTRL-C` 时 |
| `SIGSEGV` | 段错误（Segmentation Violation）：试图访问受限内存 |
| `SIGTERM` | 终止请求[^36] |

所以调用 `signal()` 的第一步，就是告诉它你要处理哪个信号：

```c
signal(SIGINT, ...
```

那第二个参数 `func` 又是什么呢？

先剧透一下：它是一个函数指针，指向一个接收 `int` 参数并返回 `void` 的函数。我们可以用它在信号发生时调用任意自定义函数。

不过在那之前，先来看看最简单的两种用法：告诉系统忽略该信号，或者执行默认操作（如果你从未调用过 `signal()`，系统原本就会执行默认操作）。

你可以把 `func` 设为以下两个特殊值之一来实现：

| `func` | 说明 |
| --- | --- |
| `SIG_DFL` | 对该信号执行默认操作 |
| `SIG_IGN` | 忽略该信号 |

例如：

```c
signal(SIGTERM, SIG_DFL);  // 对 SIGTERM 执行默认操作
signal(SIGINT, SIG_IGN);   // 忽略 SIGINT
```

但如果你想让自己的处理函数干点别的，而不是执行默认操作或直接忽略呢？你可以把自己的函数传进去供系统调用。前面那个疯狂的函数签名，有一半就是在说明这件事：参数可以是一个指向“接收 `int` 参数、返回 `void` 的函数”的指针。

因此，如果你想调用自己的处理函数，可以像这样写代码：

```c
int handler(int sig)
{
    // 处理信号
}

int main(void)
{
    signal(SIGINT, handler);
```

那么在信号处理函数里，你能做些什么呢？其实做不了多少事。

如果信号是由 `abort()` 或 `raise()` 触发的，处理函数中就不能再调用 `raise()`。

如果信号不是由 `abort()` 或 `raise()` 触发的，那么在标准库函数中，你只被允许调用以下这些（不过标准并未禁止你调用其他非库函数）：

- `abort()`
- `_Exit()`
- `quick_exit()`
- `<stdatomic.h>` 中原子参数为无锁（lock-free）的函数
- `signal()`，且其第一个参数必须等于传入该处理函数的那个信号编号

此外，如果信号不是由 `abort()` 或 `raise()` 触发的，处理函数不能访问任何具有静态存储期或线程存储期的对象，除非该对象是无锁的。

有一个例外：你可以给类型为 `volatile sig_atomic_t` 的变量赋值。至于能不能读取这种类型的变量，C 标准的说法比较含糊。我觉得读取它大概率是安全的，但只要你在处理函数里既读又写这个变量，就敞开了竞态条件的大门。最稳妥的做法，还是只用它当一个标志位来记录“信号已经发生了”，剩下的交给外面的主程序去处理。

具体行为取决于实现，但信号处理函数在被调用前的那一刻，可能会被重置回 `SIG_DFL`。

在多线程程序中调用 `signal()` 属于未定义行为。

从 `SIGFPE`、`SIGILL`、`SIGSEGV` 或任何由实现定义的信号处理函数中返回，同样属于未定义行为。你必须退出程序。

当程序正处于信号处理函数内部时，具体实现可能会、也可能不会阻止其他信号的发生。

#### 返回值

成功时，`signal()` 返回一个函数指针，指向先前通过 `signal()` 为该信号编号设置的信号处理函数。如果你之前还没设置过，则返回 `SIG_DFL`。

失败时，返回 `SIG_ERR`，并将 `errno` 设为一个正值。

#### 示例

下面这个程序会忽略 `SIGINT` 信号。通常你按下 `CTRL-C` 就会触发这个信号。

```c
#include <stdio.h>
#include <signal.h>

int main(void)
{
    signal(SIGINT, SIG_IGN);

    printf("You can't hit CTRL-C to exit this program. Try it!\n\n");
    printf("Press return to exit, instead.");
    fflush(stdout);
    getchar();
}
```

输出：

```text
You can't hit CTRL-C to exit this program. Try it!

Press return to exit, instead.^C^C^C^C^C^C^C^C^C^C^C
```

下面这个程序先设置信号处理函数，然后主动触发信号，信号处理函数随之响应。

```c
#include <stdio.h>
#include <signal.h>

void handler(int sig)
{
    // 如果这个处理函数不是由 raise() 触发的（例如你按下了 CTRL-C），
    // 在这里调用 printf() 将导致未定义行为。

    printf("Got signal %d!\n", sig);

    // 通常会重新设置处理函数，以防某些实现在信号发生时
    // 把它重置回了 SIG_DFL。

    signal(sig, handler);
}

int main(void)
{
    signal(SIGINT, handler);

    raise(SIGINT);
    raise(SIGINT);
    raise(SIGINT);
}
```

输出：

```text
Got signal 2!
Got signal 2!
Got signal 2!
```

这个示例捕获 `SIGINT`，并将一个标志位设为 `1`，随后主循环检测到该标志位并退出程序。

```c
#include <stdio.h>
#include <signal.h>

volatile sig_atomic_t x;

void handler(int sig)
{
    x = 1;
}

int main(void)
{
    signal(SIGINT, handler);

    printf("Hit CTRL-C to exit\n");
    while (x != 1);
}
```

#### 另见

`raise()`、`abort()`

---

## `raise()`

*触发一个信号*

#### 概要

```c
#include <signal.h>

int raise(int sig);
```

#### 说明

触发信号 `sig` 对应的信号处理函数。如果该信号的处理方式为 `SIG_DFL` 或 `SIG_IGN`，则会执行默认操作或什么也不做。

`raise()` 会在信号处理函数执行完毕后才返回。

有意思的是，如果你是用 `raise()` 触发的信号，那么在信号处理函数内部调用标准库函数并不会引起未定义行为。不过，我实在想不出这个特性在实际中能有多大用处。

#### 返回值

成功时返回 `0`，否则返回非零值。

#### 示例

下面这个程序先设置信号处理函数，然后主动触发信号，信号处理函数随之响应。

```c
#include <stdio.h>
#include <signal.h>

void handler(int sig)
{
    // 如果这个处理函数不是由 raise() 触发的（例如你按下了 CTRL-C），
    // 在这里调用 printf() 将导致未定义行为。

    printf("Got signal %d!\n", sig);

    // 通常会重新设置处理函数，以防某些实现在信号发生时
    // 把它重置回了 SIG_DFL。

    signal(sig, handler);
}

int main(void)
{
    signal(SIGINT, handler);

    raise(SIGINT);
    raise(SIGINT);
    raise(SIGINT);
}
```

输出：

```text
Got signal 2!
Got signal 2!
Got signal 2!
```

#### 另见

`signal()`

# `<stdalign.h>` 对齐相关宏

如果你正在编写非常底层的代码——比如一个直接和操作系统打交道的内存分配器——那你可能会用到这个头文件。不过，大多数 C 开发者整个职业生涯都用不上它。

对齐[^37]关心的就是对象可以存放在哪些倍数的内存地址上。这个对象能随便放在任意地址吗？还是说它的起始地址必须能被 2 整除？或者被 8 整除？又或者被 16 整除？

| 名称 | 说明 |
| --- | --- |
| `alignas()` | 指定对齐方式，展开为 `_Alignas` |
| `alignof()` | 获取对齐要求，展开为 `_Alignof` |

此外还定义了另外两个宏，它们的值均为 `1`：

```c
__alignas_is_defined
__alignof_is_defined
```

简短提示：大于 `max_align_t` 对齐要求的对齐方式称为**过度对齐**（overalignment），其行为由实现定义。

## `alignas()` `_Alignas()`

*强制变量采用特定对齐方式*

#### 概要

```c
#include <stdalign.h>

alignas(type-name)
alignas(constant-expression)

_Alignas(type-name)
_Alignas(constant-expression)
```

#### 说明

使用这个对齐说明符可以强制指定某个变量的对齐方式。例如，我们可以把 `c` 声明为 `char`，但让它像 `int` 一样对齐：

```c
char alignas(int) c;
```

你也可以在括号里放一个整型常量表达式。编译器很可能会对允许的数值施加限制，较小的 2 的幂（1、2、4、8 和 16）通常都是稳妥的选择。

```c
char alignas(8) c;  // 按 8 字节边界对齐
```

为了方便起见，如果你想要默认对齐方式（就像完全没写 `alignas()` 一样），也可以指定 `0`：

```c
char alignas(0) c;  // 使用该类型的默认对齐方式
```

#### 示例

```c
#include <stdalign.h>
#include <stdio.h>   // 用于 printf()
#include <stddef.h>  // 用于 max_align_t

int main(void)
{
    int i, j;
    char alignas(max_align_t) a, b;
    char alignas(int) c, d;
    char e, f;

    printf("i: %p\n", (void *)&i);
    printf("j: %p\n\n", (void *)&j);
    printf("a: %p\n", (void *)&a);
    printf("b: %p\n\n", (void *)&b);
    printf("c: %p\n", (void *)&c);
    printf("d: %p\n\n", (void *)&d);
    printf("e: %p\n", (void *)&e);
    printf("f: %p\n", (void *)&f);
}
```

在我的系统上输出如下。注意每对变量地址之间的差值：

- `i` 和 `j` 都是 `int`，按 4 字节边界对齐。
- `a` 和 `b` 被强制对齐到 `max_align_t` 类型的边界，在我的系统上是每 16 字节一次。
- `c` 和 `d` 被强制采用与 `int` 相同的对齐方式，即 4 字节，和 `i`、`j` 一样。
- `e` 和 `f` 没有指定对齐方式，因此它们按自身的默认对齐方式（1 字节）存储。

```text
i: 0x7ffee7dfb4cc <-- difference of 4 bytes
j: 0x7ffee7dfb4c8

a: 0x7ffee7dfb4c0 <-- difference of 16 bytes
b: 0x7ffee7dfb4b0

c: 0x7ffee7dfb4ac <-- difference of 4 bytes
d: 0x7ffee7dfb4a8

e: 0x7ffee7dfb4a7 <-- difference of 1 byte
f: 0x7ffee7dfb4a6
```

#### 另见

`alignof`、`max_align_t`、`memalignment()`

---

## `alignof()` `_Alignof()`

*获取类型的对齐要求*

#### 概要

```c
#include <stdalign.h>

alignof(type-name)

_Alignof(type-name)
```

#### 说明

该运算符求值为一个 `size_t` 类型的值，给出指定类型在当前系统上的对齐要求。

#### 返回值

返回对齐值，也就是说，该类型对象的起始内存地址必须位于能被该数值整除的地址边界上。

#### 示例

打印多种不同类型的对齐要求。

```c
#include <stdalign.h>
#include <stdio.h>   // 用于 printf()
#include <stddef.h>  // 用于 max_align_t

struct t {
    int a;
    char b;
    float c;
};

int main(void)
{
    printf("char       : %zu\n", alignof(char));
    printf("short      : %zu\n", alignof(short));
    printf("int        : %zu\n", alignof(int));
    printf("long       : %zu\n", alignof(long));
    printf("long long  : %zu\n", alignof(long long));
    printf("double     : %zu\n", alignof(double));
    printf("long double: %zu\n", alignof(long double));
    printf("struct t   : %zu\n", alignof(struct t));
    printf("max_align_t: %zu\n", alignof(max_align_t));
}
```

在我的系统上输出如下：

```text
char       : 1
short      : 2
int        : 4
long       : 8
long long  : 8
double     : 8
long double: 16
struct t   : 16
max_align_t: 16
```

#### 另见

`alignas`、`max_align_t`、`memalignment()`

# `<stdarg.h>` 可变参数

| 宏 | 说明 |
| --- | --- |
| `va_arg()` | 获取下一个可变参数 |
| `va_copy()` | 复制一个 `va_list` 及其当前处理进度 |
| `va_end()` | 表示可变参数处理已完成 |
| `va_start()` | 初始化 `va_list` 以开始处理可变参数 |

这个头文件让你能够编写接收可变数量参数的函数。

除了上面这些宏之外，你还会得到一个新类型 `va_list`，用来帮助 C 语言跟踪当前处理可变参数的进度。这是一个不透明类型，你会把它传递给各个宏，从而取出一个个参数。

注意，每个可变参数函数都必须至少有一个非可变（固定）形参。你需要用它来配合 `va_start()` 启动参数处理流程。

## `va_arg()`

*获取下一个可变参数*

#### 概要

```c
#include <stdarg.h>

type va_arg(va_list ap, type);
```

#### 说明

如果你已经用 `va_start()` 初始化了一个可变参数列表，就把它和你想提取的参数类型一起传给这个宏，例如：

```c
int x = va_arg(args, int);
float y = va_arg(args, float);
```

#### 返回值

求值为下一个可变参数的值和类型。

#### 示例

下面这个演示程序可以将任意数量的整数相加。第一个参数表示要相加的整数个数，我们会利用它来确定需要调用多少次 `va_arg()`。

```c
#include <stdio.h>
#include <stdarg.h>

int add(int count, ...)
{
    int total = 0;
    va_list va;

    va_start(va, count);  // 从 "count" 之后的参数开始

    for (int i = 0; i < count; i++) {
        int n = va_arg(va, int);  // 获取下一个 int

        total += n;
    }

    va_end(va);  // 全部完成

    return total;
}

int main(void)
{
    printf("%d\n", add(4, 6, 2, -4, 17));  // 6 + 2 - 4 + 17 = 21
    printf("%d\n", add(2, 22, 44));        // 22 + 44 = 66
}
```

#### 另见

`va_start()`、`va_end()`

---

## `va_copy()`

*复制一个 `va_list` 及其当前处理进度*

#### 概要

```c
#include <stdarg.h>

void va_copy(va_list dest, va_list src);
```

#### 说明

这个宏最主要的用途，是在处理可变参数的中途保存当前状态，这样你就可以先往后扫描，然后再“倒带”回到这个存档点。

你传入一个源列表 `src`（`va_list`），它会将其复制到 `dest` 中。

如果你已经对某个 `dest` 调用过一次 `va_copy()`，那么在先对它调用 `va_end()` 之前，不能再次对同一个 `dest` 调用 `va_copy()`（或 `va_start()`）。

```c
va_copy(dest, src);
va_copy(dest, src2);  // 错误！

va_copy(dest, src);
va_start(dest, var);  // 错误！

va_copy(dest, src);
va_end(dest);
va_copy(dest, src2);  // 正确！

va_copy(dest, src);
va_end(dest);
va_start(dest, var);  // 正确！
```

#### 返回值

无返回值。

#### 示例

下面这个例子先把所有可变参数加在一起，然后再回头把前两个数之后的所有数字再加一遍。比如，如果参数是：

```text
10 20 30 40
```

我们先全部相加得到 `100`，然后再把从第三个数开始的所有数再加一遍，也就是加上 `30+40`，总计 `170`。

为了做到这一点，我们用 `va_copy` 在处理可变参数的中途保存当前位置，之后再用它重新处理后面的参数。

（嗯，我知道完全可以用数学办法直接算出来，根本不用这么折腾着“倒带”，但我绞尽脑汁也想不出更好的例子啦！）

```c
#include <stdio.h>
#include <stdarg.h>

// 先把所有数字加在一起，然后再把第二个数之后的
// 所有数字再加一遍。
int contrived_adder(int count, ...)
{
    if (count < 3) return 0;  // 好吧，我偷懒了，被你抓包了。

    int total = 0;

    va_list args, mid_args;

    va_start(args, count);

    for (int i = 0; i < count; i++) {

        // 如果到了第二个数之后（索引为 2），就把当前位置保存到
        // mid_args 中：

        if (i == 2)
            va_copy(mid_args, args);

        total += va_arg(args, int);
    }

    va_end(args);  // 这个用完了

    // 现在从 mid_args 开始，把后面的数再全部加上：
    for (int i = 0; i < count - 2; i++)
        total += va_arg(mid_args, int);

    va_end(mid_args);  // 这个也用完了

    return total;
}

int main(void)
{
    // 10+20+30 + 30 == 90
    printf("%d\n", contrived_adder(3, 10, 20, 30));

    // 10+20+30+40+50 + 30+40+50 == 270
    printf("%d\n", contrived_adder(5, 10, 20, 30, 40, 50));
}
```

#### 另见

`va_start()`、`va_arg()`、`va_end()`

---

## `va_end()`

*表示可变参数处理已完成*

#### 概要

```c
#include <stdarg.h>

void va_end(va_list ap);
```

#### 说明

每当你用 `va_start()` 或 `va_copy()` 初始化了一个新的 `va_list` 之后，在它离开作用域之前，都必须对它调用 `va_end()`。

另外，如果你打算对一个已经初始化过的变量再次调用 `va_start()` 或 `va_copy()`，也必须先调用 `va_end()`。

想要避免未定义行为，就得守这些规矩。

你就把它当成收尾清理工作好了：既然调用了 `va_start()`，用完之后就调用 `va_end()`。

#### 返回值

无返回值。

#### 示例

下面这个演示程序可以将任意数量的整数相加。第一个参数表示要相加的整数个数，我们会利用它来确定需要调用多少次 `va_arg()`。

```c
#include <stdio.h>
#include <stdarg.h>

int add(int count, ...)
{
    int total = 0;
    va_list va;

    va_start(va, count);  // 从 "count" 之后的参数开始

    for (int i = 0; i < count; i++) {
        int n = va_arg(va, int);  // 获取下一个 int

        total += n;
    }

    va_end(va);  // 全部完成

    return total;
}

int main(void)
{
    printf("%d\n", add(4, 6, 2, -4, 17));  // 6 + 2 - 4 + 17 = 21
    printf("%d\n", add(2, 22, 44));        // 22 + 44 = 66
}
```

#### 另见

`va_start()`、`va_copy()`

---

## `va_start()`

*初始化 `va_list` 以开始处理可变参数*

#### 概要

```c
#include <stdarg.h>

void va_start(va_list ap, parmN);
```

#### 说明

你已经声明了一个 `va_list` 类型的变量来跟踪可变参数的处理进度……那么该怎么初始化它，才能开始调用 `va_arg()` 去取出那些参数呢？

`va_start()` 闪亮登场！

你需要把你的 `va_list` 传进去，也就是上面原型里的参数 `ap`。直接传这个列表变量本身，不要传它的指针。

至于 `va_start()` 的第二个参数，你需要传入那个形参的名字，表示你想从它之后开始读取可变参数。这必须是参数列表中紧挨在 `...` 前面的那个形参。

如果你已经对某个 `va_list` 调用过 `va_start()`，之后还想对它再次调用 `va_start()`，那就必须先调用 `va_end()`！

#### 返回值

无返回值！

#### 示例

下面这个演示程序可以将任意数量的整数相加。第一个参数表示要相加的整数个数，我们会利用它来确定需要调用多少次 `va_arg()`。

```c
#include <stdio.h>
#include <stdarg.h>

int add(int count, ...)
{
    int total = 0;
    va_list va;

    va_start(va, count);  // 从 "count" 之后的参数开始

    for (int i = 0; i < count; i++) {
        int n = va_arg(va, int);  // 获取下一个 int

        total += n;
    }

    va_end(va);  // 全部完成

    return total;
}

int main(void)
{
    printf("%d\n", add(4, 6, 2, -4, 17));  // 6 + 2 - 4 + 17 = 21
    printf("%d\n", add(2, 22, 44));        // 22 + 44 = 66
}
```

#### 另见

`va_arg()`、`va_end()`

# `<stdatomic.h>` 原子操作相关函数

| 函数 | 说明 |
| --- | --- |
| `atomic_compare_exchange_strong_explicit()` | 原子比较并交换，强版本，显式内存序 |
| `atomic_compare_exchange_strong()` | 原子比较并交换，强版本 |
| `atomic_compare_exchange_weak_explicit()` | 原子比较并交换，弱版本，显式内存序 |
| `atomic_compare_exchange_weak()` | 原子比较并交换，弱版本 |
| `atomic_exchange_explicit()` | 替换原子对象中的值，显式内存序 |
| `atomic_exchange()` | 替换原子对象中的值 |
| `atomic_fetch_add_explicit()` | 对原子整数执行原子加法，显式内存序 |
| `atomic_fetch_add()` | 对原子整数执行原子加法 |
| `atomic_fetch_and_explicit()` | 对原子整数执行原子按位与，显式内存序 |
| `atomic_fetch_and()` | 对原子整数执行原子按位与 |
| `atomic_fetch_or_explicit()` | 对原子整数执行原子按位或，显式内存序 |
| `atomic_fetch_or()` | 对原子整数执行原子按位或 |
| `atomic_fetch_sub_explicit()` | 对原子整数执行原子减法，显式内存序 |
| `atomic_fetch_sub()` | 对原子整数执行原子减法 |
| `atomic_fetch_xor_explicit()` | 对原子整数执行原子按位异或，显式内存序 |
| `atomic_fetch_xor()` | 对原子整数执行原子按位异或 |
| `atomic_flag_clear_explicit()` | 清除原子标志，显式内存序 |
| `atomic_flag_clear()` | 清除原子标志 |
| `atomic_flag_test_and_set_explicit()` | 测试并设置原子标志，显式内存序 |
| `atomic_flag_test_and_set()` | 测试并设置原子标志 |
| `atomic_init()` | 初始化原子变量 |
| `atomic_is_lock_free()` | 判断原子类型是否无锁 |
| `atomic_load_explicit()` | 从原子变量读取值，显式内存序 |
| `atomic_load()` | 从原子变量读取值 |
| `atomic_signal_fence()` | 用于线程内信号处理函数的栅栏 |
| `atomic_store_explicit()` | 向原子变量存储值，显式内存序 |
| `atomic_store()` | 向原子变量存储值 |
| `atomic_thread_fence()` | 设置内存栅栏 |
| `ATOMIC_VAR_INIT()` | 为原子变量创建初始化器 |
| `kill_dependency()` | 终止依赖链 |

在类 Unix 操作系统上，你可能需要将 `-latomic` 添加到编译命令行中。

## 原子类型

本头文件预定义了一大批类型：

| 原子类型 | 完整等价写法 |
| --- | --- |
| `atomic_bool` | `_Atomic _Bool` |
| `atomic_char` | `_Atomic char` |
| `atomic_schar` | `_Atomic signed char` |
| `atomic_uchar` | `_Atomic unsigned char` |
| `atomic_short` | `_Atomic short` |
| `atomic_ushort` | `_Atomic unsigned short` |
| `atomic_int` | `_Atomic int` |
| `atomic_uint` | `_Atomic unsigned int` |
| `atomic_long` | `_Atomic long` |
| `atomic_ulong` | `_Atomic unsigned long` |
| `atomic_llong` | `_Atomic long long` |
| `atomic_ullong` | `_Atomic unsigned long long` |
| `atomic_char16_t` | `_Atomic char16_t` |
| `atomic_char32_t` | `_Atomic char32_t` |
| `atomic_wchar_t` | `_Atomic wchar_t` |
| `atomic_int_least8_t` | `_Atomic int_least8_t` |
| `atomic_uint_least8_t` | `_Atomic uint_least8_t` |
| `atomic_int_least16_t` | `_Atomic int_least16_t` |
| `atomic_uint_least16_t` | `_Atomic uint_least16_t` |
| `atomic_int_least32_t` | `_Atomic int_least32_t` |
| `atomic_uint_least32_t` | `_Atomic uint_least32_t` |
| `atomic_int_least64_t` | `_Atomic int_least64_t` |
| `atomic_uint_least64_t` | `_Atomic uint_least64_t` |
| `atomic_int_fast8_t` | `_Atomic int_fast8_t` |
| `atomic_uint_fast8_t` | `_Atomic uint_fast8_t` |
| `atomic_int_fast16_t` | `_Atomic int_fast16_t` |
| `atomic_uint_fast16_t` | `_Atomic uint_fast16_t` |
| `atomic_int_fast32_t` | `_Atomic int_fast32_t` |
| `atomic_uint_fast32_t` | `_Atomic uint_fast32_t` |
| `atomic_int_fast64_t` | `_Atomic int_fast64_t` |
| `atomic_uint_fast64_t` | `_Atomic uint_fast64_t` |
| `atomic_intptr_t` | `_Atomic intptr_t` |
| `atomic_uintptr_t` | `_Atomic uintptr_t` |
| `atomic_size_t` | `_Atomic size_t` |
| `atomic_ptrdiff_t` | `_Atomic ptrdiff_t` |
| `atomic_intmax_t` | `_Atomic intmax_t` |
| `atomic_uintmax_t` | `_Atomic uintmax_t` |

你可以使用 `_Atomic` 类型限定符自行创建额外的原子类型：

```c
_Atomic double x;
```

或者使用 `_Atomic()` 类型说明符：

```c
_Atomic(double) x;
```

## 无锁宏

这些宏能告诉你某个类型是不是无锁的。嗯，也许能吧。

它们可以在编译期搭配 `#if` 使用，同时适用于有符号和无符号类型。

| 原子类型 | 无锁宏 |
| --- | --- |
| `atomic_bool` | `ATOMIC_BOOL_LOCK_FREE` |
| `atomic_char` | `ATOMIC_CHAR_LOCK_FREE` |
| `atomic_char16_t` | `ATOMIC_CHAR16_T_LOCK_FREE` |
| `atomic_char32_t` | `ATOMIC_CHAR32_T_LOCK_FREE` |
| `atomic_wchar_t` | `ATOMIC_WCHAR_T_LOCK_FREE` |
| `atomic_short` | `ATOMIC_SHORT_LOCK_FREE` |
| `atomic_int` | `ATOMIC_INT_LOCK_FREE` |
| `atomic_long` | `ATOMIC_LONG_LOCK_FREE` |
| `atomic_llong` | `ATOMIC_LLONG_LOCK_FREE` |
| `atomic_intptr_t` | `ATOMIC_POINTER_LOCK_FREE` |

有趣的是，这些宏可能有三种不同的取值：

| 值 | 含义 |
| --- | --- |
| `0` | 从不无锁。 |
| `1` | 有时无锁[^38]。 |
| `2` | 始终无锁。 |

## 原子标志

不透明类型 `atomic_flag` 是唯一保证无锁的类型。不过你的 PC 实现大概还支持更多无锁类型。

它通过 `atomic_flag_test_and_set()` 和 `atomic_flag_clear()` 函数来访问。

在使用之前，可以这样将其初始化为清除状态：

```c
atomic_flag f = ATOMIC_FLAG_INIT;
```

## 内存序

本头文件引入了一个名为 `memory_order` 的新枚举类型。许多函数都会用到它，用于指定顺序一致性之外的内存序。

| `memory_order` | 说明 |
| --- | --- |
| `memory_order_seq_cst` | 顺序一致性（Sequential Consistency） |
| `memory_order_acq_rel` | 获取/释放（Acquire/Release） |
| `memory_order_release` | 释放（Release） |
| `memory_order_acquire` | 获取（Acquire） |
| `memory_order_consume` | 消费（Consume） |
| `memory_order_relaxed` | 宽松（Relaxed） |

你可以把这些枚举值传给带 `_explicit` 后缀的原子函数。

不带 `_explicit` 后缀的函数版本，效果等同于以 `memory_order_seq_cst` 调用对应的 `_explicit` 版本。

## `ATOMIC_VAR_INIT()`

为原子变量创建初始化器

#### 概要

```c
#include <stdatomic.h>

#define ATOMIC_VAR_INIT(C value)  // 已弃用
```

#### 说明

该宏会展开为一个初始化器，因此可以在定义变量时使用它。

`value` 的类型应当是该原子变量的基础类型。

颇具讽刺意味的是，初始化操作本身并不是原子的。

CPPReference 指出该宏已弃用[^39]，并且很可能会被移除。标准文档 p1138r0[^40] 详细说明了该宏的局限性：它无法正确初始化原子 `struct`，而且它最初存在的理由到头来并没有派上用场。

直接初始化变量就行了。

#### 返回值

展开为适用于该原子变量的初始化器。

#### 示例

```c
#include <stdio.h>
#include <stdatomic.h>

int main(void)
{
    atomic_int x = ATOMIC_VAR_INIT(3490);  // 已弃用
    printf("%d\n", x);
}
```

#### 另见

`atomic_init()`

---

## `atomic_init()`

初始化原子变量

#### 概要

```c
#include <stdatomic.h>

void atomic_init(volatile A *obj, C value);
```

#### 说明

你可以用这个函数来初始化一个原子变量。

`value` 的类型应当是该原子变量的基础类型。

颇具讽刺意味的是，初始化操作本身并不是原子的。

据我所知，它和直接给原子变量赋值没什么区别。标准规范说它的存在是为了让编译器能注入任何所需的额外初始化操作，但不用它似乎一切也都很正常。如果谁有更多信息，欢迎告诉我。

#### 返回值

无返回值！

#### 示例

```c
#include <stdio.h>
#include <stdatomic.h>

int main(void)
{
    atomic_int x;

    atomic_init(&x, 3490);

    printf("%d\n", x);
}
```

#### 另见

`ATOMIC_VAR_INIT()`、`atomic_store()`、`atomic_store_explicit()`

---

## `kill_dependency()`

终止依赖链

#### 概要

```c
#include <stdatomic.h>

type kill_dependency(type y);
```

#### 说明

如果你在某处用到了 `memory_order_consume`，这个函数在优化时可能会派上用场。

前提是你清楚自己在做什么。如果拿不准，先多学点再试着用它。

#### 返回值

返回传入的值。

#### 示例

在这个例子中，`i` 将依赖传递给了 `x`；若不是调用了 `kill_dependency()`，它本来也会将依赖传递给 `y`。

```c
#include <stdio.h>
#include <stdatomic.h>

int main(void)
{
    atomic_int a;
    int i = 10, x, y;

    atomic_store_explicit(&a, 3490, memory_order_release);

    i = atomic_load_explicit(&a, memory_order_consume);
    x = i;
    y = kill_dependency(i);

    printf("%d %d\n", x, y); // 3490，以及 3490 或 10
}
```

---

## `atomic_thread_fence()`

设置内存栅栏

#### 概要

```c
#include <stdatomic.h>

void atomic_thread_fence(memory_order order);
```

#### 说明

该函数按照指定的 `order` 设置一道内存栅栏。

| `order` | 说明 |
| --- | --- |
| `memory_order_seq_cst` | 顺序一致性的获取/释放栅栏 |
| `memory_order_acq_rel` | 获取/释放栅栏 |
| `memory_order_release` | 释放栅栏 |
| `memory_order_acquire` | 获取栅栏 |
| `memory_order_consume` | 获取栅栏（没错，还是获取栅栏） |
| `memory_order_relaxed` | 完全不设栅栏——传这个值调用毫无意义 |

你大可以尽量避免使用内存栅栏，老老实实配合 `atomic_store_explicit()` 和 `atomic_load_explicit()` 的不同模式就行了。当然，不用也随你。

#### 返回值

无返回值！

#### 示例

```c
#include <stdio.h>
#include <threads.h>
#include <stdatomic.h>

atomic_int shared_1 = 1;
atomic_int shared_2 = 2;

int thread_1(void *arg)
{
    (void)arg;

    atomic_store_explicit(&shared_1, 10, memory_order_relaxed);

    atomic_thread_fence(memory_order_release);

    atomic_store_explicit(&shared_2, 20, memory_order_relaxed);

    return 0;
}

int thread_2(void *arg)
{
    (void)arg;

    // 如果这道栅栏在释放栅栏之后执行，我们就能
    // 保证看到 thread_1 对共享变量所做的修改。

    atomic_thread_fence(memory_order_acquire);

    if (shared_2 == 20) {
        printf("Shared_1 better be 10 and it's %d\n", shared_1);
    } else {
        printf("Anything's possible: %d %d\n", shared_1, shared_2);
    }

    return 0;
}

int main(void)
{
    thrd_t t1, t2;

    thrd_create(&t2, thread_2, NULL);
    thrd_create(&t1, thread_1, NULL);

    thrd_join(t1, NULL);
    thrd_join(t2, NULL);
}
```

#### 另见

`atomic_store_explicit()`、`atomic_load_explicit()`、`atomic_signal_fence()`

---

## `atomic_signal_fence()`

用于线程内信号处理函数的栅栏

#### 概要

```c
#include <stdatomic.h>

void atomic_signal_fence(memory_order order);
```

#### 说明

它的工作方式和 `atomic_thread_fence()` 类似，只不过作用域仅限于单个线程内部，特别是用于该线程中的信号处理函数。

由于信号随时可能触发，我们可能需要一种办法来确保：线程在进入信号处理函数之前所做的任何写入，在该信号处理函数内部都是可见的。

#### 返回值

无返回值！

#### 示例

部分演示。（注意，从技术上讲在信号处理函数中调用 `printf()` 属于未定义行为。）

```c
#include <stdio.h>
#include <signal.h>
#include <stdatomic.h>

int global;

void handler(int sig)
{
    (void)sig;

    // 如果这在释放栅栏之前执行，处理函数可能会
    // 看到 global == 0。
    //
    // 否则，它一定会看到 global == 10。

    atomic_signal_fence(memory_order_acquire);

    printf("%d\n", global);
}

int main(void)
{
    signal(SIGINT, handler);

    global = 10;

    atomic_signal_fence(memory_order_release);

    // 如果信号处理函数在释放栅栏之后执行，
    // 它一定会看到 global 的值为 10。
}
```

#### 另见

`atomic_thread_fence()`、`signal()`

---

## `atomic_is_lock_free()`

判断原子类型是否无锁

#### 概要

```c
#include <stdatomic.h>

_Bool atomic_is_lock_free(const volatile A *obj);
```

#### 说明

判断类型为 `A` 的变量 `obj` 是否无锁。可用于任意类型。

与可以在编译期使用的无锁宏不同，这是一个纯粹的运行时函数。因此在那些宏只告诉你“也许”的地方，这个函数会明确地给出非此即彼的答案，告诉你该原子变量究竟是不是无锁的。

当你自定义原子变量并想知道它们的无锁状态时，这个函数非常有用。

#### 返回值

如果该变量是无锁的，返回真（true）；否则返回假（false）。

#### 示例

测试几个 `struct` 和一个原子 `double` 是否无锁。在我的系统上，较大的那个 `struct` 太大了，无法无锁，但另外两个都没问题。

```c
#include <stdio.h>
#include <stdatomic.h>

int main(void)
{
    struct foo {
        int x, y;
    };

    struct bar {
        int x, y, z;
    };

    _Atomic(double) a;
    struct foo b;
    struct bar c;

    printf("a is lock-free: %d\n", atomic_is_lock_free(&a));
    printf("b is lock-free: %d\n", atomic_is_lock_free(&b));
    printf("c is lock-free: %d\n", atomic_is_lock_free(&c));
}
```

在我的系统上的输出（因环境而异）：

```text
a is lock-free: 1
b is lock-free: 1
c is lock-free: 0
```

#### 另见

无锁宏

---

## `atomic_store()`

向原子变量存储值

#### 概要

```c
#include <stdatomic.h>

void atomic_store(volatile A *object, C desired);

void atomic_store_explicit(volatile A *object,
                           C desired, memory_order order);
```

#### 说明

向原子变量中存储一个值，并可按需同步。

它类似于普通赋值，但灵活性更高。

对于 `atomic_int x`，以下三种写法具有相同的存储效果：

```c
x = 10;
atomic_store(&x, 10);
atomic_store_explicit(&x, 10, memory_order_seq_cst);
```

但最后一个函数 `atomic_store_explicit()` 允许你指定内存序。

由于这是一个“偏释放（release-y）”的操作，所有“偏获取（acquire-y）”的内存序都是非法的。`order` 只能是 `memory_order_seq_cst`、`memory_order_release` 或 `memory_order_relaxed`。

`order` 不能是 `memory_order_acq_rel`、`memory_order_acquire` 或 `memory_order_consume`。

#### 返回值

无返回值！

#### 示例

```c
#include <stdio.h>
#include <stdatomic.h>

int main(void)
{
    atomic_int x = 0;
    atomic_int y = 0;

    atomic_store(&x, 10);

    atomic_store_explicit(&y, 20, memory_order_relaxed);

    // 将输出 "10 20" 或 "10 0"：
    printf("%d %d\n", x, y);
}
```

#### 另见

`atomic_init()`、`atomic_load()`、`atomic_load_explicit()`、`atomic_exchange()`、`atomic_exchange_explicit()`、`atomic_compare_exchange_strong()`、`atomic_compare_exchange_strong_explicit()`、`atomic_compare_exchange_weak()`、`atomic_compare_exchange_weak_explicit()`、`atomic_fetch_*()`

---

## `atomic_load()`

从原子变量读取值

#### 概要

```c
#include <stdatomic.h>

C atomic_load(const volatile A *object);

C atomic_load_explicit(const volatile A *object, memory_order order);
```

#### 说明

给定一个指向 `A` 类型对象的指针，原子地返回其 `C` 类型的值。这是一个泛型函数，可用于任意类型。

`atomic_load_explicit()` 函数允许你指定内存序。

由于这是一个“偏获取（acquire-y）”的操作，所有“偏释放（release-y）”的内存序都是非法的。`order` 只能是 `memory_order_seq_cst`、`memory_order_acquire`、`memory_order_consume` 或 `memory_order_relaxed`。

`order` 不能是 `memory_order_acq_rel` 或 `memory_order_release`。

#### 返回值

返回存储在 `object` 中的值。

#### 示例

```c
#include <stdio.h>
#include <stdatomic.h>

int main(void)
{
    atomic_int x = 10;

    int v = atomic_load(&x);

    printf("%d\n", v);  // 10
}
```

#### 另见

`atomic_store()`、`atomic_store_explicit()`

---

## `atomic_exchange()`

替换原子对象中的值

#### 概要

```c
#include <stdatomic.h>

C atomic_exchange(volatile A *object, C desired);

C atomic_exchange_explicit(volatile A *object, C desired,
                           memory_order order);
```

#### 说明

将 `object` 中的值设置为 `desired`。

`object` 的类型为 `A`，即某种原子类型。

`desired` 的类型为 `C`，即与 `A` 对应的非原子类型。

它和 `atomic_store()` 非常相似，区别在于它还会原子地返回原先的值。

#### 返回值

返回 `object` 先前的值。

#### 示例

```c
#include <stdio.h>
#include <stdatomic.h>

int main(void)
{
    atomic_int x = 10;

    int previous = atomic_exchange(&x, 20);

    printf("x is %d\n", x);
    printf("x was %d\n", previous);
}
```

输出：

```text
x is 20
x was 10
```

#### 另见

`atomic_init()`、`atomic_load()`、`atomic_load_explicit()`、`atomic_store()`、`atomic_store_explicit()`、`atomic_compare_exchange_strong()`、`atomic_compare_exchange_strong_explicit()`、`atomic_compare_exchange_weak()`、`atomic_compare_exchange_weak_explicit()`

---

## `atomic_compare_exchange_*()`

原子比较并交换

#### 概要

```c
#include <stdatomic.h>

_Bool atomic_compare_exchange_strong(volatile A *object,
                                     C *expected, C desired);

_Bool atomic_compare_exchange_strong_explicit(volatile A *object,
                                              C *expected, C desired,
                                              memory_order success,
                                              memory_order failure);

_Bool atomic_compare_exchange_weak(volatile A *object,
                                   C *expected, C desired);

_Bool atomic_compare_exchange_weak_explicit(volatile A *object,
                                            C *expected, C desired,
                                            memory_order success,
                                            memory_order failure);
```

#### 说明

这是无数无锁算法的古老基石：比较并交换（compare and exchange）。

在上面的函数原型中，`A` 是原子对象的类型，而 `C` 是等价的基础类型。

先暂且忽略 `_explicit` 版本，这些函数做的事情如下：

- 如果 `object` 指向的值等于 `expected` 指向的值，那么就将 `object` 指向的值设为 `desired`，并且函数返回真（true），表示交换确实发生了。
- 否则，将 `expected`（没错，就是 `expected`）指向的值设为 `desired`，并且函数返回假（false），表示交换没有发生。

该交换操作的伪代码大致如下[^41]：

```c
bool compare_exchange(atomic_A *object, C *expected, C desired)
{
    if (*object is the same as *expected) {
        *object = desired
        return true
    }

    *expected = desired
    return false
}
```

`_weak` 变体可能会无故失败，也就是说即便 `*object == *desired`，它也可能不修改值而是返回假（false）。因此如果你使用它，通常会把它放在循环里[^42]。

`_explicit` 变体有两个内存序参数：当 `*object` 被设为 `desired` 时使用 `success`，否则使用 `failure`。

这些都是“测试并设置”类函数，因此你可以对 `_explicit` 变体使用 `memory_order_acq_rel`。

#### 返回值

如果 `*object` 等于 `*expected`，返回真（true）；否则返回假（false）。

#### 示例

一个刻意构造的例子：多个线程以无锁的方式给一个共享值加 2。

（在现实中，除非你要玩什么 `_explicit` 魔法，否则直接用 `+= 2` 来完成这件事会更好。）

```c
#include <stdio.h>
#include <threads.h>
#include <stdatomic.h>

#define LOOP_COUNT 10000

atomic_int value;

int run(void *arg)
{
    (void)arg;

    for(int i = 0; i < LOOP_COUNT; i++) {

        int cur = value;
        int next;

        do {
            next = cur + 2;
        } while (!atomic_compare_exchange_strong(&value, &cur, next));
    }

    return 0;
}

int main(void)
{
    thrd_t t1, t2;

    thrd_create(&t1, run, NULL);
    thrd_create(&t2, run, NULL);

    thrd_join(t1, NULL);
    thrd_join(t2, NULL);

    printf("%d should equal %d\n", value, LOOP_COUNT * 4);
}
```

如果只是把它替换成 `value = value + 2`，就会导致数据互相踩踏。

#### 另见

`atomic_load()`、`atomic_load_explicit()`、`atomic_store()`、`atomic_store_explicit()`、`atomic_exchange()`、`atomic_exchange_explicit()`、`atomic_fetch_*()`

---

## `atomic_fetch_*()`

原子地修改原子变量

#### 概要

```c
#include <stdatomic.h>

C atomic_fetch_KEY(volatile A *object, M operand);

C atomic_fetch_KEY_explicit(volatile A *object, M operand,
                            memory_order order);
```

#### 说明

这实际上是一组共 10 个函数。你可以把 `KEY` 替换为以下任意一个来执行对应的操作：

- `add`
- `sub`
- `or`
- `xor`
- `and`

因此，这些函数可以对原子变量执行加减运算，或者执行按位或、按位异或、按位与运算。

请将其用于整数类型或指针类型。尽管标准规范在这个问题上说得有点含糊，但用在其他类型上会让 C 语言很不高兴。另外，它还特意避免了有符号整数上的未定义行为：

> C18 §7.17.7.5 ¶3：
>
>
> 对于有符号整数类型，算术运算被定义为采用二进制补码表示，并在溢出时静默回绕；不存在未定义的结果。

在上面的概要中，`A` 是原子类型，`M` 是与 `A` 对应的非原子类型（对于原子指针则是 `ptrdiff_t`），而 `C` 是与 `A` 对应的非原子类型。

例如，下面是对一个 `atomic_int` 执行的一些操作：

```c
atomic_fetch_add(&x, 20);
atomic_fetch_sub(&x, 37);
atomic_fetch_xor(&x, 3490);
```

它们与 `+=`、`-=`、`|=`、`^=` 和 `&=` 效果相同，区别在于其返回值是原子对象修改之前的值。（而使用复合赋值运算符时，表达式的值是求值之后的结果。）

```c
atomic_int x = 10;
int prev = atomic_fetch_add(&x, 20);
printf("%d %d\n", prev, x); // 10 30
```

对比：

```c
atomic_int x = 10;
int prev = (x += 20);
printf("%d %d\n", prev, x); // 30 30
```

当然，`_explicit` 版本允许你指定内存序，而所有复合赋值运算符使用的都是 `memory_order_seq_cst`。

#### 返回值

返回修改之前原子对象的旧值。

#### 示例

```c
#include <stdio.h>
#include <stdatomic.h>

int main(void)
{
    atomic_int x = 0;
    int prev;

    atomic_fetch_add(&x, 3490);
    atomic_fetch_sub(&x, 12);
    atomic_fetch_xor(&x, 444);
    atomic_fetch_or(&x, 12);
    prev = atomic_fetch_and(&x, 42);

    printf("%d %d\n", prev, x); // 3118 42
}
```

#### 另见

`atomic_exchange()`、`atomic_exchange_explicit()`、`atomic_compare_exchange_strong()`、`atomic_compare_exchange_strong_explicit()`、`atomic_compare_exchange_weak()`、`atomic_compare_exchange_weak_explicit()`

---

## `atomic_flag_test_and_set()`

测试并设置原子标志

#### 概要

```c
#include <stdatomic.h>

_Bool atomic_flag_test_and_set(volatile atomic_flag *object);

_Bool atomic_flag_test_and_set_explicit(volatile atomic_flag *object,
                                        memory_order order);
```

#### 说明

作为无锁编程中历史悠久的经典函数之一，该函数会设置 `object` 中给定的原子标志，并返回该标志先前的值。

照例，`_explicit` 版本允许你指定其他的内存序。

#### 返回值

如果该标志先前已被设置，返回真（true）；否则返回假（false）。

#### 示例

使用测试并设置（test-and-set）来实现自旋锁[^43]：

```c
#include <stdio.h>
#include <threads.h>
#include <stdatomic.h>

// 共享的非原子结构体
struct {
    int x, y, z;
} s = {1, 2, 3};

atomic_flag f = ATOMIC_FLAG_INIT;

int run(void *arg)
{
    int tid = *(int*)arg;

    printf("Thread %d: waiting for lock...\n", tid);

    while (atomic_flag_test_and_set(&f));

    printf("Thread %d: got lock, s is {%d, %d, %d}\n", tid,
            s.x, s.y, s.z);
    s.x = (tid + 1) * 5 + 0;
    s.y = (tid + 1) * 5 + 1;
    s.z = (tid + 1) * 5 + 2;
    printf("Thread %d: set s to {%d, %d, %d}\n", tid, s.x, s.y, s.z);

    printf("Thread %d: releasing lock...\n", tid);
    atomic_flag_clear(&f);

    return 0;
}

int main(void)
{
    thrd_t t1, t2;
    int tid[] = {0, 1};

    thrd_create(&t1, run, tid+0);
    thrd_create(&t2, run, tid+1);

    thrd_join(t1, NULL);
    thrd_join(t2, NULL);
}
```

示例输出（每次运行结果可能不同）：

```text
Thread 0: waiting for lock...
Thread 0: got lock, s is {1, 2, 3}
Thread 1: waiting for lock...
Thread 0: set s to {5, 6, 7}
Thread 0: releasing lock...
Thread 1: got lock, s is {5, 6, 7}
Thread 1: set s to {10, 11, 12}
Thread 1: releasing lock...
```

#### 另见

`atomic_flag_clear()`

---

## `atomic_flag_clear()`

清除原子标志

#### 概要

```c
#include <stdatomic.h>

void atomic_flag_clear(volatile atomic_flag *object);

void atomic_flag_clear_explicit(volatile atomic_flag *object,
                                memory_order order);
```

#### 说明

清除一个原子标志。

照例，`_explicit` 版本允许你指定其他的内存序。

#### 返回值

无返回值！

#### 示例

使用测试并设置（test-and-set）来实现自旋锁[^44]：

```c
#include <stdio.h>
#include <threads.h>
#include <stdatomic.h>

// 共享的非原子结构体
struct {
    int x, y, z;
} s = {1, 2, 3};

atomic_flag f = ATOMIC_FLAG_INIT;

int run(void *arg)
{
    int tid = *(int*)arg;

    printf("Thread %d: waiting for lock...\n", tid);

    while (atomic_flag_test_and_set(&f));

    printf("Thread %d: got lock, s is {%d, %d, %d}\n", tid,
            s.x, s.y, s.z);
    s.x = (tid + 1) * 5 + 0;
    s.y = (tid + 1) * 5 + 1;
    s.z = (tid + 1) * 5 + 2;
    printf("Thread %d: set s to {%d, %d, %d}\n", tid, s.x, s.y, s.z);

    printf("Thread %d: releasing lock...\n", tid);
    atomic_flag_clear(&f);

    return 0;
}

int main(void)
{
    thrd_t t1, t2;
    int tid[] = {0, 1};

    thrd_create(&t1, run, tid+0);
    thrd_create(&t2, run, tid+1);

    thrd_join(t1, NULL);
    thrd_join(t2, NULL);
}
```

示例输出（每次运行结果可能不同）：

```text
Thread 0: waiting for lock...
Thread 0: got lock, s is {1, 2, 3}
Thread 1: waiting for lock...
Thread 0: set s to {5, 6, 7}
Thread 0: releasing lock...
Thread 1: got lock, s is {5, 6, 7}
Thread 1: set s to {10, 11, 12}
Thread 1: releasing lock...
```

#### 另见

`atomic_flag_test_and_set()`

# `<stdbit.h>` 位操作相关函数

这个头文件以及其中包含的所有函数都是 C23 新增的！

注意：我手头没有任何编译器支持这个头文件，所以这里的所有代码都未经测试！

| 函数 | 说明 |
| --- | --- |
| `stdc_bit_ceil()` | 返回不小于给定数值的最小 2 的幂 |
| `stdc_bit_floor()` | 返回不大于给定数值的最大 2 的幂 |
| `stdc_bit_width()` | 返回存储给定数值所需的位数 |
| `stdc_count_ones()` | 统计无符号整数中 `1` 位的个数 |
| `stdc_count_zeros()` | 统计无符号整数中 `0` 位的个数 |
| `stdc_first_leading_one()` | 查找无符号整数中第一个前导 `1` 位的位置 |
| `stdc_first_leading_zero()` | 查找无符号整数中第一个前导 `0` 位的位置 |
| `stdc_first_trailing_one()` | 查找无符号整数中第一个尾随 `1` 位的位置 |
| `stdc_first_trailing_zero()` | 查找无符号整数中第一个尾随 `0` 位的位置 |
| `stdc_has_single_bit()` | 测试无符号整数是否恰好只有一个位被置为 `1` |
| `stdc_leading_ones()` | 统计无符号整数中前导 `1` 位的个数 |
| `stdc_leading_zeros()` | 统计无符号整数中前导 `0` 位的个数 |
| `stdc_trailing_ones()` | 统计无符号整数中尾随 `1` 位的个数 |
| `stdc_trailing_zeros()` | 统计无符号整数中尾随 `0` 位的个数 |

## 存在性宏

由于这是一项新特性，你可以通过检查 `__STDC_VERSION_STDBIT_H__` 宏是否存在且其值大于或等于 `202311L` 来判断它是否可用。

## 字节序宏

这个头文件定义了一组宏，可以用来判断当前系统的字节序（endianness）。（也就是说，在一个多字节数值中，第一个字节表示的是该数值的最高有效部分，还是最低有效部分？或者都不是？）

已定义的字节序有两个不同的值：`__STDC_ENDIAN_BIG__` 和 `__STDC_ENDIAN_LITTLE__`。

此外，还有一个宏 `__STDC_ENDIAN_NATIVE__`，用于给出当前系统的字节序。你可以将它与另外两个宏进行比较，看看你的系统属于哪一种。如果它与这两个宏都不相等，那你一定是在某种混合字节序（mixed-endian）的系统上。

来看看当前系统是什么字节序：

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    switch(__STDC_ENDIAN_NATIVE__) {
        case __STDC_ENDIAN_BIG__:
            puts("Big-endian!");
            break;

        case __STDC_ENDIAN_LITTLE__:
            puts("Little-endian!");
            break;

        default:
            puts("Other-endian!");
    }
}
```

## 这些函数的通用结构

这个头文件中的所有函数都遵循一种标准模式，所以我们不妨在这里提前统一讲一遍，免得后面啰里啰嗦地重复个没完。

每个函数都有六种神奇的形式，具体取决于所涉及的类型。

首先，它们只对无符号整数类型进行操作，咱们先把这一点说清楚。

其次，它们的返回值大多是 `unsigned int`。

而且它们分为两种子形式：类型特定（type-specific）形式和类型泛型（type-generic）形式。

我们先来看看类型特定的形式。这里以统计某个数值中前导零位个数的函数为例。它长这样：

```c
unsigned int stdc_leading_zeros_uc(unsigned char value);
unsigned int stdc_leading_zeros_us(unsigned short value);
unsigned int stdc_leading_zeros_ui(unsigned int value);
unsigned int stdc_leading_zeros_ul(unsigned long value);
unsigned int stdc_leading_zeros_ull(unsigned long long value);
```

哎呀。好吧，这里都有啥？

首先，为了防止命名空间污染，它们全都以 `stdc_` 开头。

那这些 `uc`、`us`、`ull` 之类的后缀又是怎么回事？稍微观察一下你就能发现，它们对应的是参数的类型。

| 后缀 | 参数类型 |
| --- | --- |
| `_uc` | `unsigned char` |
| `_us` | `unsigned short` |
| `_ui` | `unsigned int` |
| `_ul` | `unsigned long` |
| `_ull` | `unsigned long long` |

先别急！还有更多花样！

这个头文件中的每一个函数族还都提供了一个泛型版本。

因此，还是以 `stdc_leading_zeros` 为例，有一个不需要显式指定类型的版本，它就是去掉所有后缀的函数名：

```c
generic_return_type stdc_leading_zeros(generic_value_type value);
```

在这个例子里，`generic_return_type` 和 `generic_value_type` 并不是 C 语言关键字。它们只是占位符，用来提醒你这里需要填入合适的类型。

```c
unsigned short x = 3490;

unsigned int a = stdc_leading_zeros(x);
auto b = stdc_leading_zeros(1234);
```

泛型函数适用于所有无符号整数类型，但不包括 `bool`。

## `stdc_leading_zeros()`

统计无符号整数中前导 `0` 位的个数

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_leading_zeros_uc(unsigned char value);
unsigned int stdc_leading_zeros_us(unsigned short value);
unsigned int stdc_leading_zeros_ui(unsigned int value);
unsigned int stdc_leading_zeros_ul(unsigned long value);
unsigned int stdc_leading_zeros_ull(unsigned long long value);

generic_return_type stdc_leading_zeros(generic_value_type value);
```

#### 说明

该函数从最高有效位开始，返回给定数值中前导 `0` 位的个数。结果会受到参数大小（位宽）的影响。

#### 返回值

返回前导 `0` 位的个数。

#### 示例

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = 3490;
    unsigned int count = stdc_leading_zeros_ui(value);

    printf("%u\n", count);

    unsigned long long value2 = 3490;
    auto count2 = stdc_leading_zeros(value2);

    printf("%u\n", count2);
}
```

#### 另见

`stdc_leading_ones()`、`stdc_trailing_zeros()`

---

## `stdc_leading_ones()`

统计无符号整数中前导 `1` 位的个数

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_leading_ones_uc(unsigned char value);
unsigned int stdc_leading_ones_us(unsigned short value);
unsigned int stdc_leading_ones_ui(unsigned int value);
unsigned int stdc_leading_ones_ul(unsigned long value);
unsigned int stdc_leading_ones_ull(unsigned long long value);

generic_return_type stdc_leading_ones(generic_value_type value);
```

#### 说明

该函数从最高有效位开始，返回给定数值中前导 `1` 位的个数。结果会受到参数大小（位宽）的影响。

#### 返回值

返回前导 `1` 位的个数。

#### 示例

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = 3490;
    unsigned int count = stdc_leading_ones_ui(value);

    printf("%u\n", count);

    unsigned long long value2 = 3490;
    auto count2 = stdc_leading_ones(value2);

    printf("%u\n", count2);
}
```

#### 另见

`stdc_leading_zeros()`、`stdc_trailing_ones()`

---

## `stdc_trailing_zeros()`

统计无符号整数中尾随 `0` 位的个数

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_trailing_zeros_uc(unsigned char value);
unsigned int stdc_trailing_zeros_us(unsigned short value);
unsigned int stdc_trailing_zeros_ui(unsigned int value);
unsigned int stdc_trailing_zeros_ul(unsigned long value);
unsigned int stdc_trailing_zeros_ull(unsigned long long value);

generic_return_type stdc_trailing_zeros(generic_value_type value);
```

#### 说明

该函数从最低有效位开始，返回给定数值中尾随 `0` 位的个数。结果会受到参数大小（位宽）的影响。

#### 返回值

返回尾随 `0` 位的个数。

#### 示例

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = 3490;
    unsigned int count = stdc_trailing_zeros_ui(value);

    printf("%u\n", count);

    unsigned long long value2 = 3490;
    auto count2 = stdc_trailing_zeros(value2);

    printf("%u\n", count2);
}
```

#### 另见

`stdc_trailing_ones()`、`stdc_leading_zeros()`

---

## `stdc_trailing_ones()`

统计无符号整数中尾随 `1` 位的个数

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_trailing_ones_uc(unsigned char value);
unsigned int stdc_trailing_ones_us(unsigned short value);
unsigned int stdc_trailing_ones_ui(unsigned int value);
unsigned int stdc_trailing_ones_ul(unsigned long value);
unsigned int stdc_trailing_ones_ull(unsigned long long value);

generic_return_type stdc_trailing_ones(generic_value_type value);
```

#### 说明

该函数从最低有效位开始，返回给定数值中尾随 `1` 位的个数。结果会受到参数大小（位宽）的影响。

#### 返回值

返回尾随 `1` 位的个数。

#### 示例

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = 3490;
    unsigned int count = stdc_trailing_ones_ui(value);

    printf("%u\n", count);

    unsigned long long value2 = 3490;
    auto count2 = stdc_trailing_ones(value2);

    printf("%u\n", count2);
}
```

#### 另见

`stdc_trailing_zeros()`、`stdc_leading_ones()`

---

## `stdc_first_leading_zero()`

查找无符号整数中第一个前导 `0` 位的位置

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_first_leading_zero_uc(unsigned char value);
unsigned int stdc_first_leading_zero_us(unsigned short value);
unsigned int stdc_first_leading_zero_ui(unsigned int value);
unsigned int stdc_first_leading_zero_ul(unsigned long value);
unsigned int stdc_first_leading_zero_ull(unsigned long long value);

generic_return_type stdc_first_leading_zero(generic_value_type value);
```

#### 说明

该函数查找一个数值中第一个前导 `0` 位的索引位置。索引从 `1` 开始编号，其中 `1` 表示最高有效（“最左侧”）位的位置。（这可能与你平常习惯的位索引编号方式相反。）

之所以采用从 `1` 开始的编号，是为了让你能够直接把返回值当作布尔表达式来判断到底有没有找到 `0` 位。

#### 返回值

返回 `value` 中从最高有效位算起第一个 `0` 位的从 `1` 开始的索引；如果没有任何 `0` 位，则返回 `0`。

#### 示例

```c
#include <stdio.h>
#include <limits.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = UINT_MAX;
    unsigned int index = stdc_first_leading_zero_ui(value);

    printf("%u\n", index);

    unsigned long long value2 = UINT_MAX >> 2;
    auto index2 = stdc_first_leading_zero(value2);

    printf("%u\n", index2);
}
```

#### 另见

`stdc_first_leading_one()`、`stdc_first_trailing_zero()`

---

## `stdc_first_leading_one()`

查找无符号整数中第一个前导 `1` 位的位置

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_first_leading_one_uc(unsigned char value);
unsigned int stdc_first_leading_one_us(unsigned short value);
unsigned int stdc_first_leading_one_ui(unsigned int value);
unsigned int stdc_first_leading_one_ul(unsigned long value);
unsigned int stdc_first_leading_one_ull(unsigned long long value);

generic_return_type stdc_first_leading_one(generic_value_type value);
```

#### 说明

该函数查找一个数值中第一个前导 `1` 位的索引位置。索引从 `1` 开始编号，其中 `1` 表示最高有效（“最左侧”）位的位置。（这可能与你平常习惯的位索引编号方式相反。）

之所以采用从 `1` 开始的编号，是为了让你能够直接把返回值当作布尔表达式来判断到底有没有找到 `1` 位。

#### 返回值

返回 `value` 中从最高有效位算起第一个 `1` 位的从 `1` 开始的索引；如果没有任何 `1` 位，则返回 `0`。

#### 示例

```c
#include <stdio.h>
#include <limits.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = UINT_MAX;
    unsigned int index = stdc_first_leading_one_ui(value);

    printf("%u\n", index);

    unsigned long long value2 = UINT_MAX >> 2;
    auto index2 = stdc_first_leading_one(value2);

    printf("%u\n", index2);
}
```

#### 另见

`stdc_first_leading_zero()`、`stdc_first_trailing_one()`

---

## `stdc_first_trailing_zero()`

查找无符号整数中第一个尾随 `0` 位的位置

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_first_trailing_zero_uc(unsigned char value);
unsigned int stdc_first_trailing_zero_us(unsigned short value);
unsigned int stdc_first_trailing_zero_ui(unsigned int value);
unsigned int stdc_first_trailing_zero_ul(unsigned long value);
unsigned int stdc_first_trailing_zero_ull(unsigned long long value);

generic_return_type stdc_first_trailing_zero(generic_value_type value);
```

#### 说明

该函数查找一个数值中第一个尾随 `0` 位的索引位置。索引从 `1` 开始编号，其中 `1` 表示最高有效（“最左侧”）位的位置。（这可能与你平常习惯的位索引编号方式相反。）

之所以采用从 `1` 开始的编号，是为了让你能够直接把返回值当作布尔表达式来判断到底有没有找到 `0` 位。

#### 返回值

返回 `value` 中从最高有效位算起第一个 `0` 位的从 `1` 开始的索引；如果没有任何 `0` 位，则返回 `0`。

#### 示例

```c
#include <stdio.h>
#include <limits.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = UINT_MAX;
    unsigned int index = stdc_first_trailing_zero_ui(value);

    printf("%u\n", index);

    unsigned long long value2 = UINT_MAX >> 2;
    auto index2 = stdc_first_trailing_zero(value2);

    printf("%u\n", index2);
}
```

#### 另见

`stdc_first_leading_zero()`、`stdc_first_trailing_one()`

---

## `stdc_first_trailing_one()`

查找无符号整数中第一个尾随 `1` 位的位置

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_first_trailing_one_uc(unsigned char value);
unsigned int stdc_first_trailing_one_us(unsigned short value);
unsigned int stdc_first_trailing_one_ui(unsigned int value);
unsigned int stdc_first_trailing_one_ul(unsigned long value);
unsigned int stdc_first_trailing_one_ull(unsigned long long value);

generic_return_type stdc_first_trailing_one(generic_value_type value);
```

#### 说明

该函数查找一个数值中第一个尾随 `1` 位的索引位置。索引从 `1` 开始编号，其中 `1` 表示最高有效（“最左侧”）位的位置。（这可能与你平常习惯的位索引编号方式相反。）

之所以采用从 `1` 开始的编号，是为了让你能够直接把返回值当作布尔表达式来判断到底有没有找到 `1` 位。

#### 返回值

返回 `value` 中从最高有效位算起第一个 `1` 位的从 `1` 开始的索引；如果没有任何 `1` 位，则返回 `0`。

#### 示例

```c
#include <stdio.h>
#include <limits.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = UINT_MAX;
    unsigned int index = stdc_first_trailing_one_ui(value);

    printf("%u\n", index);

    unsigned long long value2 = UINT_MAX >> 2;
    auto index2 = stdc_first_trailing_one(value2);

    printf("%u\n", index2);
}
```

#### 另见

`stdc_first_leading_one()`、`stdc_first_trailing_zero()`

---

## `stdc_count_zeros()`

统计无符号整数中 `0` 位的个数

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_count_zeros_uc(unsigned char value);
unsigned int stdc_count_zeros_us(unsigned short value);
unsigned int stdc_count_zeros_ui(unsigned int value);
unsigned int stdc_count_zeros_ul(unsigned long value);
unsigned int stdc_count_zeros_ull(unsigned long long value);

generic_return_type stdc_count_zeros(generic_value_type value);
```

#### 说明

该函数返回给定数值中 `0` 位的总个数。结果会受到参数大小（位宽）的影响。

#### 返回值

返回 `0` 位的个数。

#### 示例

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = 3490;
    unsigned int count = stdc_count_zeros_ui(value);

    printf("%u\n", count);

    unsigned long long value2 = 123456;
    auto count2 = stdc_count_zeros(value2);

    printf("%u\n", count2);
}
```

#### 另见

`stdc_count_ones()`、`stdc_leading_zeros()`、`stdc_trailing_zeros()`

---

## `stdc_count_ones()`

统计无符号整数中 `1` 位的个数

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_count_ones_uc(unsigned char value);
unsigned int stdc_count_ones_us(unsigned short value);
unsigned int stdc_count_ones_ui(unsigned int value);
unsigned int stdc_count_ones_ul(unsigned long value);
unsigned int stdc_count_ones_ull(unsigned long long value);

generic_return_type stdc_count_ones(generic_value_type value);
```

#### 说明

该函数返回给定数值中 `1` 位的总个数。结果会受到参数大小（位宽）的影响。

#### 返回值

返回 `1` 位的个数。

#### 示例

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = 3490;
    unsigned int count = stdc_count_ones_ui(value);

    printf("%u\n", count);

    unsigned long long value2 = 123456;
    auto count2 = stdc_count_ones(value2);

    printf("%u\n", count2);
}
```

#### 另见

`stdc_count_zeros()`、`stdc_leading_ones()`、`stdc_trailing_ones()`

---

## `stdc_has_single_bit()`

测试无符号整数是否恰好只有一个位被置为 `1`

#### 概要

C23 新增！

```c
#include <stdbit.h>

bool stdc_has_single_bit_uc(unsigned char value);
bool stdc_has_single_bit_us(unsigned short value);
bool stdc_has_single_bit_ui(unsigned int value);
bool stdc_has_single_bit_ul(unsigned long value);
bool stdc_has_single_bit_ull(unsigned long long value);

bool stdc_has_single_bit(generic_value_type value);
```

#### 说明

如果无符号的 `value` 中恰好只有一个二进制位为 `1`，这些函数就会返回 `true`。

如果返回 `true`，这也意味着该数值是 2 的幂。

#### 返回值

如果 `value` 中恰好只有一个位被置为 `1`，则返回 `true`。

#### 示例

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = 0b0001000;
    unsigned int result = stdc_has_single_bit_ui(value);

    printf("%d\n", result);          // 1

    unsigned long long value2 = 0b000011000
    auto result2 = stdc_has_single_bit(value2);

    printf("%d\n", result2);         // 0
}
```

---

## `stdc_bit_width()`

返回存储给定数值所需的位数

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned int stdc_bit_width_uc(unsigned char value);
unsigned int stdc_bit_width_us(unsigned short value);
unsigned int stdc_bit_width_ui(unsigned int value);
unsigned int stdc_bit_width_ul(unsigned long value);
unsigned int stdc_bit_width_ull(unsigned long long value);

generic_return_type stdc_bit_width(generic_value_type value);
```

#### 说明

给定一个无符号整数值，最少需要多少个二进制位才能存下它？这就是该函数回答的问题。

#### 返回值

返回存储正整数 `value` 所需的位数。如果传入的 `value` 为 `0`，则返回 `0`。

#### 示例

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = 0b0001000;
    unsigned int result = stdc_bit_width_ui(value);

    printf("%d\n", result);          // 4

    unsigned long long value2 = 0b000011010
    auto result2 = stdc_bit_width(value2);

    printf("%d\n", result2);         // 5
}
```

---

## `stdc_bit_floor()`

返回不大于给定数值的最大 2 的幂

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned char stdc_bit_floor_uc(unsigned char value);
unsigned short stdc_bit_floor_us(unsigned short value);
unsigned int stdc_bit_floor_ui(unsigned int value);
unsigned long stdc_bit_floor_ul(unsigned long value);
unsigned long long stdc_bit_floor_ull(unsigned long long value);

generic_value_type stdc_bit_floor(generic_value_type value);
```

#### 说明

该函数返回不大于 `value` 的最大 2 的幂。

换句话说，就是“小于或等于” `value`。

换句话说，就是向下取整到最近的 2 的幂。

换句话说，就是返回一个数中最高位 `1` 所对应的数值。

例如：

| `value` | 返回值 |
| --- | --- |
| `0b101` | `0b100` |
| `0b1000` | `0b1000` |
| `0b100101` | `0b100000` |

#### 返回值

返回不大于 `value` 的最大 2 的幂。如果 `value` 为 `0`，则返回 `0`。

#### 示例

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = 0b0001000;
    unsigned int result = stdc_bit_floor_ui(value);

    printf("%b\n", result);         // 1000

    unsigned long long value2 = 0b000011010
    auto result2 = stdc_bit_floor(value2);

    printf("%b\n", result2);        // 10000
}
```

#### 另见

`stdc_bit_ceil()`

---

## `stdc_bit_ceil()`

返回不小于给定数值的最小 2 的幂

#### 概要

C23 新增！

```c
#include <stdbit.h>

unsigned char stdc_bit_ceil_uc(unsigned char value);
unsigned short stdc_bit_ceil_us(unsigned short value);
unsigned int stdc_bit_ceil_ui(unsigned int value);
unsigned long stdc_bit_ceil_ul(unsigned long value);
unsigned long long stdc_bit_ceil_ull(unsigned long long value);

generic_value_type stdc_bit_ceil(generic_value_type value);
```

#### 说明

该函数返回不小于 `value` 的最小 2 的幂。

换句话说，就是“大于或等于” `value`。

换句话说，就是向上取整到最近的 2 的幂。

例如：

| `value` | 返回值 |
| --- | --- |
| `0b101` | `0b1000` |
| `0b1000` | `0b1000` |
| `0b100101` | `0b1000000` |

如果结果无法容纳在返回类型中，则行为未定义。

#### 返回值

返回不小于 `value` 的最小 2 的幂。

#### 示例

```c
#include <stdio.h>
#include <stdbit.h>

int main(void)
{
    unsigned int value = 0b0001000;
    unsigned int result = stdc_bit_ceil_ui(value);

    printf("%b\n", result);         // 1000

    unsigned long long value2 = 0b000011010
    auto result2 = stdc_bit_ceil(value2);

    printf("%b\n", result2);        // 100000
}
```

#### 另见

`stdc_bit_floor()`

# `<stdbool.h>` 布尔类型

这是一个小巧的头文件，定义了一些方便的布尔宏——如果你真的需要这类玩意儿的话。

| 宏 | 说明 |
| --- | --- |
| `bool` | 布尔类型，展开为 `_Bool` |
| `true` | 真值，展开为 `1` |
| `false` | 假值，展开为 `0` |

还有一个宏我没放进表格里，因为它的名字实在太长，会把表格的对齐全给撑爆：

```c
__bool_true_false_are_defined
```

它展开为 `1`。

## 示例

下面是一个有点土气的示例，用来展示这些宏的用法。

```c
#include <stdio.h>
#include <stdbool.h>

int main(void)
{
    bool x;

    x = (3 > 2);

    if (x == true)
        printf("The universe still makes sense.\n");

    x = false;

    printf("x is now %d\n", x);       // 0
}
```

输出：

```
The universe still makes sense.
x is now 0
```

## `_Bool`？

这个 `_Bool` 到底是怎么回事？他们为什么不直接把它叫做 `bool` 呢？

嗯，当时市面上已经有大量 C 代码自己定义了 `bool` 类型，如果贸然加入一个官方的 `bool`，就会把那些现有的 `typedef` 全搞崩。

不过 C 语言早就保留了所有以下划线加一个大写字母开头的标识符，所以顺理成章地造了一个新的 `_Bool` 类型并沿用了下来。

而如果你确定自己的代码能兼容它，就可以包含这个头文件，享受到这套香喷喷的语法。

关于类型转换再补充一句：与转换成 `int` 不同，在 `_Bool` 中唯一会转换为 `false` 的只有标量零值。任何非零的东西，比如 `-3490`、`0.12` 或者 `NaN`，都会转换为 `true`。

# `<stddef.h>` 若干标准定义

尽管它的名字听起来很标准，但我其实很少见到有人频繁包含这个头文件。

它包含若干类型和宏。

| 名称 | 说明 |
| --- | --- |
| `ptrdiff_t` | 两个指针之差的有符号整数类型 |
| `size_t` | `sizeof` 返回的无符号整数类型 |
| `max_align_t` | 声明具有最大可能对齐要求的类型 |
| `wchar_t` | 宽字符类型 |
| `NULL` | 空指针，也在其他多处定义 |
| `offsetof` | 获取 `struct` 或 `union` 成员的字节偏移量 |

## `ptrdiff_t`

它用来保存两个指针之间的差值。你当然也可以用其他类型来存，但指针相减的结果类型是实现定义的（implementation-defined）；使用 `ptrdiff_t` 可以获得最大限度的可移植性。

```c
#include <stdio.h>
#include <stddef.h>

int main(void)
{
    int cats[100];

    int *f = cats + 20;
    int *g = cats + 60;

    ptrdiff_t d = g - f;     // 差值为 40
```

你可以在整数格式说明符前面加上前缀 `t` 来打印它：

```c
    printf("%td\n", d);     // 打印十进制：40
    printf("%tX\n", d);     // 打印十六进制：28
}
```

## `size_t`

这是 `sizeof` 返回的类型，也在其他不少地方用到。它是一个无符号整数类型。

你可以在 `printf()` 中使用 `z` 前缀来打印它：

```c
#include <stdio.h>
#include <uchar.h>
#include <string.h>
#include <stddef.h>

int main(void)
{
    size_t x;

    x = sizeof(int);

    printf("%zu\n", x);
```

有些函数会将负数强制转换为 `size_t` 作为错误值返回（例如 `mbrtoc16()`）。如果你想把它们按负数打印出来，可以使用 `%zd`：

```c
    char16_t a;
    mbstate_t mbs;
    memset(&mbs, 0, sizeof mbs);

    x = mbrtoc16(&a, "b", 8, &mbs);

    printf("%zd\n", x);
}
```

## `max_align_t`

据我所知，这个类型的存在是为了让你能够在运行时计算当前平台上的最大基本对齐要求[^45]。要是它还有别的用途，请务必发邮件告诉我。

也许在你自己动手写内存分配器之类的东西时会用到它。

```c
#include <stddef.h>
#include <stdio.h>               // 用于 printf()
#include <stdalign.h>            // 用于 alignof

int main(void)
{
    int max = alignof(max_align_t);

    printf("Maximum fundamental alignment: %d\n", max);
}
```

在我的系统上，这段代码会打印：

```
Maximum fundamental alignment: 16
```

另见 `alignas`、`alignof`。

## `wchar_t`

它与 `char` 类似，只不过是用于宽字符（wide character）的。

它是一个整数类型，拥有足够的取值范围，可以为所有受支持的区域设置（locale）中的所有字符保存唯一的值。

数值 `0` 表示宽 NUL 字符。

最后，基本字符集中的字符常量的值将与它们对应的 `wchar_t` 值相同……除非定义了 `__STDC_MB_MIGHT_NEQ_WC__`。

## `offsetof`

如果你有一个 `struct` 或 `union`，可以用它来获取成员字段在该类型中的字节偏移量。

用法如下：

```c
offsetof(type, fieldname);
```

得到的结果值的类型为 `size_t`。

下面是一个打印 `struct` 各字段偏移量的示例：

```c
#include <stdio.h>
#include <stddef.h>

struct foo {
    int a;
    char b;
    char c;
    float d;
};

int main(void)
{
    printf("a: %zu\n", offsetof(struct foo, a));
    printf("b: %zu\n", offsetof(struct foo, b));
    printf("c: %zu\n", offsetof(struct foo, c));
    printf("d: %zu\n", offsetof(struct foo, d));
}
```

在我的系统上，这段代码的输出为：

```
a: 0
b: 4
c: 5
d: 8
```

而且你不能对位域（bitfield）使用 `offsetof`，所以别抱幻想了。

# `<stdint.h>` 更多整数类型

这个头文件让我们能够使用（可能存在的）固定位宽的整数类型，或者至少是位宽不少于指定位数的类型。

它还提供了一些非常好用的宏。

## 特定宽度的整数

这里定义了三大类整数类型，每类都分有符号和无符号两种：

- 恰好具有特定位宽的整数（`int`$N$`_t`、`uint`$N$`_t`）
- 至少具有特定位宽的整数（`int_least`$N$`_t`、`uint_least`$N$`_t`）
- 至少具有特定位宽且尽可能快的整数（`int_fast`$N$`_t`、`uint_fast`$N$`_t`）

在出现 $N$ 的地方，将其替换为具体的位数，通常是 8 的倍数，例如 `uint16_t`。

以下类型保证会被定义：

```c
int_least8_t          uint_least8_t
int_least16_t         uint_least16_t
int_least32_t         uint_least32_t
int_least64_t         uint_least64_t

int_fast8_t           uint_fast8_t
int_fast16_t          uint_fast16_t
int_fast32_t          uint_fast32_t
int_fast64_t          uint_fast64_t
```

其他所有类型都是可选的，但你大概率也会拥有下面这些类型——只要系统本身支持这些位宽、没有填充位（padding）且采用二进制补码（two's-complement）表示，标准就要求提供它们……而 Mac、PC 以及绝大多数其他系统正是如此。简而言之，你十有八九拥有这些类型：

```c
int8_t         uint8_t
int16_t        uint16_t
int32_t        uint32_t
int64_t        uint64_t
```

如果某个实现想要玩得更花哨，也可以支持其他位数。

示例：

```c
#include <stdint.h>

int main(void)
{
    int16_t x = 32;
    int_fast32_t y = 3490;

    // ...
```

## 其他整数类型

这里还有一对可选类型，是能够容纳指针类型的整数类型：

```c
intptr_t
uintptr_t
```

你可以将一个 `void*` 转换为这两种类型之一，然后再转换回来，得到的 `void*` 与原来的比较结果会相等。它的使用场景就是任何出于某种原因需要用整数来表示指针的地方。

此外，还有一对类型，它们的存在就是为了表示你的系统所支持的最大整数类型：

```c
intmax_t
uintmax_t
```

冷知识：你可以用 `"%jd"` 和 `"%ju"` 这两个 `printf()` 格式说明符来打印这两种类型。

在 `<inttypes.h>` 中还有一大堆宏，可以用来打印上面提到的任何类型。

## 宏

以下宏定义了这些类型的最小值和最大值：

```c
INT8_MAX               INT8_MIN                 UINT8_MAX
INT16_MAX              INT16_MIN                UINT16_MAX
INT32_MAX              INT32_MIN                UINT32_MAX
INT64_MAX              INT64_MIN                UINT64_MAX

INT_LEAST8_MAX         INT_LEAST8_MIN           UINT_LEAST8_MAX
INT_LEAST16_MAX        INT_LEAST16_MIN          UINT_LEAST16_MAX
INT_LEAST32_MAX        INT_LEAST32_MIN          UINT_LEAST32_MAX
INT_LEAST64_MAX        INT_LEAST64_MIN          UINT_LEAST64_MAX

INT_FAST8_MAX          INT_FAST8_MIN            UINT_FAST8_MAX
INT_FAST16_MAX         INT_FAST16_MIN           UINT_FAST16_MAX
INT_FAST32_MAX         INT_FAST32_MIN           UINT_FAST32_MAX
INT_FAST64_MAX         INT_FAST64_MIN           UINT_FAST64_MAX

INTMAX_MAX             INTMAX_MIN               UINTMAX_MAX

INTPTR_MAX             INTPTR_MIN               UINTPTR_MAX
```

对于精确位宽的有符号类型，其最小值恰好为 $-(2^(N-1))$，最大值恰好为 $2^(N-1) - 1$。而对于精确位宽的无符号类型，其最大值恰好为 $2^N - 1$。

对于有符号的“least”和“fast”变体，其最小值的符号和绝对值至少为 $-(2^(N-1) - 1)$，最大值至少为 $2^(N-1) - 1$。而对于无符号类型，其最大值至少为 $2^N - 1$。

`INTMAX_MAX` 至少为 $2^63 - 1$，`INTMAX_MIN` 在符号和绝对值上至少为 $-(2^63 - 1)$。而 `UINTMAX_MAX` 至少为 $2^64 - 1$。

最后，`INTPTR_MAX` 至少为 $2^15 - 1$，`INTPTR_MIN` 在符号和绝对值上至少为 $-(2^15 - 1)$。而 `UINTPTR_MAX` 至少为 $2^16 - 1$。

## 其他限制宏

`<inttypes.h>` 中还有一批类型的取值限制也定义在这里。（`<inttypes.h>` 会包含 `<stdint.h>`。）

| 宏 | 说明 |
| --- | --- |
| `PTRDIFF_MIN` | `ptrdiff_t` 的最小值 |
| `PTRDIFF_MAX` | `ptrdiff_t` 的最大值 |
| `SIG_ATOMIC_MIN` | `sig_atomic_t` 的最小值 |
| `SIG_ATOMIC_MAX` | `sig_atomic_t` 的最大值 |
| `SIZE_MAX` | `size_t` 的最大值 |
| `WCHAR_MIN` | `wchar_t` 的最小值 |
| `WCHAR_MAX` | `wchar_t` 的最大值 |
| `WINT_MIN` | `wint_t` 的最小值 |
| `WINT_MAX` | `wint_t` 的最大值 |

规范指出，`PTRDIFF_MIN` 的绝对值至少为 `-65535`。而 `PTRDIFF_MAX` 和 `SIZE_MAX` 至少为 `65535`。

`SIG_ATOMIC_MIN` 和 `MAX` 要么是 `-127` 和 `127`（如果它是有符号的），要么是 `0` 和 `255`（如果它是无符号的）。

`WCHAR_MIN` 和 `MAX` 同理。

`WINT_MIN` 和 `MAX` 要么是 `-32767` 和 `32767`（如果它是有符号的），要么是 `0` 和 `65535`（如果它是无符号的）。

## 用于声明常量的宏

如果你还记得的话，你可以为整数常量指定类型：

```c
int x = 12;
long int y = 12L;
unsigned long long int z = 12ULL;
```

你可以使用宏 `INT`$N$`_C()` 和 `UINT`$N$`_C()`（原文作 `UINT`$N$`()`），其中 $N$ 为 `8`、`16`、`32` 或 `64`。

```c
uint_least16_t x = INT16_C(3490);
uint_least64_t y = INT64_C(1122334455);
```

它们的一组变体是 `INTMAX_C()` 和 `UINTMAX_C()`。它们会生成适合存储在 `intmax_t` 或 `uintmax_t` 中的常量。

```c
intmax_t x = INTMAX_C(3490);
uintmax_t x = UINTMAX_C(1122334455);
```

# `<stdio.h>` 标准输入输出库

| 函数 | 说明 |
| --- | --- |
| `clearerr()` | 清除 `feof` 和 `ferror` 状态标志 |
| `fclose()` | 关闭已打开的文件 |
| `feof()` | 返回文件结束（end-of-file）状态 |
| `ferror()` | 返回文件错误状态 |
| `fflush()` | 将所有缓冲的输出刷新到文件 |
| `fgetc()` | 从文件中读取一个字符 |
| `fgetpos()` | 获取文件 I/O 位置 |
| `fgets()` | 从文件中读取一行 |
| `fopen()` | 打开文件 |
| `fprintf()` | 向文件打印格式化输出 |
| `fputc()` | 向文件打印一个字符 |
| `fputs()` | 向文件打印一个字符串 |
| `fread()` | 从文件中读取二进制数据 |
| `freopen()` | 更改与流关联的文件 |
| `fscanf()` | 从文件中读取格式化输入 |
| `fseek()` | 设置文件 I/O 位置 |
| `fsetpos()` | 设置文件 I/O 位置 |
| `ftell()` | 获取文件 I/O 位置 |
| `fwrite()` | 向文件写入二进制数据 |
| `getc()` | 从 `stdin` 获取一个字符 |
| `getchar()` | 从 `stdin` 获取一个字符 |
| `gets()` | 从 `stdin` 获取一个字符串（已在 C11 中移除） |
| `perror()` | 打印人类可读格式的错误信息 |
| `printf()` | 向 `stdout` 打印格式化输出 |
| `putc()` | 向 `stdout` 打印一个字符 |
| `putchar()` | 向 `stdout` 打印一个字符 |
| `puts()` | 向 `stdout` 打印一个字符串 |
| `remove()` | 从磁盘删除文件 |
| `rename()` | 在磁盘上重命名或移动文件 |
| `rewind()` | 将 I/O 位置重置到文件开头 |
| `scanf()` | 从 `stdin` 读取格式化输入 |
| `setbuf()` | 配置 I/O 操作的缓冲方式 |
| `setvbuf()` | 配置 I/O 操作的缓冲方式 |
| `snprintf()` | 向字符串打印长度受限的格式化输出 |
| `sprintf()` | 向字符串打印格式化输出 |
| `sscanf()` | 从字符串读取格式化输入 |
| `tmpfile()` | 创建临时文件 |
| `tmpnam()` | 为临时文件生成唯一文件名 |
| `ungetc()` | 将一个字符推回输入流 |
| `vfprintf()` | 可变参数版：向文件打印格式化输出 |
| `vfscanf()` | 可变参数版：从文件读取格式化输入 |
| `vprintf()` | 可变参数版：向 `stdout` 打印格式化输出 |
| `vscanf()` | 可变参数版：从 `stdin` 读取格式化输入 |
| `vsnprintf()` | 可变参数版：向字符串打印长度受限的格式化输出 |
| `vsprintf()` | 可变参数版：向字符串打印格式化输出 |
| `vsscanf()` | 可变参数版：从字符串读取格式化输入 |

在整个标准 C 库中，最基础的库当属标准 I/O 库。它用于读写文件。看得出来，你对此激动不已。

那我就继续啦。它也用于读写控制台，正如我们已经多次见过的 `printf()` 函数那样。

（偷偷告诉你一个小秘密——在各种操作系统底层，许许多多东西本质上都是文件，控制台也不例外。“在 Unix 中，一切皆文件！” :-) ）

你大概会想要这些可用函数的原型吧？要想把这些好东西弄到手，只需包含 `stdio.h` 即可。

言归正传，在文件 I/O 方面，我们能干各种酷炫的事情。**测谎仪警报响起**。好吧好吧，我们在文件 I/O 方面能干各种事情。基本套路如下：

1. 使用 `fopen()` 获取一个指向 `FILE*` 类型文件结构的指针。接下来很多其他文件 I/O 调用都要传入这个指针。
1. 使用其他一些文件调用，例如 `fscanf()`、`fgets()`、`fprintf()` 等，传入由 `fopen()` 返回的 `FILE*`。
1. 用完之后，传入该 `FILE*` 调用 `fclose()`。这样就告诉操作系统你彻底用完这个文件了，概不反悔。

`FILE*` 里到底装了什么？嗯，你可能已经猜到了，它指向一个结构体，里面包含有关文件当前读写位置、文件是如何打开的之类的各种信息。不过老实说，谁在乎呢？没人在乎，真的。对你这个程序员来说，`FILE` 结构体是不透明的；也就是说，你不需要知道里面有什么，甚至根本不想知道里面有什么。你只需要把它传给其他标准 I/O 函数，它们自己知道该怎么做。

这一点其实相当重要：千万别去瞎折腾 `FILE` 结构体里的成员。它在不同系统上甚至长得都不一样，你要是去碰它，写出来的代码会毫无可移植性。

关于标准 I/O 库还有一件事要提一下：许多操作文件的函数名都带有一个 `f` 前缀，而操作控制台的同类函数则会把 `f` 去掉。比方说，如果你想打印到控制台，就用 `printf()`；如果想打印到文件，就用 `fprintf()`，明白了吧？

等等！既然在 Unix 里一切皆文件，往控制台写数据在底层就跟往文件写数据一样，那为什么还要弄两个函数呢？答案：更方便。但更重要的是，控制台有没有对应的 `FILE*` 可供我们使用呢？答案：**有！**

事实上，只要你包含了 `stdio.h`，就有整整三个（数一数！）特殊的 `FILE*` 任你差遣。一个用于输入，两个用于输出。

这好像不太公平啊——凭什么输出有两个文件，输入却只有一个？

别急着下结论，我们先来看看它们：

| 流 | 说明 |
| --- | --- |
| `stdin` | 来自控制台的输入。 |
| `stdout` | 输出到控制台。 |
| `stderr` | 通过错误文件流输出到控制台。 |

所以标准输入（`stdin`）默认就是你在键盘上敲的内容。如果你愿意，完全可以像这样在 `fscanf()` 里使用它：

```c
/* 这一行： */
scanf("%d", &x);

/* 跟这一行完全一样： */
fscanf(stdin, "%d", &x);
```

`stdout` 也是同理：

```c
printf("Hello, world!\n");
fprintf(stdout, "Hello, world!\n"); /* 与上一行相同！ */
```

那这个 `stderr` 又是什么玩意儿？往里面输出会发生什么？嗯，一般来说它也会像 `stdout` 一样输出到控制台，但人们专门用它来输出错误信息。为什么呢？因为在许多系统上，你可以从命令行将程序的输出重定向到文件中……而有时候你只想把错误输出单独拎出来看。所以如果一个程序表现良好，把所有错误信息都写到 `stderr`，用户就可以只把 `stderr` 重定向到文件里，专门查看报错。作为程序员，这样做真的很贴心。

最后，这些函数中有很多返回的是 `int`，而不是你可能以为的 `char`。这是因为函数既可能返回一个字符，也可能返回文件结束标志（`EOF`），而 `EOF` 可能是一个整数。如果你拿到的返回值不是 `EOF`，就可以放心地把结果存进 `char` 里。

## `remove()`

**删除文件**

#### 概要

```c
#include <stdio.h>

int remove(const char *filename);
```

#### 说明

从文件系统中移除指定的文件。就是把它删掉，没什么神奇的。只需调用这个函数，顺便献祭一只小鸡，你要删的文件就会灰飞烟灭。

#### 返回值

成功时返回 0，出错时返回 `-1`，并设置 `errno`。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    char *filename = "evidence.txt";

    remove(filename);
}
```

#### 另见

`rename()`

---

## `rename()`

**重命名文件，并可选择将其移动到新位置**

#### 概要

```c
#include <stdio.h>

int rename(const char *old, const char *new);
```

#### 说明

将文件 `old` 重命名为 `new`。如果你看腻了文件的旧名字、想换换口味，就用这个函数吧。有时候仅仅给文件改个名就能让它们焕然一新，比全都换新文件省钱多了！

这个函数还有个很酷的用法：只要给新名字指定一个不同的路径，就能把文件从一个目录移动到另一个目录。

#### 返回值

成功时返回 0，出错时返回 `-1`，并设置 `errno`。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    // 重命名文件
    rename("foo", "bar");

    // 重命名并移动到另一个目录：
    rename("/home/beej/evidence.txt", "/tmp/nothing.txt");
}
```

#### 另见

`remove()`

---

## `tmpfile()`

**创建临时文件**

#### 概要

```c
#include <stdio.h>

FILE *tmpfile(void);
```

#### 说明

这是个非常巧妙的小函数，它会为你创建并打开一个临时文件，并返回一个可供使用的 `FILE*`。文件以 `"r+b"` 模式打开，因此适合读、写以及处理二进制数据。

借助一点小魔法，这个临时文件在被 `close()` 或者程序退出时会自动删除。（具体来说，用 Unix 的术语讲，`tmpfile()` 在打开文件后立刻对其进行 unlink[^46] 操作。这意味着它已经做好从磁盘删除的准备，但因为你的进程还打开着它，所以它仍然存在。一旦你的进程退出，所有打开的文件都会关闭，这个临时文件便随之消散在虚空之中。）

#### 返回值

该函数在成功时返回一个已打开的 `FILE*`，失败时返回 `NULL`。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    FILE *temp;
    char s[128];

    temp = tmpfile();

    fprintf(temp, "What is the frequency, Alexander?\n");

    rewind(temp);  // 回到文件开头

    fscanf(temp, "%s", s);  // 再把它读出来

    fclose(temp);  // 关闭（并神奇地删除）
}
```

#### 另见

`fopen()`、`fclose()`、`tmpnam()`

---

## `tmpnam()`

**为临时文件生成唯一文件名**

#### 概要

```c
#include <stdio.h>

char *tmpnam(char *s);
```

#### 说明

这个函数会仔仔细细地扫视一遍你系统上已有的文件，然后想出一个适合用作临时文件的唯一新文件名。

假设你有个程序需要暂时存点数据，于是你创建了一个临时文件来放这些数据，等程序运行完再删掉。现在设想一下，你把这个文件起名为 `foo.txt`。这本来挺好，可万一用户在运行你程序的目录里本来就有一个叫 `foo.txt` 的文件呢？你会把人家的文件覆盖掉，人家会气急败坏，然后缠你一辈子。你肯定不想那样，对吧？

好吧，你变聪明了，决定把文件放到 `/tmp` 里，这样就不会覆盖任何重要内容。可等等！万一有另一个用户同时也在运行你的程序，你们俩都想用那个文件名呢？或者万一别的程序已经创建了那个文件呢？

瞧，只要用 `tmpnam()` 获取一个安全且现成可用的文件名，所有这些吓人的问题就都能彻底避免。

那该怎么用呢？有两种绝妙的用法。第一种，你可以声明一个数组（或者用 `malloc()` 分配——随你便），大小足够装下临时文件名。多大的数组才够呢？幸好标准已经为你定义好了一个宏 `L_tmpnam`，数组必须有这么大。

第二种用法：直接给文件名参数传 `NULL`。`tmpnam()` 会把临时文件名存到一个静态数组里，并返回指向该数组的指针。后续再传入 `NULL` 调用时会覆盖这个静态数组，所以在再次调用 `tmpnam()` 之前，务必确保你已经用完它了。

再次提醒，这个函数只是帮你生成一个文件名。之后还得由你自己调用 `fopen()` 去打开并使用这个文件。

再补充一点：有些编译器会发出警告，不建议使用 `tmpnam()`，因为某些系统提供了更好的函数（比如 Unix 函数 `mkstemp()`）。你可以查一下本地文档，看看有没有更好的选择。Linux 文档甚至直接放出狠话：“永远不要使用此函数。请改用 `mkstemp()`。”

不过，我就偏要当个讨厌鬼，不讲 `mkstemp()`[^47]，因为它不在我写的这份标准里。略略略。

宏 `TMP_MAX` 保存了 `tmpnam()` 能够生成的唯一文件名的数量。讽刺的是，它其实是这类文件名的**最小**保证数量。

#### 返回值

返回指向临时文件名的指针。它要么指向你传入的字符串，要么（如果你传入了 `NULL`）指向内部的静态存储区。出错时（比如找不到任何唯一的临时文件名），`tmpnam()` 返回 `NULL`。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    char filename[L_tmpnam];
    char *another_filename;

    if (tmpnam(filename) != NULL)
        printf("We got a temp file name: \"%s\"\n", filename);
    else
        printf("Something went wrong, and we got nothing!\n");

    another_filename = tmpnam(NULL);

    printf("We got another temp file name: \"%s\"\n", another_filename);
    printf("And we didn't error check it because we're too lazy!\n");
}
```

在我的 Linux 系统上，这段代码生成如下输出：

```text
We got a temp file name: "/tmp/filew9PMuZ"
We got another temp file name: "/tmp/fileOwrgPO"
And we didn't error check it because we're too lazy!
```

#### 另见

`fopen()`、`tmpfile()`

---

## `fclose()`

**`fopen()` 的反操作——用完文件后将其关闭以释放系统资源**

#### 概要

```c
#include <stdio.h>

int fclose(FILE *stream);
```

#### 说明

当你打开一个文件时，系统会腾出一些资源来维护该已打开文件的相关信息。系统通常一次只能打开有限数量的文件。无论如何，**正确的做法**都是在用完文件后将其关闭，以便释放系统资源。

此外，你写入文件的数据，可能要等到文件关闭之后才会真正落盘。（你可以调用 `fflush()` 强制立即写入。）

当你的程序正常退出时，它会自动帮你关闭所有已打开的文件。但很多时候，你的程序会长时间运行，最好还是提前把文件关掉。不管怎么说，打开了文件却不关闭会让你显得很不专业。所以，用完文件后一定要记得 `fclose()` 哦！

#### 返回值

成功时返回 `0`。通常没人会去检查这个。出错时返回 `EOF`。通常也没人会去检查这个。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    FILE *fp;

    fp = fopen("spoon.txt", "r");

    if (fp == NULL) {
        printf("Error opening file\n");
    } else {
        printf("Opened file just fine!\n");
        fclose(fp);  // 大功告成！
    }
}
```

#### 另见

`fopen()`

---

## `fflush()`

**立即处理流中所有已缓冲的 I/O**

#### 概要

```c
#include <stdio.h>

int fflush(FILE *stream);
```

#### 说明

正如 `setvbuf()` 一节所提到的，当你进行标准 I/O 操作时，数据通常会先暂存在缓冲区里，直到读入/输出一整行、缓冲区满了或者文件关闭时才真正处理。不过有时候，你真的希望输出就在此刻立刻发生，而不是赖在缓冲区里等着。你可以调用 `fflush()` 来强制实现这一点。

缓冲的好处是，操作系统不必在你每次调用 `fprintf()` 时都去读写磁盘。缺点则是，如果你在调用 `fprintf()` 之后马上去看磁盘上的文件，它可能压根还没写进去。（“我明明调用了 `fputs()`，可文件还是零字节！为什么？！”）在几乎所有情况下，缓冲的优点都远远大于缺点；至于那些例外情况，就用 `fflush()` 吧。

请注意，按照规范，`fflush()` 仅设计用于输出流。如果你试着对输入流调用它会发生什么？请用你最阴森的嗓音念出来：**天晓得哇哇哇哇！**

#### 返回值

成功时，`fflush()` 返回零。如果发生错误，则返回 `EOF` 并为该流设置错误状态（参见 `ferror()`）。

#### 示例

在这个示例中，我们要用到回车符 `'\r'`。它和换行符（`'\n'`）类似，只不过不会跳到下一行，而是直接回到当前行的开头。

我们要做一个像许多命令行程序那样的简易文本状态栏。它会在同一行上不断覆写自己，从 10 倒数到 0。

这里有什么玄机？又和 `fflush()` 有什么关系呢？玄机在于，终端很可能是“行缓冲”的（详见 `setvbuf()` 一节），意思是除非打印出换行符，否则它根本不会把任何东西显示出来。但我们这里不打印换行符，只打印回车符，所以需要一种方法来强制在留在同一行的情况下立即产生输出。没错，就是 `fflush()`！

```c
#include <stdio.h>
#include <threads.h>

void sleep_seconds(int s)
{
    thrd_sleep(&(struct timespec){.tv_sec=s}, NULL);
}

int main(void)
{
    int count;

    for(count = 10; count >= 0; count--) {
        printf("\rSeconds until launch: "); // 以回车符开头
        if (count > 0)
            printf("%2d", count);
        else
            printf("blastoff!\n");

        // 立刻强制输出！！
        fflush(stdout);

        sleep_seconds(1);
    }
}
```

#### 另见

`setbuf()`、`setvbuf()`

---

## `fopen()`

**打开文件以进行读取或写入**

#### 概要

```c
#include <stdio.h>

FILE *fopen(const char *path, const char *mode);
```

#### 说明

`fopen()` 用于打开一个文件以进行读取或写入。

参数 `path` 可以是目标文件的相对路径或完整限定路径及文件名。

参数 `mode` 告诉 `fopen()` 如何打开文件（读、写或两者兼有），以及它是否为二进制文件。可用的模式如下：

| 模式 | 说明 |
| --- | --- |
| `r` | 以读取方式打开文件（只读）。 |
| `w` | 以写入方式打开文件（只写）。如果文件不存在，则创建该文件。 |
| `r+` | 以读写方式打开文件。该文件必须已经存在。 |
| `w+` | 以读写方式打开文件。如果文件不存在，则创建该文件。 |
| `a` | 以追加方式打开文件。这就像以写入方式打开文件，但它会把文件指针定位到文件末尾，因此下一次写入会追加到末尾。如果文件不存在，则创建该文件。 |
| `a+` | 以读和追加方式打开文件。如果文件不存在，则创建该文件。 |

以上任何模式都可以在末尾加上字母 `"b"`，例如 `"wb"`（“写入二进制”），以表明所操作的文件是二进制文件。（这里的“二进制”通常是指文件包含非字母数字字符，在人眼看来像乱码一样。）许多系统（如 Unix）并不区分二进制文件和非二进制文件，因此 `"b"` 是多余的。不过如果你的数据确实是二进制的，加上 `"b"` 也没什么坏处，而且如果有人要把你的代码移植到其他系统，这可能会帮上大忙。

宏 `FOPEN_MAX` 告诉你一次（至少）能同时打开多少个流。

宏 `FILENAME_MAX` 告诉你合法文件名的最大长度是多少。可别起太疯的名字哦。

#### 返回值

`fopen()` 返回一个 `FILE*`，可用于后续的文件相关调用。

如果出了什么差错（例如你试图以只读方式打开一个不存在的文件），`fopen()` 将返回 `NULL`。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    FILE *fp;

    fp = fopen("spoon.txt", "r");

    if (fp == NULL) {
        printf("Error opening file\n");
    } else {
        printf("Opened file just fine!\n");
        fclose(fp);  // 大功告成！
    }
}
```

#### 另见

`fclose()`、`freopen()`

---

## `freopen()`

**重新打开一个现有的 `FILE*`，将其关联到新路径**

#### 概要

```c
#include <stdio.h>

FILE *freopen(const char *filename, const char *mode, FILE *stream);
```

#### 说明

假设你已经有一个打开着的 `FILE*` 流，但你突然想让它改用另一个文件而不是当前这个。你可以用 `freopen()` 以新文件“重新打开”这个流。

究竟为什么会有人想这么干呢？嗯，最常见的原因是：你有一个通常从 `stdin` 读取数据的程序，但现在你想让它改成从文件读取。你不必把代码里所有的 `scanf()` 全改成 `fscanf()`，只需把 `stdin` 重新打开到你想读的文件上就行了。

某些系统还允许另一种用法：给 `filename` 传入 `NULL`，同时为 `stream` 指定一个新模式。举个例子，这样你就可以把一个文件从 `"r+"`（读写）改成单纯的 `"r"`（只读）。具体哪些模式可以更改取决于实现。

当你调用 `freopen()` 时，旧流会被关闭。除此之外，该函数的行为与标准 `fopen()` 完全相同。

#### 返回值

如果一切顺利，`freopen()` 返回 `stream`。

如果出了什么差错（例如你试图以只读方式打开一个不存在的文件），`freopen()` 将返回 `NULL`。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    int i, i2;

    scanf("%d", &i);  // 从 stdin 读取 i

    // 现在将 stdin 改为指向文件而非键盘
    freopen("someints.txt", "r", stdin);

    scanf("%d", &i2); // 现在这里会从文件 "someints.txt" 读取

    printf("Hello, world!\n"); // 打印到屏幕

    // 将 stdout 改为输出到文件而非终端：
    freopen("output.txt", "w", stdout);

    printf("This goes to the file \"output.txt\"\n");

    // 某些系统允许这样做——你可以更改文件的打开模式：
    freopen(NULL, "wb", stdout);  // 从 "w" 改为 "wb"
}
```

#### 另见

`fclose()`、`fopen()`

---

## `setbuf()`、`setvbuf()`

**配置标准 I/O 操作的缓冲方式**

#### 概要

```c
#include <stdio.h>

void setbuf(FILE *stream, char *buf);

int setvbuf(FILE *stream, char *buf, int mode, size_t size);
```

#### 说明

现在请做好心理准备，因为接下来这事儿可能会让你有点意外：当你调用 `printf()`、`fprintf()` 或其他类似 I/O 函数时，它们通常并不会**立刻**生效。为了提高效率，顺便也为了惹恼你，`FILE*` 流上的 I/O 会先被妥善地缓冲起来，直到满足特定条件时才会真正执行实际的 I/O 操作。`setbuf()` 和 `setvbuf()` 这两个函数允许你改变这些条件以及缓冲行为。

那么都有哪些不同的缓冲行为呢？最庞大的一种叫“全缓冲”，所有 I/O 都会存放在一个大缓冲区里，直到缓冲区满，然后一次性倾倒到磁盘（或随便什么文件）中。次之的是“行缓冲”；采用行缓冲时，I/O 会按行攒起来（直到遇到换行符 `'\n'`），然后再处理这一行。最后是“无缓冲”，意思是每次调用标准 I/O 函数都会立刻处理 I/O。

你可能早就见过并且纳闷过，为什么调用了一次又一次 `putchar()` 却看不到任何输出，直到调用 `putchar('\n')` 才蹦出来；没错——`stdout` 就是行缓冲的！

既然 `setbuf()` 只是 `setvbuf()` 的简化版，我们就先讲 `setvbuf()`。

`stream` 是你想修改的 `FILE*`。标准规定，你必须在对该流执行任何 I/O 操作**之前**调用 `setvbuf()`，否则到时候可能就太晚了。

下一个参数 `buf` 允许你自行提供缓冲区空间（用 `malloc()` 分配，或者直接用一个 `char` 数组）来进行缓冲。如果你不想自己折腾，直接把 `buf` 设为 `NULL` 就行。

现在来到这个函数的重头戏：`mode` 允许你选择想在这个 `stream` 上使用哪种缓冲方式。将其设为以下值之一：

| 模式 | 说明 |
| --- | --- |
| `_IOFBF` | `stream` 将采用全缓冲。 |
| `_IOLBF` | `stream` 将采用行缓冲。 |
| `_IONBF` | `stream` 将采用无缓冲。 |

最后，`size` 参数是你为 `buf` 传入的数组的大小……除非你给 `buf` 传了 `NULL`，这种情况下它会把现有缓冲区的大小调整为你指定的尺寸。

那么这个低配版函数 `setbuf()` 又怎么样呢？它就相当于用某些特定参数去调用 `setvbuf()`，只不过 `setbuf()` 没有返回值。下面的示例展示了它们的等价关系：

```c
// 这两行是等价的：
setbuf(stream, buf);
setvbuf(stream, buf, _IOFBF, BUFSIZ); // 全缓冲

// 这两行也是等价的：
setbuf(stream, NULL);
setvbuf(stream, NULL, _IONBF, BUFSIZ); // 无缓冲
```

#### 返回值

`setvbuf()` 成功时返回零，失败时返回非零值。`setbuf()` 没有返回值。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    FILE *fp;
    char lineBuf[1024];

    fp = fopen("somefile.txt", "w");
    setvbuf(fp, lineBuf, _IOLBF, 1024); // 设置为行缓冲
    fprintf(fp, "You won't see this in the file yet. ");
    fprintf(fp, "But now you will because of this newline.\n");
    fclose(fp);

    fp = fopen("anotherfile.txt", "w");
    setbuf(fp, NULL); // 设置为无缓冲
    fprintf(fp, "You will see this in the file now.");
    fclose(fp);
}
```

#### 另见

`fflush()`

---

## `printf()`、`fprintf()`、`sprintf()`、`snprintf()`

**将格式化字符串打印到控制台或文件**

#### 概要

```c
#include <stdio.h>

int printf(const char *format, ...);

int fprintf(FILE *stream, const char *format, ...);

int sprintf(char * restrict s, const char * restrict format, ...);

int snprintf(char * restrict s, size_t n, const char * restrict format, ...);
```

#### 说明

这些函数用于将格式化输出打印到各种目标位置。

| 函数 | 输出目标 |
| --- | --- |
| `printf()` | 打印到控制台（默认通常为屏幕）。 |
| `fprintf()` | 打印到文件。 |
| `sprintf()` | 打印到字符串。 |
| `snprintf()` | 打印到字符串（安全版本）。 |

它们之间唯一的区别在于你在 `format` 字符串之前传入的前导参数。

| 函数 | 在 `format` 之前传入的参数 |
| --- | --- |
| `printf()` | `format` 之前不传任何参数。 |
| `fprintf()` | 传入一个 `FILE*`。 |
| `sprintf()` | 传入一个指向目标缓冲区的 `char*`。 |
| `snprintf()` | 传入一个指向目标缓冲区的 `char*` 以及最大缓冲区长度。 |

`printf()` 函数堪称史上最灵活的输出系统之一，极具传奇色彩。它在某些地方也可能显得有点怪异，最明显的就是格式字符串。我们在这里一步一步来。

理解格式字符串最简单的方式是：它会原样打印字符串中的所有内容，除非某个字符前面带有一个百分号（`%`）。魔法就在这时发生：`printf()` 参数列表中的下一个参数会按照这个百分号代码所描述的方式被打印出来。这些百分号代码称为**格式说明符**（format specifier）。

以下是最常用的格式说明符。

| 说明符 | 说明 |
| --- | --- |
| `%d` | 将下一个参数按有符号十进制数打印，例如 `3490`。用这种方式打印的参数应当是 `int`，或者会被提升为 `int` 的类型。 |
| `%f` | 将下一个参数按有符号浮点数打印，例如 `3.14159`。用这种方式打印的参数应当是 `double`，或者会被提升为 `double` 的类型。 |
| `%c` | 将下一个参数按字符打印，例如 `'B'`。用这种方式打印的参数应当是 `char` 及其变体。 |
| `%s` | 将下一个参数按字符串打印，例如 `"Did you remember your mittens?"`。用这种方式打印的参数应当是 `char*` 或 `char[]`。 |
| `%%` | 不转换任何参数，只打印一个普普通通的百分号。这就是用 `printf()` 打印 `%` 的方法。 |

以上就是基础知识。稍后我会给你介绍更多格式说明符，不过在那之前我们先拓展一下广度。实际上，你在百分号后面还能指定许多其他东西。

首先，你可以在里面放一个**字段宽度**（field width）——这是一个数字，用来告诉 `printf()` 在打印的值的一侧或另一侧补上多少个空格。这能帮你把内容排成整齐的列。如果数字是负数，结果就会变成左对齐而不是右对齐。例如：

```c
printf("%10d", x);  /* 在 10 个字符宽的字段中右对齐打印 X */
printf("%-10d", x); /* 在 10 个字符宽的字段中左对齐打印 X */
```

如果你事先不知道字段宽度，可以施展一点小功夫，直接从紧挨着该参数之前的参数列表里获取它。具体做法是：请将您的座椅靠背调直，收起小桌板。系好安全带的方式是将——咳咳。我最近坐飞机好像坐得太多了。完全忽略这个毫无用处的事实吧，你可以在宽度的位置放一个 `*` 来指定动态字段宽度。如果您不愿意或无法履行此项职责，请通知空乘人员，我们将为您重新安排座位。

```c
int width = 12;
int value = 3490;

printf("%*d\n", width, value);
```

如果你想用零来填充，还可以在数字前面放一个 `"0"`：

```c
int x = 17;
printf("%05d", x); /* "00017" */
```

说到浮点数，你还可以通过写成 `"x.y"` 形式的字段宽度来指定要打印多少位小数，其中 `x` 是字段宽度（如果你只想刚好够宽，可以省略它），`y` 是小数点后要打印的位数：

```c
float f = 3.1415926535;

printf("%.2f", f);  /* "3.14" */
printf("%7.3f", f); /* "  3.141" <-- 总宽 7 个字符 */
```

好，上面这些绝对是 `printf()` 最常见的用法，不过接下来让我们做到全面覆盖。

### 格式说明符的布局

严格来说，格式说明符由以下部分按顺序组成：

1. `%`，后面紧跟……
1. 可选：零个或多个标志（flags），例如左对齐、前导零等。
1. 可选：字段宽度（field width），即输出字段应当有多宽。
1. 可选：精度（precision），或者说要打印多少位小数。
1. 可选：长度修饰符（length modifier），用于打印比 `int` 或 `double` 更大（或更小）的类型。
1. 转换说明符（conversion specifier），例如 `d`、`f` 等。

简而言之，整个格式说明符的布局如下所示：

```text
%[flags][fieldwidth][.precision][lengthmodifier]conversionspecifier
```

还有比这更简单的吗？

### 转换说明符

我们先来聊聊转换说明符。下面每一项都指明了它能打印什么类型，但它同样可以打印任何会被提升为该类型的东西。例如，`%d` 可以打印 `int`、`short` 和 `char`。

二进制说明符是 C23 新增的！

| 转换说明符 | 说明 |
| --- | --- |
| `d` | 将 `int` 参数打印为十进制数。 |
| `i` | 与 `d` 相同。 |
| `b` | 将 `unsigned int` 打印为二进制（2 进制）。 |
| `B` | 与 `b` 相同，但替代形式（alternate form）不同，见下文。 |
| `o` | 将 `unsigned int` 打印为八进制（8 进制）。 |
| `u` | 将 `unsigned int` 打印为十进制。 |
| `x` | 用小写字母将 `unsigned int` 打印为十六进制。 |
| `X` | 用大写字母将 `unsigned int` 打印为十六进制；另请注意下文的替代形式。 |
| `f` | 以十进制表示法打印 `double`。无穷大打印为 `infinity` 或 `inf`，NaN 打印为 `nan`，它们都可能带有前导负号。 |
| `F` | 与 `f` 相同，但以全大写打印 `INFINITY`、`INF` 或 `NAN`。 |
| `e` | 以科学计数法打印数字，例如 `1.234e56`。无穷大和 NaN 的处理方式与 `f` 相同。 |
| `E` | 与 `e` 类似，但以大写打印指数 `E`（以及无穷大和 NaN）。 |
| `g` | 小数字按 `f` 打印，大数字按 `e` 打印。见下文说明。 |
| `G` | 小数字按 `F` 打印，大数字按 `E` 打印。见下文说明。 |
| `a` | 以十六进制形式 `0xh.hhhhpd` 打印 `double`，其中 `h` 是小写十六进制数字，`d` 是以 2 为底的十进制指数。无穷大和 NaN 采用 `f` 的形式。详见下文。 |
| `A` | 与 `a` 类似，但全部使用大写。 |
| `c` | 将 `int` 参数转换为 `unsigned char` 并按字符打印。 |
| `s` | 打印从给定 `char*` 开始的字符串。 |
| `p` | 将 `void*` 打印为一个数字，通常是数值地址，可能以十六进制表示。 |
| `n` | 将迄今为止已写入的字符数存入给定的 `int*` 中。不打印任何内容。见下文。 |
| `%` | 打印一个字面量百分号。 |

#### 关于 `%a` 和 `%A` 的说明

以十六进制形式打印浮点数时，小数点前有一位数字，其余数字输出到指定精度为止。

```c
double pi = 3.14159265358979;

printf("%.3a\n", pi); // 0x1.922p+1
```

C 可以自行选择前导数字，以确保后续数字按 4 位边界对齐。

如果省略了精度，且宏 `FLT_RADIX` 是 2 的幂，则会使用足够的精度来精确表示该数值。如果 `FLT_RADIX` 不是 2 的幂，则会使用足够的精度来区分任意两个不同的浮点值。

如果精度为 0 且未指定 `#` 标志，则省略小数点。

#### 关于 `%g` 和 `%G` 的说明

它们的要点是：当数值过于“极端”时采用科学计数法，否则采用常规十进制表示法。

具体是按 `%f` 还是按 `%e` 打印取决于若干因素：

如果数值的指数大于或等于 `-4` 且精度大于该指数，则使用 `%f`。在这种情况下，精度会按照 $p = p - (x + 1)$ 进行转换，其中 $p$ 是指定的精度，$x$ 是指数。

否则使用 `%e`，精度变为 $p - 1$。

小数部分末尾的零会被去掉。如果小数部分已经没有数字了，小数点也会一并去掉。除非指定了 `#` 标志，否则均按此规则处理。

#### 关于 `%n` 的说明

这个说明符既酷炫又特别，而且很少用到。它实际上不打印任何东西，而是将迄今为止已打印的字符数存入参数列表中的下一个指针参数所指向的位置。

```c
int numChars;
float a = 3.14159;
int b = 3490;

printf("%f %d%n\n", a, b, &numChars);
printf("The above line contains %d characters.\n", numChars);
```

上面的示例会打印出 `a` 和 `b` 的值，然后将迄今为止已打印的字符数存入变量 `numChars`。下一次调用 `printf()` 会打印出该结果。

```text
3.141590 3490
The above line contains 13 characters
```

### 长度修饰符

如果你愿意，可以在每个转换说明符前面加上一个长度修饰符。大多数格式说明符默认作用于 `int` 或 `double` 类型，但如果你想要更大或更小的类型呢？这就是长度修饰符派上用场的地方。

例如，你可以用 `ll` 修饰符打印一个 `long long int`：

```c
long long int x = 3490;

printf("%lld\n", x); // 3490
```

| 长度修饰符 | 转换说明符 | 说明 |
| --- | --- | --- |
| `hh` | `b, d, i, o, u, x, X` | 打印前将参数转换为 `char`（视情况为有符号或无符号）。 |
| `h` | `b, d, i, o, u, x, X` | 打印前将参数转换为 `short int`（视情况为有符号或无符号）。 |
| `l` | `b, d, i, o, u, x, X` | 参数为 `long int`（视情况为有符号或无符号）。 |
| `ll` | `b, d, i, o, u, x, X` | 参数为 `long long int`（视情况为有符号或无符号）。 |
| `j` | `b, d, i, o, u, x, X` | 参数为 `intmax_t` 或 `uintmax_t`（视情况而定）。 |
| `z` | `b, d, i, o, u, x, X` | 参数为 `size_t`。 |
| `t` | `b, d, i, o, u, x, X` | 参数为 `ptrdiff_t`。 |
| `L` | `a, A, e, E, f, F, g, G` | 参数为 `long double`。 |
| `l` | `c` | 参数为 `wint_t`，即宽字符。 |
| `l` | `s` | 参数为 `wchar_t*`，即宽字符串。 |
| `hh` | `n` | 将结果存入 `signed char*` 参数中。 |
| `h` | `n` | 将结果存入 `short int*` 参数中。 |
| `l` | `n` | 将结果存入 `long int*` 参数中。 |
| `ll` | `n` | 将结果存入 `long long int*` 参数中。 |
| `j` | `n` | 将结果存入 `intmax_t*` 参数中。 |
| `z` | `n` | 将结果存入 `size_t*` 参数中。 |
| `t` | `n` | 将结果存入 `ptrdiff_t*` 参数中。 |

### 精度

在长度修饰符前面，你可以放一个精度（precision），通常表示你希望浮点数保留多少位小数。

做法是放一个小数点（`.`），后面跟上小数位数。

例如，我们可以像这样将 π 四舍五入到两位小数打印出来：

```c
double pi = 3.14159265358979;

printf("%.2f\n", pi); // 3.14
```

| 转换说明符 | 精度值的含义 |
| --- | --- |
| `b, d, i, o, u, x, X` | 对于整型，表示最少数字位数（不足时用前导零填充）。 |
| `a, e, f, A, E, F` | 对于浮点型，精度表示小数点后的位数。 |
| `g, G` | 对于浮点型，精度表示打印的有效数字位数。 |
| `s` | 最多写入的字节数（不是多字节字符数！）。 |

如果小数点后面没有指定数字，则精度为零。

如果在小数点后面指定了一个 `*`，神奇的事情就会发生！它意味着传给 `printf()` 的待打印数值之前的那一个 `int` 参数保存了精度值。如果你在编译期不知道精度，就可以用这一招。

```c
int precision;
double pi = 3.14159265358979;

printf("Enter precision: "); fflush(stdout);
scanf("%d", &precision);

printf("%.*f\n", precision, pi);
```

输出结果如下：

```text
Enter precision: 4
3.1416
```

### 字段宽度

在可选的精度之前，你可以指明一个字段宽度。这是一个十进制数字，用来指示打印该参数的区域应当有多宽。该区域会用前导（或尾随）空格填充，以确保足够宽。

如果指定的字段宽度太小、装不下输出内容，它就会被忽略。

先剧透一下，你可以给出一个负的字段宽度，让内容朝另一个方向对齐。

我们来把一个数字打印在宽度为 10 的字段里。我们在它两边加上尖括号，这样就能在输出里看清填充的空格。

```c
printf("<<%10d>>\n", 3490);  // 右对齐
printf("<<%-10d>>\n", 3490); // 左对齐
```

```text
<<      3490>>
<<3490      >>
```

和精度一样，你也可以用星号（`*`）作为字段宽度：

```c
int field_width;
int val = 3490;

printf("Enter field_width: "); fflush(stdout);
scanf("%d", &field_width);

printf("<<%*d>>\n", field_width, val);
```

### 标志

在字段宽度之前，你可以放一些可选的标志，用来进一步控制后续字段的输出。我们刚才已经见过 `-` 标志可以用来控制字段左对齐或右对齐，但除此之外还有好多呢！

| 标志 | 说明 |
| --- | --- |
| `-` | 针对字段宽度，在字段内左对齐（默认是右对齐）。 |
| `+` | 如果数字是有符号的，总是在前面加上 `+` 或 `-` 前缀。 |
| `[SPACE]` | 如果数字是有符号的，正数前面加一个空格，负数前面加 `-`。 |
| `0` | 用前导零而不是前导空格来填充右对齐的字段。 |
| `#` | 使用替代形式打印。见下文。 |

例如，我们可以这样把一个十六进制数用前导零填充到 8 个字符的字段宽度：

```c
printf("%08x\n", 0x1234); // 00001234
```

`#`“替代形式”的结果取决于转换说明符。

| 转换说明符 | 替代形式（`#`）的含义 |
| --- | --- |
| `o` | 恰到好处地提高非零数的精度，使八进制数前面多出一个前导 `0`。 |
| `b` | 为非零数加上前缀 `0b`。 |
| `B` | 与 `b` 相同，但使用大写的 `0B`。 |
| `x` | 为非零数加上前缀 `0x`。 |
| `X` | 与 `x` 相同，但使用大写的 `0X`。 |
| `a, e, f` | 即使后面没有任何数字，也总是打印小数点。 |
| `A, E, F` | 与 `a`、`e`、`f` 相同。 |
| `g, G` | 即使后面没有任何数字，也总是打印小数点，并且保留末尾的零。 |

### `snprintf()` 细节

`snprintf()` 有一个特性：如果你给缓冲区传入 `NULL` 并且给 `n` 传入 `0`，它不会写入任何内容——但你仍然可以检查返回值，看看原本会写入多少个字符。

`snprintf()` 总是会用 NUL 字符来终止字符串。所以如果你试图写入超过最大指定数量的字符，宇宙就会毁灭。

开个玩笑啦。如果你真这么干了，`snprintf()` 只会写入 $n - 1$ 个字符，好留出足够的空间在末尾写下终止符。

#### 返回值

返回输出的字符数，出错时返回一个负数。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    int a = 100;
    float b = 2.717;
    char *c = "beej!";
    char d = 'X';
    int e = 5;

    printf("%d\n", a);      /* "100" */
    printf("%f\n", b);      /* "2.717000" */
    printf("%s\n", c);      /* "beej!" */
    printf("%c\n", d);      /* "X" */
    printf("110%%\n");      /* "110%" */

    printf("%10d\n", a);    /* "       100" */
    printf("%-10d\n", a);   /* "100       " */
    printf("%*d\n", e, a);  /* "  100" */
    printf("%.2f\n", b);    /* "2.72" */

    printf("%hhd\n", d);    /* "88" <-- 'X' 的 ASCII 码 */

    printf("%5d %5.2f %c\n", a, b, d); /* "  100  2.72 X" */
}
```

#### 另见

`sprintf()`、`vprintf()`

---

## `scanf()`、`fscanf()`、`sscanf()`

**从控制台或文件读取格式化的字符串、字符或数值数据**

#### 概要

```c
#include <stdio.h>

int scanf(const char *format, ...);

int fscanf(FILE *stream, const char *format, ...);

int sscanf(const char * restrict s, const char * restrict format, ...);
```

#### 说明

这些函数用于从各种来源读取格式化输入。

| 函数 | 输入来源 |
| --- | --- |
| `scanf()` | 从控制台（默认通常为键盘）读取。 |
| `fscanf()` | 从文件读取。 |
| `sscanf()` | 从字符串读取。 |

它们之间唯一的区别在于你在 `format` 字符串之前传入的前导参数。

| 函数 | 在 `format` 之前传入的参数 |
| --- | --- |
| `scanf()` | `format` 之前不传任何参数。 |
| `fscanf()` | 传入一个 `FILE*`。 |
| `sscanf()` | 传入一个指向待读取缓冲区的 `char*`。 |

`scanf()` 系列函数从控制台或 `FILE` 流中读取数据，对其进行解析，并将结果存入你在参数列表中提供的变量里。

格式字符串与 `printf()` 中的非常相似，例如你可以告诉它读取一个 `"%d"` 来得到一个 `int`。不过它还有额外的功能，最显著的一点是它可以吞掉输入中你在格式字符串里指定的其他字符。

我们先从简单的开始，在深入剖析这个函数的细枝末节之前，先看看最基本的用法。我们从键盘读取一个 `int` 开始：

```c
int a;

scanf("%d", &a);
```

`scanf()` 要想修改变量本身，显然需要指向该变量的指针，所以我们用取地址运算符来获取指针。

在这个例子中，`scanf()` 遍历格式字符串，找到了一个 `"%d"`，于是知道它需要读取一个整数，并将其存入参数列表中的下一个变量 `a`。

以下是一些其他可以放进格式字符串中的格式说明符：

| 格式说明符 | 说明 |
| --- | --- |
| `%d` | 读取一个整数存入 `int` 中。该整数可以是有符号的。 |
| `%u` | 读取一个整数存入 `unsigned int` 中。 |
| `%f` | 读取一个浮点数存入 `float` 中。 |
| `%s` | 读取一个字符串，直到遇到第一个空白字符为止。 |
| `%c` | 读取一个 `char`。 |

故事到此结束！

哈！开个玩笑。如果你刚从 `printf()` 那一页过来，肯定知道后面还有近乎无穷无尽的补充内容。

### 消耗其他字符

`scanf()` 会顺着格式字符串向前推进，匹配你在其中包含的任何字符。

例如，你可以像这样读取一个用连字符分隔的日期：

```c
scanf("%u-%u-%u", &yyyy, &mm, &dd);
```

在这种情况下，`scanf()` 会尝试消耗一个无符号十进制数，接着是一个连字符，然后是另一个无符号数，再接着是另一个连字符，最后是另一个无符号数。

如果它在任何位置匹配失败（例如用户输入了 `"foo"`），`scanf()` 会立刻退出，并且不会消耗掉导致出错的字符。

同时它会返回成功转换的变量个数。在上面的例子中，如果用户输入了合法的字符串，`scanf()` 会返回 `3`，每成功读取一个变量计 1。

### `scanf()` 的问题

我（以及 C FAQ 和很多人）都不建议直接用 `scanf()` 从键盘读取数据。一旦用户输入了什么格式不对的数据，它太容易卡在半路、停止消耗字符了。

如果你在文件里存有数据，而且确信格式规整，那么 `fscanf()` 会非常顺手。

但无论是键盘还是文件，你总是可以先用 `fgets()` 把一整行读进缓冲区，再用 `sscanf()` 从缓冲区里扫描解析出需要的内容。这样就能两全其美。

### `sscanf()` 的问题

前些年，有位第三方程序员一举成名，因为他找出了把《GTA Online》加载时间缩短 70% 的方法[^48]。

他发现当时的 `sscanf()` 实现实际上会先调用一次 `strlen()`……所以哪怕你只是用 `sscanf()` 从字符串开头剥离出前几个字符，它依然会先一路跑到字符串末尾。

对于短字符串来说这不算什么大事，可要是拿长字符串反复调用（《GTA》里干的就是这事），速度就会变得慢——到——发——指……

所以如果你只是想把字符串转成数字，不妨改用 `atoi()`、`atof()`，或者 `strtol()` 和 `strtod()` 系列函数。

（这位程序员凭借这项发现领到了 $10,000 的漏洞赏金。）

### 深入细节

让我们来仔细看看 `scanf()` 的完整机制。这里还有更多格式代码，只不过平时没那么常用。当然，你爱用多少次就用多少次！

首先是格式字符串。正如我们前面提到的，它可以包含普通字符和 `%` 格式说明符，还可以包含空白字符。

空白字符有着特殊的作用：一个空白字符会让 `scanf()` 尽可能多地消耗空白字符，直到遇到下一个非空白字符为止。你可以用它来忽略所有前导或尾随空白。

此外，除 `s`、`c` 和 `[` 之外的所有格式说明符都会自动消耗前导空白字符。

不过我知道你在想什么：这个函数的重头戏在于格式说明符。它们长什么样呢？

它们按顺序由以下部分组成：

1. 一个 `%` 符号
1. 可选：一个 `*`，用于抑制赋值——稍后详述
1. 可选：字段宽度——最多读取的字符数
1. 可选：长度修饰符，用于指定更长或更短的类型
1. 转换说明符，例如 `d` 或 `f`，指示要读取的类型

### 转换说明符

我们从最精彩、也是最后的那部分开始：转换说明符。

格式说明符的这一部分告诉我们 `scanf()` 应当将数据读入什么类型的变量，比如 `%d` 或 `%f`。

二进制转换是 C23 新增的！

| 转换说明符 | 说明 |
| --- | --- |
| `d` | 匹配十进制 `int`。可以带有前导正负号。 |
| `b` | 匹配二进制（2 进制）`unsigned int`。可以带有前导正负号。 |
| `i` | 与 `d` 类似，但如果数字前面带有 `0x`（十六进制）、`0`（八进制）或 `0b`（二进制），它也能正确处理。 |
| `o` | 匹配八进制（8 进制）`unsigned int`。忽略前导零。 |
| `u` | 匹配十进制 `unsigned int`。 |
| `x` | 匹配十六进制（16 进制）`unsigned int`。 |
| `f` | 匹配浮点数（或科学计数法，或任何 `strtod()` 能处理的格式）。 |
| `c` | 匹配一个 `char`，如果指定了字段宽度，则匹配多个 `char`。 |
| `s` | 匹配一串非空白的 `char` 序列。 |
| `[` | 匹配来自某个字符集的字符序列。该字符集以 `]` 结束。详见下文。 |
| `p` | 匹配指针，是 `printf()` 中 `%p` 的逆操作。 |
| `n` | 将迄今为止已读取的字符数存入给定的 `int*` 中。不消耗任何输入字符。 |
| `%` | 匹配一个字面量百分号。 |

以下说明符全部等价于 `f` 说明符：`a`、`e`、`g`、`A`、`E`、`F`、`G`。

而大写的 `X` 等价于小写的 `x`。

#### 扫描集 `%[]` 转换说明符

这大概是最古怪的格式说明符了。它允许你指定一个字符集合（扫描集，scanset），将匹配到的字符存起来（通常会存进一个 `char` 数组里）。当遇到不在该集合中的字符时，转换就会停止。

例如，`%[0-9]` 表示“匹配从 0 到 9 的所有数字”。而 `%[AD-G34]` 表示“匹配 A、D 到 G、3 或 4”。

为了让事情更绕一点，你可以在 `%[` 后面紧跟着放一个脱字符（`^`），后面再接字符集，以此告诉 `scanf()` 匹配**不在**该集合中的字符，像这样：`%[^A-C]`，意思是“匹配所有不是 A 到 C 的字符”。

如果想匹配右方括号，把它放在集合的第一个字符位置，像这样：`%[]A-C]` 或 `%[^]A-C]`。（我加上 `"A-C"` 只是为了让你看清楚 `"]"` 是放在集合最前面的。）

如果想匹配连字符，把它放在集合的最后一个字符位置，例如要匹配 A 到 C 或连字符：`%[A-C-]`。

因此，如果我们想匹配除 `"%"`、`"^"`、`"]"`、`"B"`、`"C"`、`"D"`、`"E"` 和 `"-"` 之外的所有字符，就可以用这个格式字符串：`%[^]%^B-E-]`。

明白了吗？现在我们可以看下一个函数了——不等等！还有呢！是的，关于 `scanf()` 还有更多要知道的东西。这玩意儿没完没了了吗？想象一下我写这一节时是什么心情吧！

### 长度修饰符

现在你已经知道 `"%d"` 会存入 `int`。但怎么存入 `long`、`short` 或 `double` 呢？

嗯，就像在 `printf()` 中一样，你可以在类型说明符前面加一个修饰符，告诉 `scanf()` 你用的是更长或更短的类型。下表列出了所有可用的修饰符：

| 长度修饰符 | 转换说明符 | 说明 |
| --- | --- | --- |
| `hh` | `b, d, i, o, u, x, X` | 将输入转换为 `char`（视情况为有符号或无符号）。 |
| `h` | `b, d, i, o, u, x, X` | 将输入转换为 `short int`（视情况为有符号或无符号）。 |
| `l` | `b, d, i, o, u, x, X` | 将输入转换为 `long int`（视情况为有符号或无符号）。 |
| `ll` | `b, d, i, o, u, x, X` | 将输入转换为 `long long int`（视情况为有符号或无符号）。 |
| `j` | `b, d, i, o, u, x, X` | 将输入转换为 `intmax_t` 或 `uintmax_t`（视情况而定）。 |
| `z` | `b, d, i, o, u, x, X` | 将输入转换为 `size_t`。 |
| `t` | `b, d, i, o, u, x, X` | 将输入转换为 `ptrdiff_t`。 |
| `L` | `a, A, e, E, f, F, g, G` | 将输入转换为 `long double`。 |
| `l` | `c,s,[` | 将输入转换为 `wchar_t`，即宽字符。 |
| `l` | `s` | 参数为 `wchar_t*`，即宽字符串。 |
| `hh` | `n` | 将结果存入 `signed char*` 参数中。 |
| `h` | `n` | 将结果存入 `short int*` 参数中。 |
| `l` | `n` | 将结果存入 `long int*` 参数中。 |
| `ll` | `n` | 将结果存入 `long long int*` 参数中。 |
| `j` | `n` | 将结果存入 `intmax_t*` 参数中。 |
| `z` | `n` | 将结果存入 `size_t*` 参数中。 |
| `t` | `n` | 将结果存入 `ptrdiff_t*` 参数中。 |

### 字段宽度

字段宽度通常用于指定最多消耗多少个字符。如果你试图匹配的内容比字段宽度短，该输入会在达到字段宽度之前就停止处理。

因此，读取字符串时一旦遇到空白字符就会停止消耗，即使匹配的字符数少于字段宽度。

读取浮点数时也是如此，到了数字末尾就会停止消耗，即使匹配的字符数少于字段宽度。

但 `%c` 很有意思——它遇到任何字符都不会停下来。所以它会不多不少正好读满字段宽度。（如果没有指定字段宽度，则读取 1 个字符。）

### 用 `*` 跳过输入

如果你在格式说明符中放一个 `*`，它就会告诉 `scanf()` 执行指定的转换，但不要把结果存到任何地方。它在读取数据时直接将其丢弃。如果你想让 `scanf()` 吞掉某些数据但又不想保存它，就用这个；对于这种转换，不需要向 `scanf()` 传入对应的参数。

```c
// 读取 3 个 int，但丢弃中间那一个
scanf("%d %*d %d", &int1, &int3);
```

#### 返回值

`scanf()` 返回成功赋值给变量的项数。由于当遇到不符合某个格式说明符的无效输入时，变量赋值就会停止，因此你可以借此判断自己是否把所有数据都正确读入了。

此外，`scanf()` 在遇到文件结束时返回 `EOF`。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    int a;
    long int b;
    unsigned int c;
    float d;
    double e;
    long double f;
    char s[100];

    scanf("%d", &a);   // 存入一个 int
    scanf(" %d", &a);  // 吞掉任意空白字符，然后存入一个 int
    scanf("%s", s);    // 存入一个字符串
    scanf("%Lf", &f);  // 存入一个 long double

    // 存入一个 unsigned，读取所有空白字符，然后存入一个 long int：
    scanf("%u %ld", &c, &b);

    // 存入一个 int，读取空白字符，读取 "blendo"，读取空白字符，
    // 然后存入一个 float：
    scanf("%d blendo %f", &a, &d);

    // 读取所有空白字符，然后存入直到换行符之前的所有字符
    scanf(" %[^\n]", s);

    // 存入一个 float，读取（并忽略）一个 int，然后存入一个 double：
    scanf("%f %*d %lf", &d, &e);

    // 存入 10 个字符：
    scanf("%10c", s);
}
```

#### 另见

`sscanf()`、`vscanf()`、`vsscanf()`、`vfscanf()`

---

## `vprintf()`, `vfprintf()`, `vsprintf()`, `vsnprintf()`

使用可变参数列表（`va_list`）的 `printf()` 变体

#### 概要

```c
#include <stdio.h>
#include <stdarg.h>

int vprintf(const char * restrict format, va_list arg);

int vfprintf(FILE * restrict stream, const char * restrict format,
             va_list arg);

int vsprintf(char * restrict s, const char * restrict format, va_list arg);

int vsnprintf(char * restrict s, size_t n, const char * restrict format,
              va_list arg);
```

#### 说明

这些函数和 `printf()` 族变体如出一辙，唯一的区别在于它们并不直接接收实际的可变数量参数，而是接收固定数量的参数——其中最后一个参数是一个指向那些可变参数的 `va_list`。

与 `printf()` 类似，不同的变体会将输出发送到不同的位置。

| 函数 | 输出目标 |
| --- | --- |
| `vprintf()` | 打印到控制台（默认通常为屏幕）。 |
| `vfprintf()` | 打印到文件。 |
| `vsprintf()` | 打印到字符串。 |
| `vsnprintf()` | 打印到字符串（安全版本）。 |

`vsprintf()` 和 `vsnprintf()` 都有一个特点：如果你传入 `NULL` 作为缓冲区，它们不会写入任何内容——但你仍然可以检查返回值，以得知原本会写入多少个字符。

如果你试图写出超过最大数量的字符，`vsnprintf()` 会很贴心地只写入 $n - 1$ 个字符，好留出足够的空间在末尾写入终止符。

至于你到底为什么会想用这些函数，最常见的原因是为了打造你自己专用的 `printf()` 风格函数，同时搭上 `printf()` 全部强大功能的顺风车。

不出所料，请看下面的示例。

#### 返回值

`vprintf()` 和 `vfprintf()` 返回打印的字符数，出错时返回负值。

`vsprintf()` 返回打印到缓冲区中的字符数（不计 `NUL` 终止符），如果发生错误则返回负值。

`vsnprintf()` 返回打印到缓冲区中的字符数，或者在缓冲区足够大的情况下本应打印的字符数。

#### 示例

在这个示例中，我们编写了一个自己版本的 `printf()`，名为 `logger()`，它会在输出前加上时间戳。请注意对 `logger()` 的调用拥有 `printf()` 的所有花哨功能。

```c
#include <stdio.h>
#include <stdarg.h>
#include <time.h>

int logger(char *format, ...)
{
    va_list va;
    time_t now_secs = time(NULL);
    struct tm *now = gmtime(&now_secs);

    // 按 "YYYY-MM-DD hh:mm:ss : " 格式输出时间戳
    printf("%04d-%02d-%02d %02d:%02d:%02d : ",
        now->tm_year + 1900, now->tm_mon + 1, now->tm_mday,
        now->tm_hour, now->tm_min, now->tm_sec);

    va_start(va, format);
    int result = vprintf(format, va);
    va_end(va);

    printf("\n");

    return result;
}

int main(void)
{
    int x = 12;
    float y = 3.2;

    logger("Hello!");
    logger("x = %d and y = %.2f", x, y);
}
```

输出：

```text
2021-03-30 04:25:49 : Hello!
2021-03-30 04:25:49 : x = 12 and y = 3.20
```

#### 另见

`printf()`

---

## `vscanf()`, `vfscanf()`, `vsscanf()`

使用可变参数列表（`va_list`）的 `scanf()` 变体

#### 概要

```c
#include <stdio.h>
#include <stdarg.h>

int vscanf(const char * restrict format, va_list arg);

int vfscanf(FILE * restrict stream, const char * restrict format,
            va_list arg);

int vsscanf(const char * restrict s, const char * restrict format,
            va_list arg);
```

#### 说明

这些函数和 `scanf()` 族变体如出一辙，唯一的区别在于它们并不直接接收实际的可变数量参数，而是接收固定数量的参数——其中最后一个参数是一个指向那些可变参数的 `va_list`。

| 函数 | 输入来源 |
| --- | --- |
| `vscanf()` | 从控制台读取（默认通常为键盘）。 |
| `vfscanf()` | 从文件读取。 |
| `vsscanf()` | 从字符串读取。 |

与 `vprintf()` 族函数类似，这是在充分利用 `scanf()` 强大功能的同时，为其添加额外功能的好办法。

#### 返回值

返回成功扫描的项数；到达文件末尾或发生错误时返回 `EOF`。

#### 示例

我必须承认，我绞尽脑汁才想出你什么时候会想用这东西。我能找到的最好例子来自 Stack Overflow[^49]，它用来将 `scanf()` 的返回值与预期值进行错误检查。下面展示了它的一个变体。

```c
#include <stdio.h>
#include <stdarg.h>
#include <assert.h>

int error_check_scanf(int expected_count, char *format, ...)
{
    va_list va;

    va_start(va, format);
    int count = vscanf(format, va);
    va_end(va);

    // 如果条件为假，这一行会让程序崩溃：
    assert(count == expected_count);

    return count;
}

int main(void)
{
    int a, b;
    float c;

    error_check_scanf(3, "%d, %d/%f", &a, &b, &c);
    error_check_scanf(2, "%d", &a);
}
```

#### 另见

`scanf()`

---

## `getc()`, `fgetc()`, `getchar()`

从控制台或文件获取单个字符

#### 概要

```c
#include <stdio.h>

int getc(FILE *stream);

int fgetc(FILE *stream);

int getchar(void);
```

#### 说明

所有这些函数都以某种方式从控制台或 `FILE` 中读取单个字符。它们之间的区别相当细微，具体说明如下：

`getc()` 从指定的 `FILE` 返回一个字符。从使用角度来看，它与相应的 `fgetc()` 调用等价，而 `fgetc()` 更常见一些。两者仅在实现上有所不同。

`fgetc()` 从指定的 `FILE` 返回一个字符。从使用角度来看，它与相应的 `getc()` 调用等价，只不过 `fgetc()` 更常见一些。两者仅在实现上有所不同。

没错，上一段我偷懒直接复制粘贴了。

`getchar()` 从 `stdin` 返回一个字符。事实上，它就等同于调用 `getc(stdin)`。

#### 返回值

这三个函数都返回它们读取到的 `unsigned char`，只不过被强制转换成了 `int`。

如果遇到文件末尾或发生错误，这三个函数都会返回 `EOF`。

#### 示例

这个示例从文件中读取所有字符，只输出其中找到的字母 `'b'`。

```c
#include <stdio.h>

int main(void)
{
    FILE *fp;
    int c;

    fp = fopen("spoon.txt", "r"); // 请对此进行错误检查！

    // 这个 while 语句先赋值给 c，再与 EOF 进行比较：

    while((c = fgetc(fp)) != EOF) {
        if (c == 'b') {
            putchar(c);
        }
    }

    putchar('\n');

    fclose(fp);
}
```

#### 另见

---

## `gets()`, `fgets()`

从控制台或文件读取字符串

#### 概要

```c
#include <stdio.h>

char *fgets(char *s, int size, FILE *stream);
char *gets(char *s);
```

#### 说明

这些函数会从控制台或文件中获取一个以换行符结尾的字符串。换句人话来说，就是读取一行文本。它们的行为略有不同，因此用法也不太一样。举个例子，下面是 `gets()` 的用法：

别用 `gets()`。事实上，从 C11 开始，它已经不复存在了！这是函数被移出标准的罕见案例之一。

说实话，给个理由会更有帮助，对吧？首先，`gets()` 不允许你指定用来存放字符串的缓冲区长度。这就会让人可以不断输入超出你缓冲区末尾的数据，相信我，这绝对是坏消息。

而这正是 `fgets()` 中 `size` 参数的作用。`fgets()` 最多读取 `size-1` 个字符，然后在后面补上一个 `NUL` 终止符。

我本来还想再加一条理由，但这就是不用 `gets()` 最主要、也是唯一的理由了。正如你可能已经猜到的，`fgets()` 允许你指定最大字符串长度。

这两个函数在这里还有一个区别：`gets()` 会吞掉并丢弃行尾的换行符，而 `fgets()` 会将它保存在你的字符串末尾（只要空间允许）。

下面是用 `fgets()` 从控制台读取的例子，让它的行为更像 `gets()`（除了会包含换行符之外）：

```c
char s[100];
gets(s); // 别用这个——（从 stdin）读取一行
fgets(s, sizeof(s), stdin); // 从 stdin 读取一行
```

在这个例子中，`sizeof()` 运算符会给出数组的总字节数，而由于一个 `char` 占一个字节，它顺理成章地就给出了数组的总大小。

当然，正如我反复强调的，`fgets()` 返回的字符串末尾很可能带有一个你可能不想要的换行符。你可以写一个简短的函数把换行符砍掉——事实上，我们干脆把它打包成我们自己版本的 `gets()` 吧：

```c
#include <stdio.h>
#include <string.h>

char *ngets(char *s, int size)
{
    char *rv = fgets(s, size, stdin);

    if (rv == NULL)
        return NULL;

    char *p = strchr(s, '\n'); // 查找换行符

    if (p != NULL) // 如果存在换行符
        *p = '\0'; // 在此处截断字符串

    return s;
}
```

所以，总而言之，用 `fgets()` 从键盘或文件读取一行文本，不要用 `gets()`。

#### 返回值

`gets()` 和 `fgets()` 都会返回指向所传入字符串的指针。

发生错误或到达文件末尾时，这两个函数返回 `NULL`。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    FILE *fp;
    char s[100];

    gets(s); // 从标准输入读取（别用这个——请用 fgets()！）

    fgets(s, sizeof s, stdin); // 从标准输入读取 100 字节

    fp = fopen("spoon.txt", "r"); // （你应该对此进行错误检查）
    fgets(s, 100, fp); // 从文件 datafile.dat 读取 100 字节
    fclose(fp);

    fgets(s, 20, stdin); // 从 stdin 最多读取 20 字节
}
```

#### 另见

`getc()`, `fgetc()`, `getchar()`, `puts()`, `fputs()`, `ungetc()`

---

## `putc()`, `fputc()`, `putchar()`

向控制台或文件写入单个字符

#### 概要

```c
#include <stdio.h>

int putc(int c, FILE *stream);

int fputc(int c, FILE *stream);

int putchar(int c);
```

#### 说明

这三个函数都输出单个字符，目标可以是控制台，也可以是 `FILE`。

`putc()` 接收一个字符参数，并将其输出到指定的 `FILE`。`fputc()` 做的事情完全相同，与 `putc()` 仅在实现上有区别。大多数人用的是 `fputc()`。

`putchar()` 将字符写入控制台，等同于调用 `putc(c, stdout)`。

#### 返回值

成功时，这三个函数都返回写入的字符；出错时返回 `EOF`。

#### 示例

打印字母表：

```c
#include <stdio.h>

int main(void)
{
    char i;

    for(i = 'A'; i <= 'Z'; i++)
        putchar(i);

    putchar('\n'); // 在末尾加个换行符，让输出好看些
}
```

#### 另见

---

## `puts()`, `fputs()`

向控制台或文件写入字符串

#### 概要

```c
#include <stdio.h>

int puts(const char *s);

int fputs(const char *s, FILE *stream);
```

#### 说明

这两个函数都会输出一个以 `NUL` 结尾的字符串。`puts()` 输出到控制台，而 `fputs()` 允许你指定用于输出的文件。

#### 返回值

成功时，两个函数都返回非负值；出错时返回 `EOF`。

#### 示例

从控制台读取字符串并保存到文件中：

```c
#include <stdio.h>

int main(void)
{
    FILE *fp;
    char s[100];

    fp = fopen("somefile.txt", "w"); // 请对此进行错误检查！

    while(fgets(s, sizeof(s), stdin) != NULL) { // 读取一个字符串
        fputs(s, fp); // 将它写入我们打开的文件
    }

    fclose(fp);
}
```

#### 另见

---

## `ungetc()`

将一个字符推回输入流

#### 概要

```c
#include <stdio.h>

int ungetc(int c, FILE *stream);
```

#### 说明

你知道 `getc()` 是怎么从文件流里读取下一个字符的吧？好吧，这个函数刚好反过来——它把一个字符推回文件流，这样在下一次从流中读取时，这个字符就会再次出现，就好像你压根没用 `getc()` 读过它一样。

看在老天爷的份上，你到底为什么要这么做呢？也许你正在一次一个字符地读取数据流，在读到某个特定字符之前你不知道该停下来，但之后你又希望能再次读到那个字符。你可以先读出这个字符，发现它就是你该停下来的那个字符，然后用 `ungetc()` 把它推回去，这样它就会在下一次读取时出现。

嗯，这种情况确实不常见，但总归有这么回事。

这里有个坑：标准只保证你能够推回一个字符。某些实现可能允许你推回更多字符，但你根本没法在保持可移植性的前提下得知具体能推回几个。

#### 返回值

成功时，`ungetc()` 返回你传给它的那个字符。失败时返回 `EOF`。

#### 示例

这个示例先读取一个标点符号，然后读取它之后直到下一个标点符号之前的所有内容。它返回开头的标点符号，并将剩余内容存入字符串。

```c
#include <stdio.h>
#include <ctype.h>

int read_punctstring(FILE *fp, char *s)
{
    int origpunct, c;

    origpunct = fgetc(fp);

    if (origpunct == EOF) // 到达文件末尾时返回 EOF
        return EOF;

    while (c = fgetc(fp), !ispunct(c) && c != EOF)
        *s++ = c; // 将其保存到字符串中

    *s = '\0'; // 为字符串添加 NUL 终止符

    // 如果最后读到的是标点符号，就用 ungetc 推回去，以便下次
    // 用 fgetc 读到它：
    if (ispunct(c))
        ungetc(c, fp);

    return origpunct;
}

int main(void)
{
    char s[128];
    char c;

    while((c = read_punctstring(stdin, s)) != EOF) {
        printf("%c: %s\n", c, s);
    }
}
```

示例输入：

```text
!foo#bar*baz
```

示例输出：

```text
!: foo
#: bar
*: baz
```

#### 另见

`fgetc()`

---

## `fread()`

从文件读取二进制数据

#### 概要

```c
#include <stdio.h>

size_t fread(void *p, size_t size, size_t nmemb, FILE *stream);
```

#### 说明

你可能还记得，调用 `fopen()` 时可以在打开模式字符串里加上“`b`”标志，以“二进制”模式打开文件。以非二进制（ASCII 或文本模式）打开的文件可以用标准的面向字符调用（如 `fgetc()` 或 `fgets()`）来读取。以二进制模式打开的文件通常则用 `fread()` 函数来读取。

这个函数做的全部事情就是说：“嘿，读这么多东西，每个东西占这么多字节，然后把这一大堆东西从这个指针开始存进内存里。”

相信我，当你想做诸如把 20 个 `int` 存进文件里这类事情时，这会非常有用。

但等等——你难道不能用 `fprintf()` 配上“`%d`”格式说明符，把这些 `int` 保存到文本文件里吗？可以，当然可以。这么做的好处是人类可以打开文件直接看懂这些数字；坏处在于把数字从 `int` 转换成文本会更慢，而且这些数字在文件里很可能会占更多空间。（记住，一个 `int` 很可能是 4 字节，而字符串 `"12345678"` 则是 8 字节。）

因此，存储二进制数据无疑会更紧凑，读取起来也更快。

#### 返回值

该函数返回成功读取的项数。如果请求的所有项都已读出，返回值将等于参数 `nmemb`。如果遇到 `EOF`，返回值将为零。

为了把你搞糊涂，如果发生错误，它同样也会返回零。你可以用 `feof()` 或 `ferror()` 函数来分辨到底发生了哪一种情况。

#### 示例

从文件中读取 10 个数字并存入数组：

```c
#include <stdio.h>

int main(void)
{
    int i;
    int n[10]
    FILE *fp;

    fp = fopen("numbers.dat", "rb");
    fread(n, sizeof(int), 10, fp); // 读取 10 个 int
    fclose(fp);

    // 将它们打印出来：
    for(i = 0; i < 10; i++)
        printf("n[%d] == %d\n", i, n[i]);
}
```

#### 另见

`fopen()`, `fwrite()`, `feof()`, `ferror()`

---

## `fwrite()`

向文件写入二进制数据

#### 概要

```c
#include <stdio.h>

size_t fwrite(const void *p, size_t size, size_t nmemb, FILE *stream);
```

#### 说明

这是与 `fread()` 对应的函数。它将二进制数据块写入磁盘。关于这究竟意味着什么，请参阅 `fread()` 条目的说明。

#### 返回值

`fwrite()` 返回成功写入的项数，理想情况下应当等于你传入的 `nmemb`。出错时返回零。

#### 示例

将 10 个随机数保存到文件中：

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int i;
    int n[10];
    FILE *fp;

    // 用随机数填充数组：
    for(i = 0; i < 10; i++) {
        n[i] = rand();
        printf("n[%d] = %d\n", i, n[i]);
    }

    // 将这些随机数（10 个 int）保存到文件中
    fp = fopen("numbers.dat", "wb");
    fwrite(n, sizeof(int), 10, fp); // 写入 10 个 int
    fclose(fp);
}
```

#### 另见

`fopen()`, `fread()`

---

## `fgetpos()`, `fsetpos()`

获取文件的当前位置，或设置文件的当前位置。在大多数系统上就和 `ftell()` 与 `fseek()` 一样

#### 概要

```c
#include <stdio.h>

int fgetpos(FILE *stream, fpos_t *pos);

int fsetpos(FILE *stream, fpos_t *pos);
```

#### 说明

这两个函数和 `ftell()` 与 `fseek()` 很像，只不过它们不是按字节计数，而是使用一个不透明（opaque）的数据结构来保存文件的位置信息。（在这里，“不透明”的意思是你不应该去管这个数据类型内部是由什么组成的。）

在几乎所有系统上（至少在我所知道的每一个系统上），人们都不用这两个函数，而是改用 `ftell()` 和 `fseek()`。这两个函数之所以存在，只是为了以防你的系统无法用简单的字节偏移量来记录文件位置。

由于 `pos` 变量是不透明的，你必须通过调用 `fgetpos()` 本身来给它赋值。然后你可以把这个值保存下来留待后用，再用 `fsetpos()` 将文件位置重置回去。

#### 返回值

成功时，两个函数都返回零；出错时返回 `-1`。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    char s[100];
    fpos_t pos;
    FILE *fp;

    fp = fopen("spoon.txt", "r");

    fgets(s, sizeof(s), fp); // 从文件中读取一行
    printf("%s", s);

    fgetpos(fp, &pos); // 保存读取后的位置

    fgets(s, sizeof(s), fp); // 从文件中再读取一行
    printf("%s", s);

    fsetpos(fp, &pos); // 现在将位置恢复到我们保存的地方

    fgets(s, sizeof(s), fp); // 再次读取先前的那一行
    printf("%s", s);

    fclose(fp);
}
```

#### 另见

`fseek()`, `ftell()`, `rewind()`

---

## `fseek()`, `rewind()`

为下一次读取或写入定位文件指针

#### 概要

```c
#include <stdio.h>

int fseek(FILE *stream, long offset, int whence);

void rewind(FILE *stream);
```

#### 说明

在对文件进行读写时，操作系统会使用一个通常称为文件指针（file pointer）的计数器来跟踪你当前位于文件中的哪个位置。你可以调用 `fseek()` 将文件指针重新定位到文件中的另一处。不妨把它看作随机访问文件的一种方式。

第一个参数显然是所涉及的文件。`offset` 参数是你想要定位到的位置，而 `whence` 则指明这个偏移量是相对于哪里计算的。

当然，你可能习惯于把偏移量想成是从文件开头算起的。我是说，“定位到 3490 位置，那应该就是从文件开头算起第 3490 个字节。”嗯，它可以是从开头算起，但不一定非得如此。想象一下你手中正握着何等强大的力量。尽量按捺住你的激动吧。

你可以把 `whence` 的值设为以下三者之一：

| `whence` | 说明 |
| --- | --- |
| `SEEK_SET` | `offset` 相对于文件开头计算。这大概本来就是你心里想的方式，也是 `whence` 最常用的值。 |
| `SEEK_CUR` | `offset` 相对于当前文件指针位置计算。因此，实际上你可以说：“移动到当前位置加 30 字节”，或者“移动到当前位置减 20 字节”。 |
| `SEEK_END` | `offset` 相对于文件末尾计算。和 `SEEK_SET` 一样，只不过是从文件的另一端算起。如果你想从文件末尾往回退，一定要给 `offset` 传负值，免得越过末尾一头扎进虚空。 |

说到越过文件末尾定位，你能这么做吗？当然可以。事实上，你可以远远地定位到文件末尾之后，然后写入一个字符；文件就会被扩展到足够大的尺寸，中间填满一大堆零，一直延伸到那个字符所在的位置。

既然复杂的那个函数已经讲完了，那我刚才顺嘴提到的 `rewind()` 又是怎么回事呢？它会把文件指针重新定位到文件开头：

```c
fseek(fp, 0, SEEK_SET); // 与 rewind() 相同
rewind(fp);             // 与 fseek(fp, 0, SEEK_SET) 相同
```

#### 返回值

对于 `fseek()`，成功时返回零；失败时返回 `-1`。

对 `rewind()` 的调用永远不会失败。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    FILE *fp;

    fp = fopen("spoon.txt", "r");

    fseek(fp, 100, SEEK_SET); // 定位到文件的第 100 个字节
    printf("100: %c\n", fgetc(fp));

    fseek(fp, -31, SEEK_CUR); // 从当前位置向回定位 30 字节
    printf("31 back: %c\n", fgetc(fp));

    fseek(fp, -12, SEEK_END); // 定位到文件末尾前的第 10 个字节
    printf("12 from end: %c\n", fgetc(fp));

    fseek(fp, 0, SEEK_SET); // 定位到文件开头
    rewind(fp);             // 同样定位到文件开头
    printf("Beginning: %c\n", fgetc(fp));

    fclose(fp);
}
```

#### 另见

`ftell()`, `fgetpos()`, `fsetpos()`

---

## `ftell()`

告诉你某个文件接下来即将从哪里读取或向哪里写入

#### 概要

```c
#include <stdio.h>

long ftell(FILE *stream);
```

#### 说明

这个函数与 `fseek()` 正好相反。它会告诉你下一次文件操作将在文件中相对于文件开头的位置发生。

如果你想先记住自己当前在文件中的位置，用 `fseek()` 跳到别处，之后再回来，它就会非常有用。当你想要回到先前的位置时，可以把 `ftell()` 的返回值再传回给 `fseek()`（并将 `whence` 参数设为 `SEEK_SET`）。

#### 返回值

返回文件中的当前偏移量；出错时返回 `-1`。

#### 示例

```c
#include <stdio.h>

int main(void)
{
    char c[6];
    FILE *fp;

    fp = fopen("spoon.txt", "r");

    long pos;

    // 向前定位 10 字节：
    fseek(fp, 10, SEEK_SET);

    // 将当前位置保存到变量 "pos" 中：
    pos = ftell(fp);

    // 读取一些字节
    fread(c, sizeof c - 1, 1, fp);
    c[5] = '\0';
    printf("Read: \"%s\"\n", c);

    // 回到保存在 "pos" 中的起始位置：
    fseek(fp, pos, SEEK_SET);

    // 再次读取相同的字节
    fread(c, sizeof c - 1, 1, fp);
    c[5] = '\0';
    printf("Read: \"%s\"\n", c);

    fclose(fp);
}
```

#### 另见

`fseek()`, `rewind()`, `fgetpos()`, `fsetpos()`

---

## `feof()`, `ferror()`, `clearerr()`

判断文件是否到达末尾或是否发生了错误

#### 概要

```c
#include <stdio.h>

int feof(FILE *stream);

int ferror(FILE *stream);

void clearerr(FILE *stream);
```

#### 说明

你用来读写文件数据的每一个 `FILE*` 都包含一些标志，系统会在特定事件发生时设置它们。如果你遇到了错误，它就会设置错误标志；如果你在读取过程中到达了文件末尾，它就会设置 EOF 标志。其实非常简单。

`feof()` 和 `ferror()` 函数为你提供了测试这些标志的简便方法：如果对应标志已被设置，它们就会返回非零值（真）。

一旦某个流的这些标志被设置，它们就会一直保持该状态，直到你调用 `clearerr()` 将其清除。

#### 返回值

如果文件已到达 `EOF` 或发生了错误，`feof()` 和 `ferror()` 会分别返回非零值（真）。

#### 示例

读取二进制数据，同时检查 `EOF` 或错误：

```c
#include <stdio.h>

int main(void)
{
    int a;
    FILE *fp;

    fp = fopen("numbers.dat", "r");

    // 每次读取单个 int，遇到 EOF 或错误时停止：

    while(fread(&a, sizeof(int), 1, fp), !feof(fp) && !ferror(fp)) {
        printf("Read %d\n", a);
    }

    if (feof(fp))
        printf("End of file was reached.\n");

    if (ferror(fp))
        printf("An error occurred.\n");

    fclose(fp);
}
```

#### 另见

`fopen()`, `fread()`

---

## `perror()`

将最近一次错误消息打印到 `stderr`

#### 概要

```c
#include <stdio.h>
#include <errno.h> // 仅当你需要直接使用 "errno" 变量时才需包含

void perror(const char *s);
```

#### 说明

许多函数无论出于何种原因遇到错误条件时，都会为你设置一个名为 `errno` 的全局变量（定义在 `<errno.h>` 中）。`errno` 只是一个代表特定错误的整数。

但对你这个用户来说，光看一个数字通常没什么大用。为此，你可以在出错后调用 `perror()`，以人类易读的友好字符串形式打印出究竟发生了什么错误。

为了帮到你，你还可以传入一个参数 `s`，它会被自动拼接在错误字符串的前面。

你还可以耍一个更聪明的把戏：检查 `errno` 的值（你必须包含 `errno.h` 才能看到它）来判断具体发生了哪种错误，从而让代码采取不同的处理方式。比如，也许你想忽略某些错误，但不忽略另一些。

标准只为 `errno` 定义了三个值，不过你的系统无疑定义了更多。标准定义的这三个值是：

| `errno` | 说明 |
| --- | --- |
| `EDOM` | 数学运算超出定义域。 |
| `EILSEQ` | 多字节字符到宽字符编码中的无效序列。 |
| `ERANGE` | 运算结果超出指定类型所能表示的范围。 |

问题在于不同系统为 `errno` 定义的值各不相同，因此除了上面这 3 个之外，它的可移植性并不算太好。好消息是，这些值至少在类 Unix 系统之间大体上是可移植的。

#### 返回值

什么也不返回！抱歉啦！

#### 示例

`fseek()` 出错时会返回 `-1` 并设置 `errno`，我们就拿它来演示。对 `stdin` 进行定位毫无意义，所以应该会产生错误：

```c
#include <stdio.h>
#include <errno.h> // 本示例中必须包含它才能看到 "errno"

int main(void)
{
    if (fseek(stdin, 10L, SEEK_SET) < 0)
        perror("fseek");

    fclose(stdin); // 停止使用这个流

    if (fseek(stdin, 20L, SEEK_CUR) < 0) {

        // 专门检查 errno，看看发生了哪种错误……
        // 这在 Linux 上有效，但在其他系统上
        // 情况可能会有所不同！

        if (errno == EBADF) {
            perror("fseek again, EBADF");
        } else {
            perror("fseek again");
        }
    }
}
```

输出为：

```text
fseek: Illegal seek
fseek again, EBADF: Bad file descriptor
```

#### 另见

`feof()`, `ferror()`, `strerror()`

# `<stdlib.h>` 标准库函数

以下部分函数有用于处理不同类型的变体：`atoi()`、`strtod()`、`strtol()`、`abs()` 和 `div()`。为简洁起见，此处仅列出其中一个。

| 函数 | 说明 |
| --- | --- |
| `_Exit()` | 退出当前正在运行的程序，头也不回 |
| `abort()` | 突然中止程序执行 |
| `abs()` | 计算整数的绝对值 |
| `aligned_alloc()` | 分配按特定边界对齐的内存 |
| `at_quick_exit()` | 设置程序快速退出时运行的处理函数 |
| `atexit()` | 设置程序退出时运行的处理函数 |
| `atof()` | 将字符串转换为浮点值 |
| `atoi()` | 将字符串中的整数转换为整数类型 |
| `bsearch()` | （可能）对对象数组执行二分查找 |
| `calloc()` | 为任意用途分配并清零内存 |
| `div()` | 计算两个数的商和余数 |
| `exit()` | 退出当前正在运行的程序 |
| `free()` | 释放一块内存区域 |
| `getenv()` | 获取环境变量的值 |
| `malloc()` | 为任意用途分配内存 |
| `mblen()` | 返回多字节字符中的字节数 |
| `mbstowcs()` | 将多字节字符串转换为宽字符串 |
| `mbtowc()` | 将多字节字符转换为宽字符 |
| `qsort()` | （可能）对某些数据执行快速排序 |
| `quick_exit()` | 快速退出当前正在运行的程序 |
| `rand()` | 返回一个伪随机数 |
| `realloc()` | 调整先前已分配内存块的大小 |
| `srand()` | 为内置伪随机数生成器设置种子 |
| `strtod()` | 将字符串转换为浮点数 |
| `strtol()` | 将字符串转换为整数 |
| `system()` | 运行外部程序 |
| `wcstombs()` | 将宽字符串转换为多字节字符串 |
| `wctomb()` | 将宽字符转换为多字节字符 |

`<stdlib.h>` 头文件里打包了各种各样——容我斗胆说一句——五花八门的杂项函数。这些功能包括：

- 数字到字符串的转换
- 字符串到数字的转换
- 伪随机数生成
- 动态内存分配
- 退出程序的多种方式
- 运行外部程序的能力
- 二分查找（或某种快速查找）
- 快速排序（或某种快速排序算法）
- 整数算术函数
- 多字节字符、宽字符及字符串的转换

所以嘛，你懂的……什么都沾一点。

## `<stdlib.h>` 类型与宏

这里引入了几个新的类型和宏，不过其中有些也可能在其他地方有定义：

| 类型 | 说明 |
| --- | --- |
| `size_t` | 由 `sizeof` 返回，也在其他地方使用 |
| `wchar_t` | 用于宽字符操作 |
| `div_t` | 供 `div()` 函数使用 |
| `ldiv_t` | 供 `ldiv()` 函数使用 |
| `lldiv_t` | 供 `lldiv()` 函数使用 |

还有一些宏：

| 宏 | 说明 |
| --- | --- |
| `NULL` | 我们的指针老朋友 |
| `EXIT_SUCCESS` | 一切顺利时的良好退出状态 |
| `EXIT_FAILURE` | 事情搞砸时的良好退出状态 |
| `RAND_MAX` | `rand()` 函数所能返回的最大值 |
| `MB_CUR_MAX` | 当前区域设置下单个多字节字符的最大字节数 |

大致就是这样。里面有好多好玩又实用的函数。咱们来逐个瞧瞧吧！

---

## `atof()`

将字符串转换为浮点值

#### 概要

```c
#include <stdlib.h>

double atof(const char *nptr);
```

#### 说明

遥想当年，它代表的是“ASCII-To-Floating”（ASCII 转浮点）[^50]，但如今没人敢这么粗俗地叫它了。

不过核心意思还是一样的：我们要把一个包含数字和（可选）小数点的字符串转换成浮点值。前导空白字符会被忽略，转换会在遇到第一个无效字符时停止。

如果结果超出 `double` 的表示范围，行为是未定义的。

它的工作方式通常就像你调用了 `strtod()` 一样：

```c
strtod(nptr, NULL)
```

所以请查看那个参考页以获取更多信息。

事实上，`strtod()` 明显更好用，你大概率应该直接用它。

#### 返回值

返回字符串转换后的 `double` 值。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    double x = atof("3.141593");

    printf("%f\n", x); // 3.141593
}
```

#### 另见

`atoi()`、`strtod()`

---

## `atoi()`、`atol()`、`atoll()`

将字符串中的整数转换为整数类型

#### 概要

```c
#include <stdlib.h>

int atoi(const char *nptr);

long int atol(const char *nptr);

long long int atoll(const char *nptr);
```

#### 说明

遥想当年，`atoi()` 代表的是“ASCII-To_Integer”（ASCII 转整数）[^51]，但现在的规范里已经只字不提这个来历了。

这些函数接收一个包含数字的字符串，并将其转换为指定返回类型的整数。前导空白字符会被忽略。转换在遇到第一个无效字符时停止。

如果结果超出返回类型的表示范围，行为是未定义的。

它们的工作方式通常就像你调用了 `strtol()` 系列函数一样：

```c
atoi(nptr)   // 基本等同于……
(int)strtol(nptr, NULL, 10)

atol(nptr)   // 基本等同于……
strtol(nptr, NULL, 10)

atoll(nptr)  // 基本等同于……
strtoll(nptr, NULL, 10)
```

再说一次，`strtol()` 系列函数通常更好用，所以我推荐用它们来代替这几个函数。

#### 返回值

返回与返回类型相对应的整数结果。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int x = atoi("3490");

    printf("%d\n", x); // 3490
}
```

#### 另见

`atof()`、`strtol()`

---

## `strtod()`、`strtof()`、`strtold()`

将字符串转换为浮点数

#### 概要

```c
#include <stdlib.h>

double strtod(const char * restrict nptr, char ** restrict endptr);

float strtof(const char * restrict nptr, char ** restrict endptr);

long double strtold(const char * restrict nptr, char ** restrict endptr);
```

#### 说明

这几个函数非常漂亮，既能把字符串转换成浮点数（甚至能转换成 NaN 或无穷大），还顺带提供了一些错误检查功能。

首先，前导空白字符会被跳过。

接着，函数会尝试将字符转换为浮点结果。最后，当遇到无效字符（或 NUL 字符）时，它们会将 `endptr` 设置为指向该无效字符。

如果你不关心第一个无效字符在哪里，把 `endptr` 设为 `NULL` 即可。

如果你没有把 `endptr` 设为 `NULL`，那么当转换过程中没有发现任何非法字符时，它会指向一个 NUL 字符。也就是说：

```c
if (*endptr == '\0') {
    printf("What a perfectly-formed number!\n");
} else {
    printf("I found badness in your number: \"%s\"\n", endptr);
}
```

但你猜怎么着！你还可以把字符串转换成特殊值，比如 NaN 和无穷大（Infinity）！

如果 `nptr` 指向包含 `INF` 或 `INFINITY`（大写或小写均可）的字符串，就会返回无穷大值。

如果 `nptr` 指向包含 `NAN` 的字符串，则会返回一个（安静的、非发信号的）NaN。你还可以在括号中放入由 `0`-`9`、`a`-`z`、`A`-`Z` 和 `_` 组成的字符序列来给 `NAN` 加标签：

```c
NAN(foobar_3490)
```

编译器如何处理这个标签是由实现定义的，但它可以用来指定不同种类的 NaN。

如果你以 `0x`（或 `0X`）开头，还可以指定带 2 的幂次指数（$2^x$）的十六进制数。对于指数部分，使用 `p` 后跟一个十进制指数。（你不能用 `e`，因为 `e` 是合法的十六进制数字！）

示例：

```text
0xabc.123p15
```

它的计算结果是 `0xabc.123` $\times 2^(15)$。

你可以输入多达 `FLT_DECIMAL_DIG`、`DBL_DECIMAL_DIG` 或 `LDBL_DECIMAL_DIG` 位数字，并获得对应类型正确舍入后的结果。

#### 返回值

返回转换后的数值。如果字符串中没有数字，则返回 `0`。`endptr` 会被设为指向第一个无效字符；如果所有字符都已被消耗，则指向 NUL 终止符。

如果发生上溢，会返回与输入同号的 `HUGE_VAL`、`HUGE_VALF` 或 `HUGE_VALL`，并将 `errno` 设为 `ERANGE`。

如果发生下溢，会返回与输入同号、最接近零的最小数值，且 `errno` 可能会被设为 `ERANGE`。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    char *inp = "  123.4567beej";
    char *badchar;

    double val = strtod(inp, &badchar);

    printf("Converted string to %f\n", val);
    printf("Encountered bad characters: %s\n", badchar);

    val = strtod("987.654321beej", NULL);
    printf("Ignoring bad chars for result: %f\n", val);

    val = strtod("11.2233", &badchar);

    if (*badchar == '\0')
        printf("No bad chars: %f\n", val);
    else
        printf("Found bad chars: %f, %s\n", val, badchar);
}
```

输出：

```text
Converted string to 123.456700
Encountered bad characters: beej
Ignoring bad chars: 987.654321
No bad chars: 11.223300
```

#### 另见

`atof()`、`strtol()`

---

## `strtol()`、`strtoll()`、`strtoul()`、`strtoull()`

将字符串转换为整数

#### 概要

```c
#include <stdlib.h>

long int strtol(const char * restrict nptr,
                char ** restrict endptr, int base);

long long int strtoll(const char * restrict nptr,
                      char ** restrict endptr, int base);

unsigned long int strtoul(const char * restrict nptr,
                          char ** restrict endptr, int base);

unsigned long long int strtoull(const char * restrict nptr,
                                char ** restrict endptr, int base);
```

#### 说明

这些函数像 `atoi()` 一样将字符串转换为整数，但多了一些花哨实用的功能。

最值得注意的是，它们能告诉你转换是从哪里开始出错的，也就是说无效字符（如果有的话）出现在什么位置。前导空格会被忽略。数字前面可以带有 `+` 或 `-` 号。

基本思路是：如果一切顺利，这些函数会返回字符串中包含的整数值；如果你传入了 `char **` 类型的 `endptr`，它还会把 `endptr` 设为指向字符串末尾的 NUL 字符。

如果事情不顺利，它们会把 `endptr` 设为指向第一个出岔子的字符。也就是说，如果你正在以十进制转换 `103z2!` 这个值，它们会让 `endptr` 指向 `z`，因为那是第一个非数字字符。

如果你压根不想做这类错误检查，给 `endptr` 传入 `NULL` 就行。

等等——我刚才是不是说我们还可以指定转换用的进制？是的！我确实说了。虽然数制（进制）[^52]超出了本文档的范围，但最广为人知的几种肯定是二进制（基数 2）、八进制（基数 8）、十进制（基数 10）和十六进制（基数 16）。

你可以通过第三个参数指定转换所用的进制。支持的基数范围是 2 到 36，数位不区分大小写，从 `0` 一直到 `Z`。

如果你将基数指定为 `0`，函数会尽力自行判断进制。除以下几种情况外，它默认按十进制处理：

> 二进制转换是 C23 新增的功能！

- 如果数字以 `0b` 或 `0B` 开头，则按二进制（基数 2）处理
- 如果数字以 `0` 开头，则按八进制（基数 8）处理
- 如果数字以 `0x` 或 `0X` 开头，则按十六进制（基数 16）处理

区域设置（locale）可能会影响这些函数的行为。

#### 返回值

返回转换后的值。

如果 `endptr` 不为 `NULL`，它会被设为指向第一个无效字符；如果没有执行任何转换，则指向字符串开头；如果所有字符都有效，则指向字符串末尾的 NUL 字符。

如果发生溢出，会返回以下值之一：`LONG_MIN`、`LONG_MAX`、`LLONG_MIN`、`LLONG_MAX`、`ULONG_MAX`、`ULLONG_MAX`，并且 `errno` 会被设为 `ERANGE`。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    // 所有输出均为十进制（基数 10）

    printf("%ld\n", strtol("123", NULL, 0));    // 123
    printf("%ld\n", strtol("123", NULL, 10));   // 123
    printf("%ld\n", strtol("101010", NULL, 2)); // 二进制，42
    printf("%ld\n", strtol("123", NULL, 8));    // 八进制，83
    printf("%ld\n", strtol("123", NULL, 16));   // 十六进制，291

    printf("%ld\n", strtol("0123", NULL, 0));   // 八进制，83
    printf("%ld\n", strtol("0x123", NULL, 0));  // 十六进制，291

    char *badchar;
    long int x = strtol("  1234beej", &badchar, 0);

    printf("Value is %ld\n", x);                // Value is 1234
    printf("Bad chars at \"%s\"\n", badchar);   // Bad chars at "beej"
}
```

输出：

```text
123
123
42
83
291
83
291
Value is 1234
Bad chars at "beej"
```

#### 另见

`atoi()`、`strtod()`、`setlocale()`、`strtoimax()`、`strtoumax()`

---

## `rand()`

返回一个伪随机数

#### 概要

```c
#include <stdlib.h>

int rand(void);
```

#### 说明

该函数返回一个范围在 `0` 到 `RAND_MAX`（含两端）之间的伪随机数。（`RAND_MAX` 至少为 32767。）

如果你想把它限制在某个特定范围内，经典做法是用取模运算符 `%` 强行约束，不过如果 `RAND_MAX+1` 不是你取模的那个数的整数倍，这样做会引入偏差[^53]。如何处理这个问题超出了本指南的范围。

如果你想生成一个介于 `0` 和 `1`（含两端）之间的浮点数，可以把结果除以 `RAND_MAX`；如果不想包含 `1`，就除以 `RAND_MAX+1`。不过当然，这种做法也有超出本指南范围的问题[^54]。

简而言之，`rand()` 是轻松获取质量可能不怎么样的随机数的好办法。拿来写你正在做的那个小游戏，八成够用了。

C 标准规范进一步指出：

> 对于所生成的随机序列的质量不作任何保证，而且已知某些实现生成的序列在低位上具有令人沮丧的非随机性。有特定需求的应用程序应当使用已知能够满足其需求的生成器。

如果你需要更强的随机源，你的操作系统上大概已经自带了不错的随机数生成器。例如，Linux 用户有 `getrandom()`，而 Windows 有 `CryptGenRandom()`。

对于要求更高的随机数任务，像 GNU 科学计算库（GNU Scientific Library）[^55]这样的库可能会派上用场。

在大多数实现中，`rand()` 每次运行程序生成的数字都是完全相同的。为了绕过这一点，你需要向随机数生成器传入一个种子，让它从不同的位置起步。你可以用 `srand()` 来做到这一点。

#### 返回值

返回一个范围在 `0` 到 `RAND_MAX`（含两端）之间的随机数。

#### 示例

请注意，以下所有示例都不会产生完全均匀的分布。但对非专业肉眼来说已经够用了，而且在可以接受中等质量随机数的一般场景下非常常见。

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    printf("RAND_MAX = %d\n", RAND_MAX);

    printf("0 to 9: %d\n", rand() % 10);

    printf("10 to 44: %d\n", rand() % 35 + 10);
    printf("0 to 0.99999: %f\n", rand() / ((float)RAND_MAX + 1));
    printf("10.5 to 15.7: %f\n", 10.5 + 5.2 * rand() / (float)RAND_MAX);
}
```

在我的系统上的输出：

```text
RAND_MAX = 2147483647
0 to 9: 3
10 to 44: 21
0 to 0.99999: 0.783099
10.5 to 15.7: 14.651888
```

用当前时间为随机数生成器设置种子的示例：

```c
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int main(void)
{
    // time(NULL) 极有可能返回自 1970 年 1 月 1 日以来的秒数：

    srand(time(NULL));

    for (int i = 0; i < 5; i++)
        printf("%d\n", rand());
}
```

#### 另见

`srand()`

---

## `srand()`

为内置伪随机数生成器设置种子

#### 概要

```c
#include <stdlib.h>

void srand(unsigned int seed);
```

#### 说明

伪随机数生成有一个见不得人的小秘密：它们是完全确定性的。它们身上压根没有任何随机可言，只不过看起来像随机的罢了。

如果你使用 `rand()` 并多次运行程序，可能会发现有点不对劲：它一遍又一遍地生成完全相同的随机数。

为了把结果打乱，我们需要给伪随机数生成器一个新的“起点”（如果你愿意这么叫的话）。我们称之为**种子**（seed）。它只是一个普通数字，但会作为后续数字生成的基础。给它不同的种子，你就会得到不同的随机数序列；给它相同的种子，你就会得到与该种子对应的完全相同的随机数序列[^56]。

所以如果你在开始用 `rand()` 生成数字之前调用 `srand(3490)`，你每次都会得到相同的序列。调用 `srand(37)` 同样会让你每次都得到相同的序列，只不过这个序列和用 `srand(3490)` 得到的那个不一样。

但如果不能把种子写死在代码里（因为那样每次都会得到相同的序列），那该怎么做呢？

一种非常常见的做法是用自 1970 年 1 月 1 日以来的秒数（这个日期被称为 Unix 纪元[^57]）来给生成器播撒种子。这听起来挺随意的，但妙就妙在它正好就是大多数实现中调用库函数 `time(NULL)` 返回的值[^58]。

我们在下面的示例里就会这么做。

如果你不调用 `srand()`，效果等同于调用了 `srand(1)`。

#### 返回值

什么也不返回！

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>
#include <time.h> // 用于调用 time()

int main(void)
{
    srand(time(NULL));

    for (int i = 0; i < 5; i++)
        printf("%d\n", rand() % 32);
}
```

输出：

```text
4
20
22
14
9
```

随后再次运行的输出：

```text
19
0
31
31
24
```

#### 另见

`rand()`、`time()`

---

## `aligned_alloc()`

分配按特定边界对齐的内存

#### 概要

```c
#include <stdlib.h>

void *aligned_alloc(size_t alignment, size_t size);
```

#### 说明

也许你真正想要的是 `malloc()` 或 `calloc()`，而不是这个函数。但如果你确定不是，那就继续往下看！

通常你不需要操心对齐问题，因为 `malloc()` 和 `realloc()` 提供的内存区域都已按适合任何数据类型使用的要求做好了对齐[^59]。

但如果你需要更特定的对齐方式，就可以用这个函数来指定。

用完这块内存区域后，务必调用 `free()` 将其释放。

不要给 `size` 传 `0`。它八成不会做出任何你想要的事。

如果你好奇的话，所有动态分配的内存都会在程序结束时由系统自动释放。话虽如此，显式地把你分配的一切都 `free()` 掉被视为一种良好的编程规范（Good Form）。这样一来，其他程序员就不会觉得你写代码邋里邋遢的。

#### 返回值

返回指向新分配的、按指定边界对齐的内存的指针。如果出错则返回 `NULL`。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

int main(void)
{
    int *p = aligned_alloc(256, 10 * sizeof(int));

    // 纯属好玩，咱们把它转成 intptr_t 并对 256 取模，
    // 确保它确实对齐在了 256 字节边界上。
    //
    // 这大概属于某种实现定义的行为，但我打赌它能行。

    intptr_t ip = (intptr_t)p;

    printf("%ld\n", ip % 256); // 0!

    // 释放它
    free(p);
}
```

#### 另见

`malloc()`、`calloc()`、`free()`

---

## `calloc()`、`malloc()`

为任意用途分配内存

#### 概要

```c
#include <stdlib.h>

void *calloc(size_t nmemb, size_t size);

void *malloc(size_t size);
```

#### 说明

这两个函数都用于分配通用内存。分配出的内存会妥善对齐，足以存储任何数据类型。

`malloc()` 会分配一整块连续的、字节数恰好等于指定值的内存。这块内存里可能装满了垃圾数据。（如果你愿意，可以用 `memset()` 将其清零。）

`calloc()` 的不同之处在于，它为 `nmemb` 个对象分配空间，每个对象占 `size` 字节。（用 `malloc()` 也能做到同样的事，但乘法得你自己算。）

`calloc()` 还有一个额外特性：它会把所有内存都清零为 `0`。

所以如果你本来就打算把内存清零，用 `calloc()` 大概是更省心的选择。如果你不需要清零，调用 `malloc()` 就能省去这笔开销。

用完这块内存区域后，请调用 `free()` 将其释放。

不要给 `size` 传 `0`。它八成不会做出任何你想要的事。

如果你好奇的话，所有动态分配的内存都会在程序结束时由系统自动释放。话虽如此，显式地把你分配的一切都 `free()` 掉被视为一种良好的编程规范（Good Form）。这样一来，其他程序员就不会觉得你写代码邋里邋遢的。

#### 返回值

两个函数都返回指向崭新分配内存的指针；如果出了岔子，则返回 `NULL`。

#### 示例

对比使用 `malloc()` 和 `calloc()` 分配 5 个 `int`：

```c
#include <stdlib.h>

int main(void)
{
    // 为 5 个 int 分配空间
    int *p = malloc(5 * sizeof(int));

    p[0] = 12;
    p[1] = 30;

    // 为 5 个 int 分配空间
    // （同时将该内存清零为 0）
    int *q = calloc(5, sizeof(int));

    q[0] = 12;
    q[1] = 30;

    // 全部搞定
    free(p);
    free(q);
}
```

#### 另见

`aligned_alloc()`、`free()`

---

## `free()`

释放一块内存区域

#### 概要

```c
#include <stdlib.h>

void free(void *ptr);
```

#### 说明

还记得你从 `malloc()`、`calloc()` 或 `aligned_alloc()` 那里拿回来的指针吗？把那个指针传给 `free()`，就能释放与之关联的内存。

如果你不这么做，这块内存就会永永远远一直保持已分配状态！（好吧，至少会持续到你的程序退出为止。）

趣味冷知识：`free(NULL)` 什么也不会做。你可以安全地这么调用。有时候这挺方便的。

不要去 `free()` 一个已经被 `free()` 过的指针。也不要去 `free()` 一个并非从内存分配函数拿回来的指针。那样做会**很糟糕**[^60]。

#### 返回值

什么也不返回！

#### 示例

```c
#include <stdlib.h>

int main(void)
{
    // 为 5 个 int 分配空间
    int *p = malloc(5 * sizeof(int));

    p[0] = 12;
    p[1] = 30;

    // 释放那块空间
    free(p);
}
```

#### 另见

`malloc()`、`calloc()`、`aligned_alloc()`

---

## `realloc()`

调整先前已分配内存块的大小

#### 概要

```c
#include <stdlib.h>

void *realloc(void *ptr, size_t size);
```

#### 说明

该函数接收一个指向先前由 `malloc()` 或 `calloc()` 分配的内存的指针，并将其大小调整为新的尺寸。

如果新尺寸比旧尺寸小，超出新尺寸部分的任何数据都会被丢弃。

如果新尺寸比旧尺寸大，多出来的那部分新内存是未初始化的。（你可以用 `memset()` 将其清零。）

重要提示：内存位置可能会移动！当你调整大小时，系统可能需要把这块内存搬迁到一个更大的连续区块中。如果发生了这种情况，`realloc()` 会帮你把旧数据复制到新位置。

正因如此，务必要把返回值保存到你的指针变量里，以便在内存搬家时更新到新位置。（另外，一定要做好错误检查，免得用 `NULL` 覆盖掉你原来的指针，造成内存泄漏。）

你也可以对用 `aligned_alloc()` 分配的内存调用 `realloc()`，但如果内存块发生了移动，它可能会丢失原有的对齐属性。

#### 返回值

返回指向调整大小后的内存区域的指针。它可能与传入的 `ptr` 相同，也可能是其他某个位置。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    // 为 5 个 int 分配空间
    int *p = malloc(5 * sizeof(int));

    p[0] = 12;
    p[1] = 30;

    // 重新分配 10 个字节
    int *new_p = realloc(p, 10 * sizeof(int));

    if (new_p == NULL) {
        printf("Error reallocing\n");
    } else {
        p = new_p; // 没问题，咱们保留它
        p[7] = 99;
    }

    // 全部搞定
    free(p);
}
```

#### 另见

`malloc()`、`calloc()`

---

## `abort()`

突然中止程序执行

#### 概要

```c
#include <stdlib.h>

_Noreturn void abort(void);
```

#### 说明

该函数会立即异常终止程序执行。请仅在罕见、意料之外的情况下使用它。

已打开的流可能不会被刷新。已创建的临时文件可能不会被删除。退出处理函数也不会被调用。

程序会向环境返回一个非零的退出状态。

在某些系统上，`abort()` 可能会产生核心转储（dump core）[^61]，但这超出了 C 标准规范的范围。

你也可以通过调用 `raise(SIGABRT)` 来达到与 `abort()` 等效的效果，不过我真不知道你为啥要那么干。

在中途拦下 `abort()` 调用的唯一可移植方法，是用 `signal()` 捕获 `SIGABRT`，然后在信号处理函数中调用 `exit()`。

#### 返回值

该函数永不返回。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    int bad_thing = 1;

    if (bad_thing) {
        printf("This should never have happened!\n");
        fflush(stdout); // 确保消息输出出去
        abort();
    }
}
```

在我的系统上，这段代码输出：

```text
This should never have happened!
zsh: abort (core dumped)  ./foo
```

#### 另见

`signal()`

---

## `atexit()`、`at_quick_exit()`

设置程序退出时运行的处理函数

#### 概要

```c
#include <stdlib.h>

int atexit(void (*func)(void));

int at_quick_exit(void (*func)(void));
```

#### 说明

当程序通过 `exit()` 正常退出，或者从 `main()` 返回时，它会在离开前查找先前注册的处理函数并加以调用。这些处理函数是通过 `atexit()` 注册的。

你可以把它想象成：“嘿，待会儿你要退出的时候，顺手把这几件额外的事儿也办了。”

对于 `quick_exit()` 调用，你可以使用 `at_quick_exit()` 函数为其注册处理函数[^62]。

`exit()` 和 `quick_exit()` 的处理函数之间没有交叉，也就是说，调用其中一个时，另一个所注册的处理函数一个都不会触发。

你可以注册多个处理函数——`exit()` 和 `quick_exit()` 各自至少支持注册 32 个处理函数。

这些函数的参数 `func` 看起来有点古怪——它是一个指向待调用函数的指针。基本上你只要把要调用的函数名填进去（后面别带括号）就行了。请看下面的示例。

如果你在 `atexit()` 处理函数内部调用 `atexit()`（或在 `at_quick_exit()` 处理函数内部做同样操作），新注册的函数是否会被调用是未指明的。所以还是在退出之前就把它们全注册好吧。

退出时，这些函数会按照与注册顺序相反的顺序被调用。

#### 返回值

这些函数成功时返回 `0`，失败时返回非零值。

#### 示例

`atexit()`：

```c
#include <stdio.h>
#include <stdlib.h>

void exit_handler_1(void)
{
    printf("Exit handler 1 called!\n");
}

void exit_handler_2(void)
{
    printf("Exit handler 2 called!\n");
}

int main(void)
{
    atexit(exit_handler_1);
    atexit(exit_handler_2);

    exit(0);
}
```

输出为：

```text
Exit handler 2 called!
Exit handler 1 called!
```

以及一个使用 `quick_exit()` 的类似示例：

```c
#include <stdio.h>
#include <stdlib.h>

void exit_handler_1(void)
{
    printf("Exit handler 1 called!\n");
}

void exit_handler_2(void)
{
    printf("Exit handler 2 called!\n");
}

int main(void)
{
    at_quick_exit(exit_handler_1);
    at_quick_exit(exit_handler_2);

    quick_exit(0);
}
```

#### 另见

`exit()`、`quick_exit()`

---

## `exit()`、`quick_exit()`、`_Exit()`

退出当前正在运行的程序

#### 概要

```c
#include <stdlib.h>

_Noreturn void exit(int status);

_Noreturn void quick_exit(int status);

_Noreturn void _Exit(int status);
```

#### 说明

这些函数全都会让程序退出，只是各自执行的清理程度不同。

`exit()` 做的清理最彻底，也是最正常的退出方式。

`quick_exit()` 次之。

`_Exit()` 则毫不客气地甩手撂挑子，当场直接暴走退游。

调用 `exit()` 或 `quick_exit()` 中的任意一个，都会按与注册顺序相反的顺序调用各自对应的 `atexit()` 或 `at_quick_exit()` 处理函数。

`exit()` 会刷新所有流并删除所有临时文件。

`quick_exit()` 或 `_Exit()` 可能不会干这些贴心活儿。

`_Exit()` 甚至连任何退出处理函数都不会调用。

对于所有这三个函数，退出状态都会返回给环境。

已定义的退出状态包括：

| 状态 | 说明 |
| --- | --- |
| `EXIT_SUCCESS` | 通常在一切顺利时返回 |
| `0` | 与 `EXIT_SUCCESS` 相同 |
| `EXIT_FAILURE` | 哦豁！妥妥的失败！ |
| 任意正值 | 通常表示某种其他失败 |

> OS X 注意事项：不支持 `quick_exit()`。

#### 返回值

这些函数全都永不返回。

#### 示例

```c
#include <stdlib.h>

int main(void)
{
    int contrived_exit_type = 1;

    switch(contrived_exit_type) {
        case 1:
            exit(EXIT_SUCCESS);

        case 2:
            // OS X 中不支持
            quick_exit(EXIT_SUCCESS);

        case 3:
            _Exit(2);
    }
}
```

#### 另见

`atexit()`、`at_quick_exit()`

---

## `getenv()`

获取环境变量的值

#### 概要

```c
#include <stdlib.h>

char *getenv(const char *name);
```

#### 说明

运行环境通常会提供一些在程序运行前就已设置好的变量，你可以在运行时访问它们。

当然，具体细节取决于操作系统，但这些变量本质上是键/值对（key/value pair），你可以将键作为 `name` 参数传给 `getenv()` 来获取对应的值。

不允许修改该函数返回的字符串内容。

标准库在这方面提供的功能相当有限，不过你的操作系统通常会提供更强大的相关接口。

#### 返回值

返回指向该环境变量值的指针；如果该变量不存在，则返回 `NULL`。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    printf("PATH is %s\n", getenv("PATH"));
}
```

输出（在我的环境中做了截断）：

```text
PATH is /usr/bin:/usr/local/bin:/usr/sbin:/home/beej/.cargo/bin [...]
```

---

## `system()`

运行外部程序

#### 概要

```c
#include <stdlib.h>

int system(const char *string);
```

#### 说明

该函数会运行一个外部程序，然后返回到调用者。

它运行程序的具体方式由系统定义，但通常你可以像在命令行中执行命令那样传入字符串，包括搜索 `PATH` 环境变量等。

并非所有系统都具备此功能，但你可以通过向 `system()` 传入 `NULL` 来检测：观察它返回 `0`（没有可用的命令处理器）还是非零值（有可用的命令处理器！太棒了！）。

如果你要获取用户输入并将其传给 `system()` 调用，务必极其小心地用反斜杠转义所有特殊 Shell 字符（所有非字母数字的字符），以防坏人趁机运行你不希望执行的东西。

#### 返回值

如果传入 `NULL`，当存在可用的命令处理器时（即 `system()` 确实能够工作）返回非零值。

否则返回一个由实现定义的值。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    printf("Here's a directory listing:\n\n");

    system("ls -l"); // 运行此命令并返回

    printf("\nAll done!\n");
}
```

输出：

```text
Here's a directory listing:

total 92
drwxr-xr-x 3 beej beej 4096 Oct 14 21:38 bin
drwxr-xr-x 2 beej beej 4096 Dec 20 20:07 examples
-rwxr-xr-x 1 beej beej 16656 Feb 23 21:49 foo
-rw-rw-rw- 1 beej beej 155 Feb 23 21:49 foo.c
-rw-r--r-- 1 beej beej 1350 Jan 27 22:11 Makefile
-rw-r--r-- 1 beej beej 4644 Jan 18 09:12 README.md
drwxr-xr-x 3 beej beej 4096 Feb 23 20:21 src
drwxr-xr-x 6 beej beej 4096 Feb 21 20:24 stage
drwxr-xr-x 2 beej beej 4096 Sep 27 20:54 translations
drwxr-xr-x 2 beej beej 4096 Sep 27 20:54 website

All done!
```

---

## `bsearch()`

对对象数组进行二分查找（大概吧）

#### 概要

```c
#include <stdlib.h>

// C23 之前：
void *bsearch(const void *key, const void *base,
              size_t nmemb, size_t size,
              int (*compar)(const void *, const void *));

// C23：
QVoid *bsearch(const void *key, QVoid *base,
               size_t nmemb, size_t size,
               int (*compar)(const void *, const void *));
```

#### 说明

这个长得有点吓人的函数用于在数组中查找某个值。

它大概率采用的是二分查找，或者是某种快速高效的查找算法——但标准规范里其实并没有明确规定。

不过，数组必须是已经排好序的！所以大概率就是二分查找了。

- `key` 是指向待查找值的指针。
- `base` 是指向数组起始位置的指针——数组必须已经排好序！
- `nmemb` 是数组中元素的个数。
- `size` 是数组中每个元素的 `sizeof` 大小。
- `compar` 是指向比较函数的指针，用于将 `key` 与其他值进行比较。

比较函数接收 `key` 作为第一个参数，接收待比较的值作为第二个参数。如果 `key` 小于该值，它应返回一个负数；如果 `key` 等于该值，返回 `0`；如果 `key` 大于该值，返回一个正数。

如果类型支持减法运算，这通常可以直接用 `key` 减去待比较的值来计算。

比较字符串时，可以直接使用 `strcmp()` 函数的返回值。

再强调一次：在调用 `bsearch()` 之前，数组必须先按照该比较函数定义的顺序排好序。幸运的是，你只需用同一个比较函数调用 `qsort()` 就能轻松搞定。

这是一个通用函数——它可以搜索任何类型的数组、查找任何内容。代价是你必须自己编写比较函数。

其实这并没有看起来那么吓人，往下看示例就明白了。

#### 返回值

该函数返回指向所找到值的指针；如果找不到，则返回 `NULL`。

C23 新增：如果 `base` 是 `const`，那么 `bsearch()` 函数的返回类型也会是 `const`。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int compar(const void *key, const void *value)
{
    const int *k = key, *v = value; // 需要 int 指针，而不是 void 指针

    return *k - *v;
}

int main(void)
{
    int a[9] = {2, 6, 9, 12, 13, 18, 20, 32, 47};

    int *r, key;

    key = 12; // 12 在数组中
    r = bsearch(&key, a, 9, sizeof(int), compar);
    printf("Found %d\n", *r);

    key = 30; // 找不到 30
    r = bsearch(&key, a, 9, sizeof(int), compar);
    if (r == NULL)
        printf("Didn't find 30\n");

    // 使用匿名键进行查找，指向 32 的指针
    r = bsearch(&(int){32}, a, 9, sizeof(int), compar);
    printf("Found %d\n", *r); // 找到了
}
```

输出：

```text
Found 12
Didn't find 30
Found 32
```

#### 另见

`strcmp()`、`qsort()`

---

## `qsort()`

对数据进行快速排序（大概吧）

#### 概要

```c
#include <stdlib.h>

void qsort(void *base, size_t nmemb, size_t size,
           int (*compar)(const void *, const void *));
```

#### 说明

该函数会对一个数据数组进行原地[^63]快速排序（或其他某种大概率很快的排序算法）。

与 `bsearch()` 一样，它与具体数据类型无关。只要你能定义出元素间的相对顺序，任何数据都可以排序，无论是 `int`、`struct` 还是其他任何类型。

同样像 `bsearch()` 一样，你需要提供一个比较函数来执行实际的比较操作。

- `base` 是指向待排序数组起始位置的指针。
- `nmemb` 是数组中元素的个数。
- `size` 是数组中每个元素的 `sizeof` 大小。
- `compar` 是指向比较函数的指针。

比较函数接收指向数组中两个元素的指针作为参数并进行比较。如果第一个参数小于第二个参数，它应返回一个负数；如果两者相等，返回 `0`；如果第一个参数大于第二个参数，返回一个正数。

如果支持减法运算，这通常可以通过用第一个参数减去第二个参数来计算。

对于字符串，可以直接利用 `strcmp()` 函数的返回值来确定排序顺序。

如果你要对 `struct` 排序，只需将你想用来排序的特定字段相减即可。

列表排好序后，同一个比较函数还可以直接交给 `bsearch()` 来执行查找。

如果想反向排序，只需用第二个参数减去第一个参数，也就是对 `compar()` 的返回值取反。

#### 返回值

不返回任何值！

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int compar(const void *elem0, const void *elem1)
{
    const int *x = elem0, *y = elem1; // 需要 int 指针，而不是 void 指针

    if (*x > *y) return 1;
    if (*x < *y) return -1;
    return 0;
}

int main(void)
{
    int a[9] = {14, 2, 3, 17, 10, 8, 6, 1, 13};

    // 对列表排序

    qsort(a, 9, sizeof(int), compar);

    // 打印排序后的列表

    for (int i = 0; i < 9; i++)
        printf("%d ", a[i]);

    putchar('\n');

    // 使用同一个 compar() 函数进行二分查找，
    // 查找 17（作为匿名对象传入）

    int *r = bsearch(&(int){17}, a, 9, sizeof(int), compar);
    printf("Found %d!\n", *r);
}
```

输出：

```text
1 2 3 6 8 10 13 14 17
Found 17!
```

#### 另见

`strcmp()`、`bsearch()`

---

## `abs()`、`labs()`、`llabs()`

计算整数的绝对值

#### 概要

```c
#include <stdlib.h>

int abs(int j);
long int labs(long int j);
long long int llabs(long long int j);
```

#### 说明

计算 `j` 的绝对值。如果你忘了什么是绝对值，它就是 `j` 到零的距离。

换句话说，如果 `j` 是负数，就以正数形式返回它；如果它是正数，还是以正数形式返回它。永远保持积极，享受生活。

如果结果无法表示，其行为是未定义的。尤其要留心无符号数的上半区间。

#### 返回值

返回 `j` 的绝对值 $|j|$。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    printf("|-2| = %d\n", abs(-2));
    printf("|4| = %d\n", abs(4));
}
```

输出：

```text
|-2| = 2
|4| = 4
```

#### 另见

`fabs()`

---

## `div()`、`ldiv()`、`lldiv()`

计算两个数的商和余数

#### 概要

```c
#include <stdlib.h>

div_t div(int numer, int denom);
ldiv_t ldiv(long int numer, long int denom);
lldiv_t lldiv(long long int numer, long long int denom);
```

#### 说明

这组函数可以一次性为你算出两个数的商和余数。

它们返回一个包含两个字段的结构体：`quot` 和 `rem`，这两个字段的类型与 `numer` 和 `denom` 的类型一致。请注意，每个函数返回的都是不同版本的 `div_t`。

这些 `div_t` 变体等价于以下定义：

```c
typedef struct {
    int quot, rem;
} div_t;

typedef struct {
    long int quot, rem;
} ldiv_t;

typedef struct {
    long long int quot, rem;
} lldiv_t;
```

为什么要用这些函数而不是直接用除法运算符？

《C99 原理说明》（C99 Rationale）中这样解释：

> 由于 C89 在涉及负操作数时，对有符号整数除法的语义是实现定义的，因此发明了 `div` 和 `ldiv`（以及 C99 中的 `lldiv`），以便为有符号整数的除法和取余运算提供明确规定的语义。所采用的语义与 Fortran 中的相同。由于这些函数同时返回商和余数，它们也能方便地高效建模那些在同一次运算中同时计算这两个结果的底层硬件。表 7.2 总结了这些函数的语义。

事实上，K&R2（C89）也写道：

> 对于负操作数，`/` 的截断方向以及 `%` 结果的符号均取决于具体机器 [……]

《C99 原理说明》接着详细列出了使用 `div()` 系列函数时，给定分子和分母的符号所对应的商和余数的符号：

| `numer` | `denom` | `quot` | `rem` |
| --- | --- | --- | --- |
| + | + | + | + |
| − | + | − | − |
| + | − | − | + |
| − | − | + | − |

#### 返回值

返回一个 `div_t`、`ldiv_t` 或 `lldiv_t` 结构体，其 `quot` 和 `rem` 字段中分别装入了 `numer/denom` 运算得到的商和余数。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>

int main(void)
{
    div_t d = div(64, -7);

    printf("64 / -7 = %d\n", d.quot);
    printf("64 %% -7 = %d\n", d.rem);
}
```

输出：

```text
64 / -7 = -9
64 % -7 = 1
```

#### 另见

`fmod()`、`remainder()`

---

## `mblen()`

返回多字节字符所占的字节数

#### 概要

```c
#include <stdlib.h>

int mblen(const char *s, size_t n);
```

#### 说明

如果你在字符串中有一个多字节字符，该函数会告诉你它占了多少个字节。

`n` 是 `mblen()` 在放弃之前最多扫描的字节数。

如果 `s` 是 `NULL` 指针，则检测当前编码是否具有状态相关性（state dependency），详见下方返回值说明。如果存在移位状态，它还会将其重置。

该函数的行为受当前区域设置（locale）影响。

#### 返回值

返回编码该字符所用的字节数；如果在接下来的 `n` 个字节中没有有效的多字节字符，则返回 `-1`。

或者，如果 `s` 为 `NULL`，则在当前编码具有状态相关性时返回真（非零值）。

#### 示例

在本示例中，我使用了扩展字符集直接在源码中写入 Unicode 字符。如果你的环境不支持这样做，请改用 `\uXXXX` 转义序列。

```c
#include <stdio.h>
#include <stdlib.h>
#include <locale.h>

int main(void)
{
    setlocale(LC_ALL, "");

    printf("State dependency: %d\n", mblen(NULL, 0));
    printf("Bytes for €: %d\n", mblen("€", 5));
    printf("Bytes for \u00e9: %d\n", mblen("\u00e9", 5)); // \u00e9 == é
    printf("Bytes for &: %d\n", mblen("&", 5));
}
```

输出（在我的环境中编码是 UTF-8，但你的情况可能会有所不同）：

```text
State dependency: 0
Bytes for €: 3
Bytes for é: 2
Bytes for &: 1
```

#### 另见

`mbtowc()`、`mbstowcs()`、`setlocale()`

---

## `mbtowc()`

将多字节字符转换为宽字符

#### 概要

```c
#include <stdlib.h>

int mbtowc(wchar_t * restrict pwc, const char * restrict s, size_t n);
```

#### 说明

如果你有一个多字节字符，该函数会将其转换为宽字符，并存储在 `pwc` 所指向的地址处。最多会分析该多字节字符的 `n` 个字节。

如果 `pwc` 为 `NULL`，则不会存储转换结果字符。（当你只想获取返回值时这很有用。）

如果 `s` 是 `NULL` 指针，则检测当前编码是否具有状态相关性，详见下方返回值说明。如果存在移位状态，它还会将其重置。

该函数的行为受当前区域设置（locale）影响。

#### 返回值

返回编码该宽字符所用的多字节字节数；如果在接下来的 `n` 个字节中没有有效的多字节字符，则返回 `-1`。

如果 `s` 指向 NUL 字符，则返回 `0`。

或者，如果 `s` 为 `NULL`，则在当前编码具有状态相关性时返回真（非零值）。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>
#include <locale.h>
#include <wchar.h>

int main(void)
{
    setlocale(LC_ALL, "");

    printf("State dependency: %d\n", mbtowc(NULL, NULL, 0));

    wchar_t wc;
    int bytes;

    bytes = mbtowc(&wc, "€", 5);

    printf("L'%lc' takes %d bytes as multibyte char '€'\n", wc, bytes);
}
```

在我系统上的输出：

```text
State dependency: 0
L'€' takes 3 bytes as multibyte char '€'
```

#### 另见

`mblen()`、`mbstowcs()`、`wcstombs()`、`setlocale()`

---

## `wctomb()`

将宽字符转换为多字节字符

#### 概要

```c
#include <stdlib.h>

int wctomb(char *s, wchar_t wc);
```

#### 说明

如果你手头有一个宽字符，可以用这个函数把它变成多字节字符。

宽字符 `wc` 会被转换为多字节字符，并存储在 `s` 所指向的字符串中。`s` 指向的缓冲区长度至少应为 `MB_CUR_MAX` 个字符。请注意，`MB_CUR_MAX` 会随区域设置（locale）而变化。

如果 `wc` 是一个 NUL 宽字符，则在写入重置移位状态所需的字节（如果有的话）之后，会在 `s` 中存入一个 NUL 字符。

如果 `s` 是 `NULL` 指针，则检测当前编码是否具有状态相关性，详见下方返回值说明。如果存在移位状态，它还会将其重置。

该函数的行为受当前区域设置（locale）影响。

#### 返回值

返回编码该多字节字符所用的字节数；如果 `wc` 不对应任何有效的多字节字符，则返回 `-1`。

或者，如果 `s` 为 `NULL`，则在当前编码具有状态相关性时返回真（非零值）。

#### 示例

```c
#include <stdio.h>
#include <stdlib.h>
#include <locale.h>
#include <wchar.h>

int main(void)
{
    setlocale(LC_ALL, "");

    printf("State dependency: %d\n", mbtowc(NULL, NULL, 0));

    int bytes;
    char mb[MB_CUR_MAX + 1];

    bytes = wctomb(mb, L'€');
    mb[bytes] = '\0';

    printf("L'€' takes %d bytes as multibyte char '%s'\n", bytes, mb);
}
```

在我系统上的输出：

```text
State dependency: 0
L'€' takes 3 bytes as multibyte char '€'
```

#### 另见

`mbtowc()`、`mbstowcs()`、`wcstombs()`、`setlocale()`

---

## `mbstowcs()`

将多字节字符串转换为宽字符字符串

#### 概要

```c
#include <stdlib.h>

size_t mbstowcs(wchar_t * restrict pwcs, const char * restrict s, size_t n);
```

#### 说明

如果你有一个多字节字符串（也就是普通字符串），可以用这个函数将其转换为宽字符字符串。

最多会将 `n` 个宽字符从源字符串 `s` 写入目标缓冲区 `pwcs`。

NUL 字符会被存储为一个宽 NUL 字符。

不可移植的 POSIX 扩展：如果你使用的是符合 POSIX 标准的库，当你只关心返回值时，该函数允许将 `pwcs` 设为 `NULL`。最值得注意的是，这样就能得到多字节字符串中的字符个数（而 `strlen()` 统计的是字节数）。

#### 返回值

返回写入目标缓冲区 `pwcs` 的宽字符数。

如果遇到无效的多字节字符，则返回 `(size_t)(-1)`。

如果返回值等于 `n`，说明结果没有以 NUL 字符结尾。

#### 示例

这段源码使用了扩展字符集。如果你的编译器不支持，你需要将其替换为 `\u` 转义序列。

```c
#include <stdio.h>
#include <stdlib.h>
#include <locale.h>
#include <string.h>

int main(void)
{
    setlocale(LC_ALL, "");

    wchar_t wcs[128];
    char *s = "€200 for this spoon?"; // 20 个字符

    size_t char_count, byte_count;

    char_count = mbstowcs(wcs, s, 128);
    byte_count = strlen(s);

    printf("Wide string: L\"%ls\"\n", wcs);
    printf("Char count : %zu\n", char_count); // 20
    printf("Byte count : %zu\n\n", byte_count); // 在我的系统上是 22

    // POSIX 扩展：允许为目标缓冲区传入 NULL，
    // 这样就可以只使用返回值（如果没有发生错误，
    // 返回值就是字符串的字符数）

    s = "§¶°±π€•"; // 7 个字符

    char_count = mbstowcs(NULL, s, 0); // 仅限 POSIX，不可移植
    byte_count = strlen(s);

    printf("Multibyte str: \"%s\"\n", s);
    printf("Char count : %zu\n", char_count); // 7
    printf("Byte count : %zu\n", byte_count); // 在我的系统上是 16
}
```

在我系统上的输出（字节数取决于你的编码）：

```text
Wide string: L"€200 for this spoon?"
Char count : 20
Byte count : 22

Multibyte str: "§¶°±π€•"
Char count : 7
Byte count : 16
```

#### 另见

`mblen()`、`mbtowc()`、`wcstombs()`、`setlocale()`

---

## `wcstombs()`

将宽字符字符串转换为多字节字符串

#### 概要

```c
#include <stdlib.h>

size_t wcstombs(char * restrict s, const wchar_t * restrict pwcs, size_t n);
```

#### 说明

如果你有一个宽字符字符串，并希望把它变成多字节字符串，那这个函数就是为你准备的！

它会读取 `pwcs` 指向的宽字符，并将它们转换为多字节字符存入 `s` 中。写入 `s` 的字节数不会超过 `n`。

不可移植的 POSIX 扩展：如果你使用的是符合 POSIX 标准的库，当你只关心返回值时，该函数允许将 `s` 设为 `NULL`。最值得注意的是，这样就能得到将这些宽字符编码为多字节字符串所需的字节数。

#### 返回值

返回写入 `s` 的字节数；如果其中某个字符无法编码为多字节字符串，则返回 `(size_t)(-1)`。

如果返回值等于 `n`，说明结果没有以 NUL 字符结尾。

#### 示例

这段源码使用了扩展字符集。如果你的编译器不支持，你需要将其替换为 `\u` 转义序列。

```c
#include <stdio.h>
#include <stdlib.h>
#include <locale.h>
#include <string.h>

int main(void)
{
    setlocale(LC_ALL, "");

    char mbs[128];
    wchar_t *wcs = L"€200 for this spoon?"; // 20 个字符

    size_t byte_count;

    byte_count = wcstombs(mbs, wcs, 128);

    printf("Wide string: L\"%ls\"\n", wcs);
    printf("Multibyte : \"%s\"\n", mbs);
    printf("Byte count : %zu\n\n", byte_count); // 在我的系统上是 22

    // POSIX 扩展：允许为目标缓冲区传入 NULL，
    // 这样就可以只使用返回值（如果没有发生错误，
    // 返回值就是字符串的字符数）

    wcs = L"§¶°±π€•"; // 7 个字符

    byte_count = wcstombs(NULL, wcs, 0); // 仅限 POSIX，不可移植

    printf("Wide string: L\"%ls\"\n", wcs);
    printf("Byte count : %zu\n", byte_count); // 在我的系统上是 16
}
```

在我系统上的输出（字节数取决于你的编码）：

```text
Wide string: L"€200 for this spoon?"
Multibyte : "€200 for this spoon?"
Byte count : 22

Wide string: L"§¶°±π€•"
Byte count : 16
```

#### 另见

`mblen()`、`wctomb()`、`mbstowcs()`、`setlocale()`

---

## `memalignment()`

#### 概要

C23 新增！

```c
#include <stdlib.h>

size_t memalignment(const void * p);
```

#### 说明

该函数会返回所指向对象的内存对齐值（以字节为单位）。

它的设计意图是获取与 `alignof` 相同的信息，只不过这次可以对无类型的 `void*` 指针使用。

你之所以可能需要这样做，是因为在各种平台上，未对齐的数据可能会导致访问变慢甚至根本无法使用。

#### 返回值

返回 `p` 的整数对齐值，该值必为 2 的幂。如果传入 `NULL`，则返回 `0`。

返回 `0` 意味着该指针不能用于访问任何类型的对象。

#### 示例

（注意：我手头的编译器目前都不支持这个函数，因此下面的代码基本上未经测试。）

该特性的提案建议可以写一个宏来判断某个指针是否满足特定类型的对齐要求，我们就直接“借用”它作为示例吧：

```c
#include <stdio.h>
#include <stdalign.h>
#include <stdlib.h>

#define isaligned(P, T) (memalignment (P) >= alignof(T))

void check(void *p)
{
    printf("%lu %lu\n", memalignment(p), alignof(int));
    if (isaligned(p, int)) {
        puts("The pointer p is well-aligned for an int! :)");

        // 所以我可以放心地这样做：

        int *i = p;
        *i = 3490;

    } else
        puts("The pointer p is poorly-aligned for an int! :(");
}

int main(void)
{
    char *p = malloc(10);

    check(p);
    check(p + 1);
}
```

#### 另见

`alignof()`、`alignas()`、`max_align_t`

# `<stdnoreturn.h>` 不返回函数相关宏

该头文件提供了一个宏 `noreturn`，它是 `_Noreturn` 的便捷别名。

使用这个宏可以向编译器表明某个函数永远不会返回到调用者。如果被这样标记的函数竟然返回了，其行为是未定义的。

下面是一个使用示例：

```c
#include <stdio.h>
#include <stdlib.h>
#include <stdnoreturn.h>

noreturn void foo(void) // 这个函数永远不应该返回！
{
    printf("Happy days\n");

    exit(1); // 而且它确实没有返回——它在这里就退出了！
}

int main(void)
{
    foo();
}
```

就这么简单。

# `<string.h>` 字符串操作

| 函数 | 说明 |
| --- | --- |
| `memccpy()` | 将一块内存区域复制到另一块，遇到指定字符时停止。 |
| `memchr()` | 在内存中查找字符首次出现的位置。 |
| `memcmp()` | 比较两块内存区域。 |
| `memcpy()` | 将一块内存区域复制到另一块。 |
| `memmove()` | 移动一块（可能重叠的）内存区域。 |
| `memset()` | 将一块内存区域设置为指定值。 |
| `memset_explicit()` | 以不可被编译器优化掉的方式，将一块内存区域设置为指定值。 |
| `strcat()` | 将两个字符串拼接（连接）在一起。 |
| `strchr()` | 在字符串中查找字符首次出现的位置。 |
| `strcmp()` | 比较两个字符串。 |
| `strcoll()` | 根据区域设置（locale）比较两个字符串。 |
| `strcpy()` | 复制一个字符串。 |
| `strcspn()` | 查找字符串开头不包含指定字符集中任何字符的长度。 |
| `strdup()` | 在堆上复制一个字符串副本。 |
| `strerror()` | 返回给定错误码对应的可读错误信息。 |
| `strlen()` | 返回字符串的长度。 |
| `strncat()` | 将两个字符串拼接（连接）在一起，带长度限制。 |
| `strncmp()` | 比较两个字符串，带长度限制。 |
| `strncpy()` | 复制字符串，带长度限制。 |
| `strndup()` | 在堆上复制一个字符串副本，带长度限制。 |
| `strpbrk()` | 在字符串中搜索指定字符集中的任意字符。 |
| `strrchr()` | 在字符串中查找字符最后一次出现的位置。 |
| `strspn()` | 查找字符串开头完全由指定字符集组成的长度。 |
| `strstr()` | 在字符串中查找子串。 |
| `strtok()` | 将字符串拆分为词元（token）。 |
| `strxfrm()` | 对字符串进行转换，使其可按类似 `strcoll()` 的方式进行比较。 |

正如本指南前面提到过的，C 语言中的字符串就是内存中以 NUL 字符（`'\0'`）结尾的一串字节序列。末尾的这个 NUL 非常重要，因为它能让所有这些字符串函数（以及 `printf()`、`puts()` 和其他所有处理字符串的函数）知道字符串到底在哪里结束。

幸运的是，当你使用这里提供的众多函数操作字符串时，它们都会替你加上 NUL 终止符，所以你其实很少需要自己去操心它。（不过有时还是需要的，尤其是当你一个字符一个字符地从零构建字符串的时候。）

在本节中，你会找到从字符串中提取子串、拼接字符串、获取字符串长度等各种函数，不一而足。

## `memcpy()`, `memccpy()`, `memmove()`

将内存字节从一个位置复制到另一个位置

#### 概要

`memccpy()` 是 C23 新增的函数！

```c
#include <string.h>

void *memcpy(void * restrict s1, const void * restrict s2, size_t n);

void *memccpy(void * restrict s1, const void * restrict s2, int c,
              size_t n);

void *memmove(void *s1, const void *s2, size_t n);
```

#### 说明

这些函数用于复制内存——想复制多少字节就复制多少字节！你想指定多少字节，就从源位置复制多少字节到目标位置！

`memccpy()` 还额外提供了一个选项：在源内存中遇到某个特定字符后即停止复制。

`memcpy()` 系列与 `memmove()` 的主要区别在于，前者不能安全地复制重叠的内存区域，而后者可以。

我说不好你为什么要选用 `memcpy()` 而不是 `memmove()`，但我猜它可能性能更好一些。

参数顺序有特定讲究：目标在前，源在后。我记这个顺序的窍门是它就像 `=` 赋值语句一样：目标在左边。

#### 返回值

为了方便使用，这些函数都会返回你传入的参数 `s1`。

#### 示例

```c
#include <string.h>

int main(void)
{
    char s[100] = "Goats";
    char t[100];

    memcpy(t, s, 6);        // 复制不重叠的内存

    memmove(s + 2, s, 6);   // 复制重叠的内存
}
```

#### 另见

`strcpy()`, `strncpy()`

---

## `strcpy()`, `strncpy()`

复制一个字符串

#### 概要

```c
#include <string.h>

char *strcpy(char *dest, char *src);

char *strncpy(char *dest, char *src, size_t n);
```

#### 说明

这些函数将一个字符串从一个地址复制到另一个地址，遇到 `src` 字符串的 NUL 终止符时停止。

`strncpy()` 与 `strcpy()` 类似，只不过实际上只会复制前 `n` 个字符。千万注意：如果在 `src` 字符串遇到 NUL 终止符之前就达到了上限 `n`，你的 `dest` 字符串就不会带有 NUL 终止符。千万小心！**千万小心！**

（如果 `src` 字符串的字符数少于 `n`，它的行为就和 `strcpy()` 一样。）

你可以自己把 `'\0'` 塞进去来终止字符串：

```c
char s[10];
char foo = "My hovercraft is full of eels."; // 超过 10 个字符

strncpy(s, foo, 9); // 只复制 9 个字符到位置 0-8
s[9] = '\0';        // 位置 9 放终止符
```

#### 返回值

两个函数都返回 `dest`，纯属方便你使用，不另收费。

#### 示例

```c
#include <string.h>

int main(void)
{
    char *src = "hockey hockey hockey hockey hockey hockey hockey hockey";
    char dest[20];

    int len;

    strcpy(dest, "I like "); // dest 现在是 "I like "

    len = strlen(dest);

    // 有点巧妙，我们用点指针算术和数学计算，把 src 尽可能多地
    // 追加到 dest 末尾，长度减 1 是为了给终止符留出空间：
    strncpy(dest+len, src, sizeof(dest)-len-1);

    // 记住 sizeof() 返回数组的字节大小，
    // 而一个 char 正好占一个字节：
    dest[sizeof(dest)-1] = '\0'; // 加上终止符

    // dest 现在是：      v 空终止符
    // I like hockey hocke
    // 01234567890123456789012345
}
```

#### 另见

`memcpy()`, `strcat()`, `strncat()`

---

## `strdup()`, `strndup()`

在堆上复制一个字符串副本

#### 概要

C23 新增！

```c
#include <string.h>

char *strdup(const char *s);

char *strndup(const char *s, size_t size);
```

#### 说明

这与 `strcpy()` 类似，只不过它会为新字符串分配空间，就像用 `malloc()` 分配的一样。

当你用完它返回的副本字符串指针后，应该调用 `free()` 将其释放。

`strndup()` 的工作方式相同，只是你可以限制复制的字节数。`strndup()` 总是会生成一个以 NUL 结尾的字符串。

#### 返回值

两个函数都返回指向新创建字符串的指针；如果无法为副本分配内存，则返回 `NULL`。

#### 示例

下面这个示例复制一个字符串，然后将副本的首字母转为大写。

```c
#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>

char *dup_cap(const char *s)
{
    char *d = strdup(s);

    if (d != NULL)
        d[0] = toupper(d[0]);

    return d;
}

int main(void)
{
    char *s = dup_cap("hello, world!");

    if (s != NULL)
        puts(s); // Hello, world!
    else
        puts("Error duplicating string");

    free(s);
}
```

#### 另见

`strcpy()`, `strncpy()`, `malloc()`, `free()`

---

## `strcat()`, `strncat()`

将两个字符串拼接成单个字符串

#### 概要

```c
#include <string.h>

int strcat(const char *dest, const char *src);

int strncat(const char *dest, const char *src, size_t n);
```

#### 说明

“拼接”（Concatenate），给不太熟这个词的朋友解释一下，就是“粘在一起”的意思。这些函数接收两个字符串，把它们粘在一起，并将结果存放在第一个字符串中。

这些函数在进行拼接时，完全不会考虑第一个字符串的大小。从实际效果来说，这意味着你可以硬把一个 2 兆字节的字符串塞进只有 10 字节的空间里。这会引发意料之外的后果——除非你本来就打算引发意料之外的后果，那它就会引发意料之中的意料之外的后果。

抛开技术玩笑不谈，你的老板和/或教授肯定会气炸。

如果你想确保不会越界写爆第一个字符串，请务必先检查两个字符串的长度，再做一点“高深莫测”的减法，确保空间装得下。

实际上，你也可以用 `strncat()` 并指定最大复制字符数，只拼接第二个字符串的前 `n` 个字符。

#### 返回值

和大多数字符串函数一样，这两个函数都返回指向目标字符串的指针。

#### 示例

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char dest[30] = "Hello";
    char *src = ", World!";
    char numbers[] = "12345678";

    printf("dest before strcat: \"%s\"\n", dest); // "Hello"

    strcat(dest, src);
    printf("dest after strcat:  \"%s\"\n", dest); // "Hello, world!"

    strncat(dest, numbers, 3); // 拼接 numbers 的前 3 个字符
    printf("dest after strncat: \"%s\"\n", dest); // "Hello, world!123"
}
```

注意我在上面的 `src` 和 `numbers` 中混用了指针和数组写法；对于字符串函数来说，这完全没问题。

#### 另见

`strlen()`

---

## `strcmp()`, `strncmp()`, `memcmp()`

比较两个字符串或内存区域并返回差值

#### 概要

```c
#include <string.h>

int strcmp(const char *s1, const char *s2);

int strncmp(const char *s1, const char *s2, size_t n);

int memcmp(const void *s1, const void *s2, size_t n);
```

#### 说明

所有这些函数都用于比较内存中的字节块。

`strcmp()` 和 `strncmp()` 操作的是以 NUL 结尾的字符串，而 `memcmp()` 则会比较你指定的字节数，沿途遇到任何 NUL 字符都会大摇大摆地忽略过去。

`strcmp()` 会把整个字符串一直比较到末尾，而 `strncmp()` 只比较字符串的前 `n` 个字符。

它们的返回值有点古怪。本质上返回的是两个字符串的差值，所以如果字符串相同，它会返回零（因为差值为零）。如果字符串不同，它会返回非零值；具体来说，它会找到第一个不匹配的字符，如果 `s1` 中的该字符小于 `s2` 中对应的字符，就返回小于零的值；如果 `s1` 中的该字符大于 `s2` 中的对应字符，就返回大于零的值。

所以如果它们返回 `0`，就说明比较结果相等（也就是说差值为 `0`）。

如果你有一个 `char*` 数组想排序，这些函数可以直接用作 `qsort()` 的比较函数。

#### 返回值

如果字符串或内存区域相同则返回零；如果 `s1` 中第一个不同的字符小于 `s2` 中对应的字符则返回小于零的值；如果 `s1` 中第一个不同的字符大于 `s2` 中对应的字符则返回大于零的值。

#### 示例

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char *s1 = "Muffin";
    char *s2 = "Muffin Sandwich";
    char *s3 = "Muffin";

    int r1 = strcmp("Biscuits", "Kittens");
    printf("%d\n", r1); // 打印 < 0，因为 'B' < 'K'

    int r2 = strcmp("Kittens", "Biscuits");
    printf("%d\n", r2); // 打印 > 0，因为 'K' > 'B'

    if (strcmp(s1, s2) == 0)
        printf("This won't get printed because the strings differ\n");

    if (strcmp(s1, s3) == 0)
        printf("This will print because s1 and s3 are the same\n");

    // 这写法有点怪……但如果字符串相同，它会返回 0，而 0 也可以看作
    // “假（false）”。非假即为“真（true）”，所以当字符串相同时
    // (!strcmp()) 就是真。没错，看着确实别扭，但你在实际代码里
    // 随处都能见到这种写法，不如早点习惯：

    if (!strcmp(s1, s3))
        printf("The strings are the same!\n");

    if (!strncmp(s1, s2, 6))
        printf("The first 6 characters of s1 and s2 are the same\n");
}
```

#### 另见

`memcmp()`, `qsort()`

---

## `strcoll()`

根据区域设置比较两个字符串

#### 概要

```c
#include <string.h>

int strcoll(const char *s1, const char *s2);
```

#### 说明

这基本上就是 `strcmp()`，只不过它能根据区域设置（locale）更好地处理带重音符号的字符。

举个例子，我的 `strcmp()` 会报告字符“é”（带重音符号）大于“f”。但这对按字母表排序来说几乎没什么用。

通过设置 `LC_COLLATE` 区域设置值（可以直接按名称设置，也可以通过 `LC_ALL` 设置），你可以让 `strcoll()` 按照当前区域设置更有意义的方式排序。比如，让“é”合情合理地排在“f”前面。

它也比 `strcmp()` 慢得多，所以非必要别用。关于潜在的提速方法，请参阅 `strxfrm()`。

#### 返回值

与其他字符串比较函数一样，如果 `s1` 小于 `s2`，`strcoll()` 返回负值；如果 `s1` 大于 `s2`，返回正值；如果两者相等，返回 `0`。

#### 示例

```c
#include <stdio.h>
#include <string.h>
#include <locale.h>

int main(void)
{
    setlocale(LC_ALL, "");

    // 如果你的源码字符集不支持在字符串中直接写 "é"，
    // 可以用 `\u00e9`（"é" 的 Unicode 码点）代替。

    printf("%d\n", strcmp("é", "f"));  // 报告 é > f，讨厌。
    printf("%d\n", strcoll("é", "f")); // 报告 é < f，耶！
}
```

#### 另见

`strcmp()`

---

## `strxfrm()`

按区域设置转换字符串以便比较

#### 概要

```c
#include <string.h>

size_t strxfrm(char * restrict s1, const char * restrict s2, size_t n);
```

#### 说明

这是个有点奇特的小函数，请耐心听我说完。

首先，如果你还没看的话，先去熟悉一下 `strcoll()`，因为这两个函数关系非常紧密。

好了！既然你回来了，你可以把 `strxfrm()` 想象成 `strcoll()` 内部机制的第一部分。

本质上，`strcoll()` 必须先把字符串转换成可以用 `strcmp()` 比较的形式。而且你每次调用 `strcoll()` 时，它都要对两个字符串分别调用 `strxfrm()` 来完成这个转换。

`strxfrm()` 接收字符串 `s2`，对其进行转换（使其准备好供 `strcmp()` 使用），并将结果存入 `s1`。它最多写入 `n` 个字节，防止我们遭遇可怕的缓冲区溢出。

不过等等——还有另一种模式！如果你给 `s1` 传 `NULL`、给 `n` 传 `0`，它会返回转换后的字符串本来会占用的字节数[^64]。如果你需要先分配空间来存放转换后的字符串，再拿去和另一个字符串用 `strcmp()` 比较，这个模式就非常有用。

直截了当地说，我想表达的是：和 `strcmp()` 相比，`strcoll()` 很慢。它每次都要对所有字符串运行 `strxfrm()`，做了大量额外工作。

事实上，我们可以像下面这样自己写一个，来看看它是怎么工作的：

```c
int my_strcoll(char *s1, char *s2)
{
    // 用 n = 0 来只获取转换后字符串的长度
    int len1 = strxfrm(NULL, s1, 0) + 1;
    int len2 = strxfrm(NULL, s2, 0) + 1;

    // 为每个字符串分配足够的空间
    char *d1 = malloc(len1);
    char *d2 = malloc(len2);

    // 转换字符串以便比较
    strxfrm(d1, s1, len1);
    strxfrm(d2, s2, len2);

    // 比较转换后的字符串
    int result = strcmp(d1, d2);

    // 释放转换后的字符串
    free(d2);
    free(d1);

    return result;
}
```

你可以从上面的第 12、13 和 16 行看到，我们是如何先转换两个输入字符串，再对结果调用 `strcmp()` 的。

那么为什么要有这个函数呢？直接调用 `strcoll()` 不就完事了吗？

道理在于：如果你有一个字符串，要拿它去和一大堆其他字符串逐一比较，你或许只想把这个字符串转换一次，然后用更快的 `strcmp()`，从而省掉上面函数里那一大堆重复工作。

我们会在下面的示例里演示这种做法。

#### 返回值

返回转换后序列的字节数。如果该值大于 `n`，那么 `s1` 中的结果是无意义的。

#### 示例

```c
#include <stdio.h>
#include <string.h>
#include <locale.h>
#include <stdlib.h>

// 转换一个字符串以便比较，返回由 malloc 分配的结果
char *get_xfrm_str(char *s)
{
    int len = strxfrm(NULL, s, 0) + 1;
    char *d = malloc(len);

    strxfrm(d, s, len);

    return d;
}

// 只做常规 strcoll() 一半的工作，因为第二个字符串
// 传进来时就已经转换好了。
int half_strcoll(char *s1, char *s2_transformed)
{
    char *s1_transformed = get_xfrm_str(s1);

    int result = strcmp(s1_transformed, s2_transformed);

    free(s1_transformed);

    return result;
}

int main(void)
{
    setlocale(LC_ALL, "");

    // 预先转换要用来作比较的字符串
    char *s = get_xfrm_str("éfg");

    // 反复与 "éfg" 进行比较
    printf("%d\n", half_strcoll("fgh", s)); // "fgh" > "éfg"
    printf("%d\n", half_strcoll("àbc", s)); // "àbc" < "éfg"
    printf("%d\n", half_strcoll("ĥij", s)); // "ĥij" > "éfg"

    free(s);
}
```

#### 另见

`strcoll()`

---

## `strchr()`, `strrchr()`, `memchr()`

在字符串中查找字符

#### 概要

```c
// C23 之前：

#include <string.h>

char *strchr(char *str, int c);

char *strrchr(char *str, int c);

void *memchr(const void *s, int c, size_t n);

// C23：

QChar *strchr(QChar *s, int c);

QChar *strrchr(QChar *s, int c);

QVoid *memchr(QVoid *s, int c, size_t n);
```

#### 说明

函数 `strchr()` 和 `strrchr()` 分别用于查找某个字母在字符串中首次或最后一次出现的位置。（`strrchr()` 中多出来的那个“r”代表“reverse”，即反向——它从字符串末尾开始往前找。）每个函数都会返回指向该 `char` 的指针；如果字符串中没找到这个字母，则返回 `NULL`。

`memchr()` 与之类似，只不过它不会在遇到第一个 NUL 字符时停止，而是会一直搜索完你指定的字节数。

相当直白。

如果你想在找到第一个匹配之后继续查找该字母的下一次出现，一种做法是用上一次的返回值加一再次调用该函数。（还记得指针算术吗？）如果你是反向查找，就减一。千万别一不小心越过字符串边界！

#### 返回值

返回指向该字母在字符串中出现位置的指针；如果未找到该字母，则返回 `NULL`。

#### 示例

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    // "Hello, world!"
    //       ^  ^   ^
    //       A  B   C

    char *str = "Hello, world!";
    char *p;

    p = strchr(str, ',');     // p 现在指向位置 A
    p = strrchr(str, 'o');    // p 现在指向位置 B

    p = memchr(str, '!', 13); // p 现在指向位置 C

    // 反复查找字母 'B' 的所有出现位置
    str = "A BIG BROWN BAT BIT BEEJ";

    for(p = strchr(str, 'B'); p != NULL; p = strchr(p + 1, 'B')) {
        printf("Found a 'B' here: %s\n", p);
    }
}
```

输出：

```
Found a 'B' here: BIG BROWN BAT BIT BEEJ
Found a 'B' here: BROWN BAT BIT BEEJ
Found a 'B' here: BAT BIT BEEJ
Found a 'B' here: BIT BEEJ
Found a 'B' here: BEEJ
```

---

## `strspn()`, `strcspn()`

返回完全由指定字符集组成（或完全不包含指定字符集）的字符串前缀长度

#### 概要

```c
#include <string.h>

size_t strspn(char *str, const char *accept);

size_t strcspn(char *str, const char *reject);
```

#### 说明

`strspn()` 会告诉你字符串中完全由 `accept` 字符集组成的长度。也就是说，它沿着 `str` 一直往后走，直到遇到一个不在该集合中的字符（即不被接受的字符），然后返回到目前为止走过的字符串长度。

`strcspn()` 的工作方式大同小异，只不过它沿着 `str` 往后走，直到遇到一个在 `reject` 集合中的字符（即要被拒绝的字符），然后返回到目前为止走过的字符串长度。

#### 返回值

对于 `strspn()`，返回全部由 `accept` 中字符组成的子串长度；对于 `strcspn()`，返回不包含 `reject` 中任何字符的子串长度。

#### 示例

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char str1[] = "a banana";
    char str2[] = "the bolivian navy on maenuvers in the south pacific";
    int n;

    // 在 str1 中，遇到非元音字母之前有多少个字母？
    n = strspn(str1, "aeiou");
    printf("%d\n", n); // n == 1，只有 "a"

    // 在 str1 中，遇到不是 a、b 或空格的字符之前有多少个字符？
    n = strspn(str1, "ab ");
    printf("%d\n", n); // n == 4，"a ba"

    // 在 str2 中，遇到 "y" 之前有多少个字符？
    n = strcspn(str2, "y");
    printf("%d\n", n); // n = 16，"the bolivian nav"
}
```

#### 另见

`strchr()`, `strrchr()`

---

## `strpbrk()`

在字符串中搜索指定字符集中的任意字符

#### 概要

```c
#include <string.h>

// C23 之前：

char *strpbrk(const char *s1, const char *s2);

// C23：

QChar *strpbrk(QChar *s1, const char *s2);
```

#### 说明

该函数在字符串 `s1` 中搜索字符串 `s2` 中出现的任意字符。

它就像 `strchr()` 在字符串中搜索某个特定字符一样，只不过它能匹配 `s2` 中的任意一个字符。

想想这威力！

#### 返回值

返回指向 `s1` 中第一个匹配字符的指针；如果未找到，则返回 `NULL`。

#### 示例

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    // 调用 strpbrk 后 p 指向这里
    //              v
    char *s1 = "Hello, world!";
    char *s2 = "dow!"; // 匹配其中任意字符

    char *p = strpbrk(s1, s2); // p 指向 o

    printf("%s\n", p); // "o, world!"
}
```

#### 另见

`strchr()`, `memchr()`

---

## `strstr()`

在一个字符串中查找另一个字符串

#### 概要

```c
#include <string.h>

// C23 之前：

char *strstr(const char *str, const char *substr);

// C23：

QChar *strstr(QChar *s1, const char *s2);
```

#### 说明

假设你有一段很长的字符串，想在里面找一个单词，或者任何你心仪的子串。那 `strstr()` 就是为你准备的！它会返回指向 `str` 中 `substr` 出现位置的指针！

#### 返回值

你会得到一个指向 `substr` 在 `str` 中出现位置的指针；如果找不到该子串，则返回 `NULL`。

#### 示例

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char *str = "The quick brown fox jumped over the lazy dogs.";
    char *p;

    p = strstr(str, "lazy");
    printf("%s\n", p == NULL? "null": p); // "lazy dogs."

    // 执行后 p 为 NULL，因为字符串 "wombat" 不在 str 中：
    p = strstr(str, "wombat");
    printf("%s\n", p == NULL? "null": p); // "null"
}
```

#### 另见

`strchr()`, `strrchr()`, `strspn()`, `strcspn()`

---

## `strtok()`

将字符串拆分为词元

#### 概要

```c
#include <string.h>

char *strtok(char *str, const char *delim);
```

#### 说明

如果你有一个包含一堆分隔符的字符串，想把它拆成一个个独立的小段，这个函数就能帮你搞定。

它的用法有点怪，但好在你在实际代码里每次见到它，它都怪得很一致。

基本上，第一次调用它时，你要把想拆分的字符串 `str` 作为第一个参数传进去。之后每次调用想从字符串里获取更多词元（token）时，则传 `NULL`。这确实有点奇怪，但 `strtok()` 会记住你最初传入的字符串，并继续替你把一个个词元剥离出来。

注意，它的实现方式是直接在词元后面塞入一个 NUL 终止符，然后返回指向该词元开头的指针。也就是说，你传入的原字符串会被破坏掉。如果你需要保留原字符串，务必把它的副本传给 `strtok()`，以免原件被毁。

#### 返回值

指向下一个词元的指针。如果词元已经取完，则返回 `NULL`。

#### 示例

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    // 将字符串拆分为一系列由空格或标点分隔的单词
    char str[] = "Where is my bacon, dude?";
    char *token;

    // 注意，使用 strtok() 时，下面这种 if-do-while 结构
    // 非常非常非常非常常见。

    // 获取第一个词元（确保确实有第一个词元！）
    if ((token = strtok(str, ".,?! ")) != NULL) {
        do {
            printf("Word: \"%s\"\n", token);

            // 现在，while 的继续条件会获取下一个词元（第一个参数传 NULL），
            // 只要词元不为 NULL 就继续循环：
        } while ((token = strtok(NULL, ".,?! ")) != NULL);
    }
}
```

输出：

```
Word: "Where"
Word: "is"
Word: "my"
Word: "bacon"
Word: "dude"
```

#### 另见

`strchr()`, `strrchr()`, `strspn()`, `strcspn()`

---

## `memset()`, `memset_explicit()`

将一块内存区域设置为某个特定值

#### 概要

`memset_explicit()` 是 C23 新增的函数！

```c
#include <string.h>

void *memset(void *s, int c, size_t n);

void *memset_explicit(void *s, int c, size_t n);
```

#### 说明

当你想把一块内存区域设置为某个特定值——具体来说就是转换为 `unsigned char` 后的 `c`——就用这个函数。

最常见的用法是把一个数组或 `struct` 清零。

`memset_explicit()` 唯一的区别在于它绝不会被编译器优化掉（而 `memset()` 有可能会）。设计它的初衷是让你能确确实实地从内存中清除敏感信息（比如密码），免得落入讨厌的黑客之手。

#### 返回值

`memset()` 和 `memset_explicit()` 都会返回你传入的 `s`，让你用起来称心如意。

#### 示例

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    struct banana {
        float ripeness;
        char *peel_color;
        int grams;
    };

    struct banana b;

    memset(&b, 0, sizeof b);

    printf("%d\n", b.ripeness == 0.0);    // 为真
    printf("%d\n", b.peel_color == NULL); // 为真
    printf("%d\n", b.grams == 0);         // 为真
}
```

#### 另见

`memcpy()`, `memmove()`

---

## `strerror()`

获取错误号对应的字符串版本

#### 概要

```c
#include <string.h>

char *strerror(int errnum);
```

#### 说明

这个函数与 `perror()` 联系紧密（后者会打印与 `errno` 对应的可读错误信息）。但 `strerror()` 不会直接打印，而是返回一个指向与区域设置相关的错误信息字符串的指针。

所以，如果你出于某种原因需要拿到这个字符串（比如打算用 `fprintf()` 把它写进文件之类的），这个函数就能把它交给你。你只需要把 `errno` 作为参数传进去就行。（回想一下，各种函数都会将 `errno` 设置为错误状态。）

其实你可以给 `errnum` 传任何你想传的整数。就算这个数字不对应任何已知的 `errno` 值，该函数也会返回某条信息。

`errno` 的具体值以及 `strerror()` 返回的字符串都是依赖系统的。

#### 返回值

与给定错误号对应的字符串错误信息。

你不得修改返回的字符串。

#### 示例

```c
#include <stdio.h>
#include <string.h>
#include <errno.h>

int main(void)
{
    FILE *fp = fopen("NONEXISTENT_FILE.TXT", "r");

    if (fp == NULL) {
        char *errmsg = strerror(errno);
        printf("Error %d opening file: %s\n", errno, errmsg);
    }
}
```

输出：

```
Error 2 opening file: No such file or directory
```

#### 另见

`perror()`

---

## `strlen()`

返回字符串的长度

#### 概要

```c
#include <string.h>

size_t strlen(const char *s);
```

#### 说明

该函数返回所传入的以 NUL 结尾的字符串的长度（不计末尾的 NUL 字符）。它的做法是沿着字符串一路走下去数字节，直到遇到 NUL 字符为止，所以会有点耗时。如果你需要反复获取同一个字符串的长度，请把它存到某个变量里。

#### 返回值

返回字符串中的字节数。注意，在多字节字符串中，这可能与字符数不同。

#### 示例

```c
#include <stdio.h>
#include <string.h>

int main(void)
{
    char *s = "Hello, world!"; // 13 个字符

    // 打印 "The string is 13 characters long."：

    printf("The string is %zu characters long.\n", strlen(s));
}
```

# `<tgmath.h>` 泛型数学函数

这些都是泛型宏，用来包装 `<math.h>` 和 `<complex.h>` 中的数学函数。本头文件会自动包含这两个头文件。

但从表面上看，你可以把它们理解为：调用比如 `sqrt()` 函数时可以传入任意类型，而不必操心它是 `double`、`long double` 还是 `complex`。

下面是已定义的宏——其中有些在实数域或复数域中没有对应函数。表格中实数函数和复数函数两列省略了类型后缀。所有泛型宏本身都没有类型后缀。

| 实数函数 | 复数函数 | 泛型宏 |
| --- | --- | --- |
| `acos` | `cacos` | `acos` |
| `asin` | `casin` | `asin` |
| `atan` | `catan` | `atan` |
| `acosh` | `cacosh` | `acosh` |
| `asinh` | `casinh` | `asinh` |
| `atanh` | `catanh` | `atanh` |
| `cos` | `ccos` | `cos` |
| `sin` | `csin` | `sin` |
| `tan` | `ctan` | `tan` |
| `cosh` | `ccosh` | `cosh` |
| `sinh` | `csinh` | `sinh` |
| `tanh` | `ctanh` | `tanh` |
| `exp` | `cexp` | `exp` |
| `log` | `clog` | `log` |
| `pow` | `cpow` | `pow` |
| `sqrt` | `csqrt` | `sqrt` |
| `fabs` | `cabs` | `fabs` |
| `atan2` | — | `atan2` |
| `fdim` | — | `fdim` |
| `cbrt` | — | `cbrt` |
| `floor` | — | `floor` |
| `ceil` | — | `ceil` |
| `fma` | — | `fma` |
| `copysign` | — | `copysign` |
| `fmax` | — | `fmax` |
| `erf` | — | `erf` |
| `fmin` | — | `fmin` |
| `erfc` | — | `erfc` |
| `fmod` | — | `fmod` |
| `exp2` | — | `exp2` |
| `frexp` | — | `frexp` |
| `expm1` | — | `expm1` |
| `hypot` | — | `hypot` |
| `ilogb` | — | `ilogb` |
| `ldexp` | — | `ldexp` |
| `lgamma` | — | `lgamma` |
| `llrint` | — | `llrint` |
| `llround` | — | `llround` |
| `log10` | — | `log10` |
| `log1p` | — | `log1p` |
| `log2` | — | `log2` |
| `logb` | — | `logb` |
| `lrint` | — | `lrint` |
| `lround` | — | `lround` |
| `nearbyint` | — | `nearbyint` |
| `nextafter` | — | `nextafter` |
| `nexttoward` | — | `nexttoward` |
| `remainder` | — | `remainder` |
| `remquo` | — | `remquo` |
| `rint` | — | `rint` |
| `round` | — | `round` |
| `scalbn` | — | `scalbn` |
| `scalbln` | — | `scalbln` |
| `tgamma` | — | `tgamma` |
| `trunc` | — | `trunc` |
| — | `carg` | `carg` |
| — | `cimag` | `cimag` |
| — | `conj` | `conj` |
| — | `cproj` | `cproj` |
| — | `creal` | `creal` |

## 示例

下面是一个对多种不同类型调用泛型 `sqrt()` 函数的示例。

```c
#include <stdio.h>
#include <tgmath.h>

int main(void)
{
    double x = 12.8;
    long double y = 34.9;
    double complex z = 1 + 2 * I;

    double x_result;
    long double y_result;
    double complex z_result;

    // 我们调用的是同一个 sqrt() 函数——它是泛型的！
    x_result = sqrt(x);
    y_result = sqrt(y);
    z_result = sqrt(z);

    printf("x_result: %f\n", x_result);
    printf("y_result: %Lf\n", y_result);
    printf("z_result: %f + %fi\n", creal(z_result), cimag(z_result));
}
```

输出：

```
x_result: 3.577709
y_result: 5.907622
z_result: 1.272020 + 0.786151i
```

# `<threads.h>` 多线程函数

| 函数 | 说明 |
| --- | --- |
| `call_once()` | 无论多少线程尝试，只调用函数一次 |
| `cnd_broadcast()` | 唤醒所有正在等待条件变量的线程 |
| `cnd_destroy()` | 释放条件变量占用的资源 |
| `cnd_init()` | 初始化条件变量以使其可供使用 |
| `cnd_signal()` | 唤醒一个正在等待条件变量的线程 |
| `cnd_timedwait()` | 带超时地等待条件变量 |
| `cnd_wait()` | 等待条件变量上的信号 |
| `mtx_destroy()` | 使用完毕后清理互斥量 |
| `mtx_init()` | 初始化互斥量以供使用 |
| `mtx_lock()` | 获取互斥量的锁 |
| `mtx_timedlock()` | 带超时地锁定互斥量 |
| `mtx_trylock()` | 尝试锁定互斥量，若无法锁定则立即返回 |
| `mtx_unlock()` | 完成临界区操作后释放互斥量 |
| `thrd_create()` | 创建一个新的执行线程 |
| `thrd_current()` | 获取调用线程的 ID |
| `thrd_detach()` | 使线程在退出时自动清理资源 |
| `thrd_equal()` | 比较两个线程描述符是否相等 |
| `thrd_exit()` | 停止并退出当前线程 |
| `thrd_join()` | 等待某个线程退出 |
| `thrd_yield()` | 暂停运行以便其他线程得以运行 |
| `tss_create()` | 创建新的线程特定存储 |
| `tss_delete()` | 清理线程特定存储变量 |
| `tss_get()` | 获取线程特定数据 |
| `tss_set()` | 设置线程特定数据 |

这一章里我们有不少好东西可以用：

- 线程（Threads）
- 互斥量（Mutexes）
- 条件变量（Condition Variables）
- 线程特定存储（Thread-Specific Storage）
- 最后但同样重要的是，向来充满乐趣的 `call_once()` 函数！

尽情享用吧！

## `call_once()`

**无论多少线程尝试，只调用函数一次**

#### 概要

```c
#include <threads.h>

void call_once(once_flag *flag, void (*func)(void));
```

#### 说明

如果你有一大堆线程都在执行同一段会调用某个函数的代码，但你只希望该函数运行一次，`call_once()` 就能帮上忙。

美中不足的是，被调用的函数不能返回任何值，也不能接收任何参数。

如果你需要比这更复杂的功能，就得自己设置一个线程安全的标志，比如 `atomic_flag`，或者用一个互斥量来保护它。

要使用这个函数，你需要传给它一个指向待执行函数的指针 `func`，以及一个指向 `once_flag` 类型标志的指针。

`once_flag` 是一个不透明类型，所以你只需要知道应该将它初始化为 `ONCE_FLAG_INIT` 就行了。

#### 返回值

无返回值。

#### 示例

```c
#include <stdio.h>
#include <threads.h>

once_flag of = ONCE_FLAG_INIT; // 像这样初始化它

void run_once_function(void)
{
    printf("I'll only run once!\n");
}

int run(void *arg)
{
    (void)arg;

    printf("Thread running!\n");

    call_once(&of, run_once_function);

    return 0;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t[THREAD_COUNT];

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_create(t + i, run, NULL);

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_join(t[i], NULL);
}
```

输出（每次运行可能会有所不同）：

```text
Thread running!
Thread running!
I'll only run once!
Thread running!
Thread running!
Thread running!
```

---

## `cnd_broadcast()`

**唤醒所有正在等待条件变量的线程**

#### 概要

```c
#include <threads.h>

int cnd_broadcast(cnd_t *cond);
```

#### 说明

这个函数和 `cnd_signal()` 一样，都是用来唤醒正在等待条件变量的线程的……只不过它不是只叫醒一个线程，而是把它们全部叫醒。

当然，只有一个线程能拿到互斥量，其余的还是得排队等轮到自己。但它们不再是睡着等信号了，而是睡着等重新获取互斥量。换句话说，它们已经蓄势待发了。

在某些特定情况下，这会产生截然不同的效果——用 `cnd_signal()` 可能会让你陷入死等。

如果你依赖后续线程来发出下一次 `cnd_signal()`，同时你又在 `while` 循环[^65]中调用了 `cnd_wait()`，而且没有任何线程被允许跳出循环，那你就会卡死。再也不会有线程从等待中被唤醒了。

但如果你调用 `cnd_broadcast()`，所有线程都会被唤醒，而且按理说至少会有一个线程被允许跳出 `while` 循环，从而让它得以在完成工作后广播下一次唤醒信号。

#### 返回值

视情况顺利与否，返回 `thrd_success` 或 `thrd_error`。

#### 示例

在下面的示例中，我们启动了一批线程，但只有当它们的 ID 与当前 ID 匹配时才允许运行。如果不匹配，它们就回去继续等待。

如果你用 `cnd_signal()` 来唤醒下一个线程，被唤醒的可能不是拥有正确 ID、应当运行的那个线程。如果不是，它就会重新回去睡觉，于是程序就挂起了（因为没有醒着的线程能再次调用 `cnd_signal()`）。

但如果你用 `cnd_broadcast()` 把它们全部唤醒，那么它们就会（一个接一个地）尝试跳出 `while` 循环。而其中必有一个能成功。

试着把 `cnd_broadcast()` 换成 `cnd_signal()`，看看很可能会发生的死锁。它不是每次都会发生，但通常会发生。

```c
#include <stdio.h>
#include <threads.h>

cnd_t condvar;
mtx_t mutex;

int run(void *arg)
{
    int id = *(int*)arg;

    static int current_id = 0;

    mtx_lock(&mutex);

    while (id != current_id) {
        printf("THREAD %d: waiting\n", id);
        cnd_wait(&condvar, &mutex);

        if (id != current_id)
            printf("THREAD %d: woke up, but it's not my turn!\n", id);
        else
            printf("THREAD %d: woke up, my turn! Let's go!\n", id);
    }

    current_id++;

    printf("THREAD %d: signaling thread %d to run\n", id, current_id);

    //cnd_signal(&condvar);
    cnd_broadcast(&condvar);
    mtx_unlock(&mutex);

    return 0;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t[THREAD_COUNT];
    int id[] = {4, 3, 2, 1, 0};

    mtx_init(&mutex, mtx_plain);
    cnd_init(&condvar);

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_create(t + i, run, id + i);

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_join(t[i], NULL);

    mtx_destroy(&mutex);
    cnd_destroy(&condvar);
}
```

使用 `cnd_broadcast()` 的示例运行结果：

```text
THREAD 4: waiting
THREAD 1: waiting
THREAD 3: waiting
THREAD 2: waiting
THREAD 0: signaling thread 1 to run
THREAD 2: woke up, but it's not my turn!
THREAD 2: waiting
THREAD 4: woke up, but it's not my turn!
THREAD 4: waiting
THREAD 3: woke up, but it's not my turn!
THREAD 3: waiting
THREAD 1: woke up, my turn! Let's go!
THREAD 1: signaling thread 2 to run
THREAD 4: woke up, but it's not my turn!
THREAD 4: waiting
THREAD 3: woke up, but it's not my turn!
THREAD 3: waiting
THREAD 2: woke up, my turn! Let's go!
THREAD 2: signaling thread 3 to run
THREAD 4: woke up, but it's not my turn!
THREAD 4: waiting
THREAD 3: woke up, my turn! Let's go!
THREAD 3: signaling thread 4 to run
THREAD 4: woke up, my turn! Let's go!
THREAD 4: signaling thread 5 to run
```

使用 `cnd_signal()` 的示例运行结果：

```text
THREAD 4: waiting
THREAD 1: waiting
THREAD 3: waiting
THREAD 2: waiting
THREAD 0: signaling thread 1 to run
THREAD 4: woke up, but it's not my turn!
THREAD 4: waiting

[deadlock at this point]
```

看到 `THREAD 0` 发出信号表示轮到 `THREAD 1` 了吗？但——坏消息——被唤醒的却是 `THREAD 4`。于是就没人能把流程继续下去了。而 `cnd_broadcast()` 会把它们全部唤醒，这样最终 `THREAD 1` 就会运行、跳出 `while` 循环，并广播唤醒下一个线程来运行。

#### 另见

`cnd_signal()`、`mtx_lock()`、`mtx_unlock()`

---

## `cnd_destroy()`

**释放条件变量占用的资源**

#### 概要

```c
#include <threads.h>

void cnd_destroy(cnd_t *cond);
```

#### 说明

这是 `cnd_init()` 的反向操作，应当在所有线程都不再使用某个条件变量时调用。

#### 返回值

无返回值！

#### 示例

这里是一个通用的条件变量示例，不过你可以在最后看到 `cnd_destroy()`。

```c
#include <stdio.h>
#include <threads.h>

cnd_t condvar;
mtx_t mutex;

int run(void *arg)
{
    (void)arg;

    mtx_lock(&mutex);

    printf("Thread: waiting...\n");
    cnd_wait(&condvar, &mutex);
    printf("Thread: running again!\n");

    mtx_unlock(&mutex);

    return 0;
}

int main(void)
{
    thrd_t t;

    mtx_init(&mutex, mtx_plain);
    cnd_init(&condvar);

    printf("Main creating thread\n");
    thrd_create(&t, run, NULL);

    // 休眠 0.1 秒，让另一个线程进入等待状态
    thrd_sleep(&(struct timespec){.tv_nsec=100000000L}, NULL);

    mtx_lock(&mutex);
    printf("Main: signaling thread\n");
    cnd_signal(&condvar);
    mtx_unlock(&mutex);

    thrd_join(t, NULL);

    mtx_destroy(&mutex);
    cnd_destroy(&condvar); // <-- 销毁条件变量
}
```

输出：

```text
Main creating thread
Thread: waiting...
Main: signaling thread
Thread: running again!
```

#### 另见

`cnd_init()`

---

## `cnd_init()`

**初始化条件变量以使其可供使用**

#### 概要

```c
#include <threads.h>

int cnd_init(cnd_t *cond);
```

#### 说明

这是 `cnd_destroy()` 的反向操作。它会为条件变量做好幕后准备工作，使其可供使用。

千万不要在没有先调用这个函数的情况下使用条件变量！

#### 返回值

如果一切顺利，返回 `thrd_success`。如果不太顺利，在系统内存不足时可能返回 `thrd_nomem`，发生其他任何错误时则返回 `thread_error`。

#### 示例

这里是一个通用的条件变量示例，不过你可以在 `main()` 开头看到 `cnd_init()`。

```c
#include <stdio.h>
#include <threads.h>

cnd_t condvar;
mtx_t mutex;

int run(void *arg)
{
    (void)arg;

    mtx_lock(&mutex);

    printf("Thread: waiting...\n");
    cnd_wait(&condvar, &mutex);
    printf("Thread: running again!\n");

    mtx_unlock(&mutex);

    return 0;
}

int main(void)
{
    thrd_t t;

    mtx_init(&mutex, mtx_plain);
    cnd_init(&condvar); // <-- 初始化条件变量

    printf("Main creating thread\n");
    thrd_create(&t, run, NULL);

    // 休眠 0.1 秒，让另一个线程进入等待状态
    thrd_sleep(&(struct timespec){.tv_nsec=100000000L}, NULL);

    mtx_lock(&mutex);
    printf("Main: signaling thread\n");
    cnd_signal(&condvar);
    mtx_unlock(&mutex);

    thrd_join(t, NULL);

    mtx_destroy(&mutex);
    cnd_destroy(&condvar);
}
```

输出：

```text
Main creating thread
Thread: waiting...
Main: signaling thread
Thread: running again!
```

#### 另见

`cnd_destroy()`

---

## `cnd_signal()`

**唤醒一个正在等待条件变量的线程**

#### 概要

```c
#include <threads.h>

int cnd_signal(cnd_t *cond);
```

#### 说明

如果你有一个线程（或一大堆线程）正在等待某个条件变量，这个函数会唤醒其中的一个继续运行。

可以与唤醒所有线程的 `cnd_broadcast()` 对比。有关何时该用那个而非这个的更多信息，请参阅 `cnd_broadcast()` 一节。

#### 返回值

视你的程序开心与否，返回 `thrd_success` 或 `thrd_error`。

#### 示例

这里是一个通用的条件变量示例，不过你可以在 `main()` 中间看到 `cnd_signal()`。

```c
#include <stdio.h>
#include <threads.h>

cnd_t condvar;
mtx_t mutex;

int run(void *arg)
{
    (void)arg;

    mtx_lock(&mutex);

    printf("Thread: waiting...\n");
    cnd_wait(&condvar, &mutex);
    printf("Thread: running again!\n");

    mtx_unlock(&mutex);

    return 0;
}

int main(void)
{
    thrd_t t;

    mtx_init(&mutex, mtx_plain);
    cnd_init(&condvar);

    printf("Main creating thread\n");
    thrd_create(&t, run, NULL);

    // 休眠 0.1 秒，让另一个线程进入等待状态
    thrd_sleep(&(struct timespec){.tv_nsec=100000000L}, NULL);

    mtx_lock(&mutex);
    printf("Main: signaling thread\n");
    cnd_signal(&condvar); // <-- 在这里向子线程发送信号！
    mtx_unlock(&mutex);

    thrd_join(t, NULL);

    mtx_destroy(&mutex);
    cnd_destroy(&condvar);
}
```

输出：

```text
Main creating thread
Thread: waiting...
Main: signaling thread
Thread: running again!
```

#### 另见

`cnd_init()`、`cnd_destroy()`

---

## `cnd_timedwait()`

**带超时地等待条件变量**

#### 概要

```c
#include <threads.h>

int cnd_timedwait(cnd_t *restrict cond, mtx_t *restrict mtx,
                  const struct timespec *restrict ts);
```

#### 说明

这个函数和 `cnd_wait()` 类似，只不过我们还可以指定一个超时时间。

请注意，即使在超时之后，线程仍然必须重新获取互斥量才能继续干活。主要区别在于，普通的 `cnd_wait()` 只会在收到 `cnd_signal()` 或 `cnd_broadcast()` 后尝试获取互斥量，而 `cnd_timedwait()` 既会那样做，也会在超时之后尝试获取互斥量。

超时时间是以自纪元（Epoch）以来的绝对 UTC 时间指定的。你可以用 `timespec_get()` 函数获取当前时间，然后在此基础上加上偏移量，以便在未来的某个时刻超时，如示例所示。

注意，`struct timespec` 的 `tv_nsec` 字段中不能超过 `999999999` 纳秒。记得对它取模，使其保持在有效范围内。

#### 返回值

如果线程是因为非超时原因（例如信号或广播）被唤醒，返回 `thrd_success`。如果是因超时而被唤醒，返回 `thrd_timedout`。否则返回 `thrd_error`。

#### 示例

本示例让一个线程在条件变量上最多等待 1.75 秒。而且它总是会超时，因为从来没有人发送信号。真惨。

```c
#include <stdio.h>
#include <time.h>
#include <threads.h>

cnd_t condvar;
mtx_t mutex;

int run(void *arg)
{
    (void)arg;

    mtx_lock(&mutex);

    struct timespec ts;

    // 获取当前时间
    timespec_get(&ts, TIME_UTC);

    // 在当前时间基础上增加 1.75 秒
    ts.tv_sec += 1;
    ts.tv_nsec += 750000000L;

    // 处理纳秒溢出
    ts.tv_sec += ts.tv_nsec / 1000000000L;
    ts.tv_nsec = ts.tv_nsec % 1000000000L;

    printf("Thread: waiting...\n");
    int r = cnd_timedwait(&condvar, &mutex, &ts);

    switch (r) {
        case thrd_success:
            printf("Thread: signaled!\n");
            break;

        case thrd_timedout:
            printf("Thread: timed out!\n");
            return 1;

        case thrd_error:
            printf("Thread: Some kind of error\n");
            return 2;
    }

    mtx_unlock(&mutex);

    return 0;
}

int main(void)
{
    thrd_t t;

    mtx_init(&mutex, mtx_plain);
    cnd_init(&condvar);

    printf("Main creating thread\n");
    thrd_create(&t, run, NULL);

    // 休眠 3 秒，让另一个线程超时
    thrd_sleep(&(struct timespec){.tv_sec=3}, NULL);

    thrd_join(t, NULL);

    mtx_destroy(&mutex);
    cnd_destroy(&condvar);
}
```

输出：

```text
Main creating thread
Thread: waiting...
Thread: timed out!
```

#### 另见

`cnd_wait()`、`timespec_get()`

---

## `cnd_wait()`

**等待条件变量上的信号**

#### 概要

```c
#include <threads.h>

int cnd_wait(cnd_t *cond, mtx_t *mtx);
```

#### 说明

该函数会使调用线程进入休眠，直到被 `cnd_signal()` 或 `cnd_broadcast()` 唤醒。

#### 返回值

如果一切都太棒了，返回 `thrd_success`。否则返回 `thrd_error`，报告发生了极其糟糕、惨不忍睹的错误。

#### 示例

这里是一个通用的条件变量示例，不过你可以在 `run()` 函数中看到 `cnd_wait()`。

```c
#include <stdio.h>
#include <threads.h>

cnd_t condvar;
mtx_t mutex;

int run(void *arg)
{
    (void)arg;

    mtx_lock(&mutex);

    printf("Thread: waiting...\n");
    cnd_wait(&condvar, &mutex); // <-- 在这里等待！
    printf("Thread: running again!\n");

    mtx_unlock(&mutex);

    return 0;
}

int main(void)
{
    thrd_t t;

    mtx_init(&mutex, mtx_plain);
    cnd_init(&condvar);

    printf("Main creating thread\n");
    thrd_create(&t, run, NULL);

    // 休眠 0.1 秒，让另一个线程进入等待状态
    thrd_sleep(&(struct timespec){.tv_nsec=100000000L}, NULL);

    mtx_lock(&mutex);
    printf("Main: signaling thread\n");
    cnd_signal(&condvar); // <-- 在这里向子线程发送信号！
    mtx_unlock(&mutex);

    thrd_join(t, NULL);

    mtx_destroy(&mutex);
    cnd_destroy(&condvar);
}
```

输出：

```text
Main creating thread
Thread: waiting...
Main: signaling thread
Thread: running again!
```

#### 另见

`cnd_timedwait()`

---

## `mtx_destroy()`

**使用完毕后清理互斥量**

#### 概要

```c
#include <threads.h>

void mtx_destroy(mtx_t *mtx);
```

#### 说明

作为 `mtx_init()` 的反向操作，此函数会释放与给定互斥量关联的所有资源。

你应当在所有线程都用完该互斥量后调用此函数。

#### 返回值

什么也不返回，真是个自私的忘恩负义之徒！

#### 示例

这里是一个通用的互斥量示例，不过你可以在末尾看到 `mtx_destroy()`。

```c
#include <stdio.h>
#include <threads.h>

cnd_t condvar;
mtx_t mutex;

int run(void *arg)
{
    (void)arg;

    static int count = 0;

    mtx_lock(&mutex);

    printf("Thread: I got %d!\n", count);
    count++;

    mtx_unlock(&mutex);

    return 0;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t[THREAD_COUNT];

    mtx_init(&mutex, mtx_plain);

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_create(t + i, run, NULL);

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_join(t[i], NULL);

    mtx_destroy(&mutex); // <-- 在这里销毁互斥量
}
```

输出：

```text
Thread: I got 0!
Thread: I got 1!
Thread: I got 2!
Thread: I got 3!
Thread: I got 4!
```

#### 另见

`mtx_init()`

---

## `mtx_init()`

**初始化互斥量以供使用**

#### 概要

```c
#include <threads.h>

int mtx_init(mtx_t *mtx, int type);
```

#### 说明

在使用互斥量变量之前，你必须调用此函数对其进行初始化，让它做好准备、蓄势待发。

但等等！事情没那么简单。你还得告诉它你想创建哪种类型的互斥量。

| 类型 | 说明 |
| --- | --- |
| `mtx_plain` | 普通的常规互斥量 |
| `mtx_timed` | 支持超时的互斥量 |
| `mtx_plain|mtx_recursive` | 递归互斥量 |
| `mtx_timed|mtx_recursive` | 支持超时的递归互斥量 |

如你所见，将普通互斥量或超时互斥量的值与 `mtx_recursive` 按位或，就可以将其变成递归互斥量。

“递归”意味着锁的持有者可以对同一把锁多次调用 `mtx_lock()`。（在其他线程能够获取该互斥量之前，它必须解锁同样多的次数。）这有时会让编码轻松不少，尤其是当你已经持有互斥量却又要调用另一个需要锁定该互斥量的函数时。

而超时机制则给了线程一个机会，让它尝试获取锁一段时间，如果在这段时间内拿不到就放弃。对于 `mtx_timed` 互斥量，你需要配合使用 `mtx_timedlock()` 函数。

#### 返回值

在完美的世界里返回 `thrd_success`，在不那么完美的世界里则可能返回 `thrd_error`。

#### 示例

这里是一个通用的互斥量示例，不过你可以在 `main()` 顶部看到 `mtx_init()`：

```c
#include <stdio.h>
#include <threads.h>

cnd_t condvar;
mtx_t mutex;

int run(void *arg)
{
    (void)arg;

    static int count = 0;

    mtx_lock(&mutex);

    printf("Thread: I got %d!\n", count);
    count++;

    mtx_unlock(&mutex);

    return 0;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t[THREAD_COUNT];

    mtx_init(&mutex, mtx_plain); // <-- 在这里创建互斥量

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_create(t + i, run, NULL);

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_join(t[i], NULL);

    mtx_destroy(&mutex); // <-- 在这里销毁互斥量
}
```

输出：

```text
Thread: I got 0!
Thread: I got 1!
Thread: I got 2!
Thread: I got 3!
Thread: I got 4!
```

#### 另见

`mtx_destroy()`

---

## `mtx_lock()`

**获取互斥量的锁**

#### 概要

```c
#include <threads.h>

int mtx_lock(mtx_t *mtx);
```

#### 说明

如果你是一个线程，而且想进入临界区，我这儿正好有你要的函数！

调用此函数的线程会一直等待，直到能够获取该互斥量，然后抓住它、醒来并开始运行！

如果该互斥量是递归的且已被当前线程锁定，它会再次被锁定，同时锁定计数加一。如果该互斥量不是递归的，而当前线程已经持有它，这次调用就会出错。

#### 返回值

好事发生时返回 `thrd_success`，坏事发生时返回 `thrd_error`。

#### 示例

这里是一个通用的互斥量示例，不过你可以在 `run()` 函数中看到 `mtx_lock()`：

```c
#include <stdio.h>
#include <threads.h>

cnd_t condvar;
mtx_t mutex;

int run(void *arg)
{
    (void)arg;

    static int count = 0;

    mtx_lock(&mutex); // <-- 在这里加锁

    printf("Thread: I got %d!\n", count);
    count++;

    mtx_unlock(&mutex);

    return 0;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t[THREAD_COUNT];

    mtx_init(&mutex, mtx_plain); // <-- 在这里创建互斥量

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_create(t + i, run, NULL);

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_join(t[i], NULL);

    mtx_destroy(&mutex); // <-- 在这里销毁互斥量
}
```

输出：

```text
Thread: I got 0!
Thread: I got 1!
Thread: I got 2!
Thread: I got 3!
Thread: I got 4!
```

#### 另见

`mtx_unlock()`、`mtx_trylock()`、`mtx_timedlock()`

---

## `mtx_timedlock()`

**带超时地锁定互斥量**

#### 概要

```c
#include <threads.h>

int mtx_timedlock(mtx_t *restrict mtx, const struct timespec *restrict ts);
```

#### 说明

这个函数和 `mtx_lock()` 几乎一样，只不过如果你不想永远等下去，可以加上一个超时时间。

超时时间是以自纪元（Epoch）以来的绝对 UTC 时间指定的。你可以用 `timespec_get()` 函数获取当前时间，然后在此基础上加上偏移量，以便在未来的某个时刻超时，如示例所示。

注意，`struct timespec` 的 `tv_nsec` 字段中不能超过 `999999999` 纳秒。记得对它取模，使其保持在有效范围内。

#### 返回值

如果一切正常且成功获取了互斥量，返回 `thrd_success`。如果先发生了超时，则返回 `thrd_timedout`。

否则返回 `thrd_error`。毕竟，如果没什么事是对的，那一切就都是错的。

#### 示例

本示例让一个线程等待互斥量最多 1.75 秒。而且它总是会超时，因为从来没有人发送信号。

```c
#include <stdio.h>
#include <time.h>
#include <threads.h>

mtx_t mutex;

int run(void *arg)
{
    (void)arg;

    struct timespec ts;

    // 获取当前时间
    timespec_get(&ts, TIME_UTC);

    // 在当前时间基础上增加 1.75 秒
    ts.tv_sec += 1;
    ts.tv_nsec += 750000000L;

    // 处理纳秒溢出
    ts.tv_sec += ts.tv_nsec / 1000000000L;
    ts.tv_nsec = ts.tv_nsec % 1000000000L;

    printf("Thread: waiting for lock...\n");
    int r = mtx_timedlock(&mutex, &ts);

    switch (r) {
        case thrd_success:
            printf("Thread: grabbed lock!\n");
            break;

        case thrd_timedout:
            printf("Thread: timed out!\n");
            break;

        case thrd_error:
            printf("Thread: Some kind of error\n");
            break;
    }

    mtx_unlock(&mutex);

    return 0;
}

int main(void)
{
    thrd_t t;

    mtx_init(&mutex, mtx_plain);

    mtx_lock(&mutex);

    printf("Main creating thread\n");
    thrd_create(&t, run, NULL);

    // 休眠 3 秒，让另一个线程超时
    thrd_sleep(&(struct timespec){.tv_sec=3}, NULL);

    mtx_unlock(&mutex);

    thrd_join(t, NULL);

    mtx_destroy(&mutex);
}
```

输出：

```text
Main creating thread
Thread: waiting for lock...
Thread: timed out!
```

#### 另见

`mtx_lock()`、`mtx_trylock()`、`timespec_get()`

---

## `mtx_trylock()`

**尝试锁定互斥量，若无法锁定则立即返回**

#### 概要

```c
#include <threads.h>

int mtx_trylock(mtx_t *mtx);
```

#### 说明

这个函数的工作方式和 `mtx_lock` 类似，只不过如果无法获取到锁，它会立即返回。

标准规范指出，即使没有其他线程持有该锁，`mtx_trylock()` 也有可能虚假地以 `thrd_busy` 失败。我不太清楚为什么会这样，但你应该在编码时对此做好防御。

#### 返回值

如果一切顺利，返回 `thrd_success`。如果有其他线程正持有锁，返回 `thrd_busy`。或者返回 `thrd_error`，表示事情办对了。我是说“办错了”。

#### 示例

```c
#include <stdio.h>
#include <time.h>
#include <threads.h>

mtx_t mutex;

int run(void *arg)
{
    int id = *(int*)arg;

    int r = mtx_trylock(&mutex); // <-- 尝试获取锁

    switch (r) {
        case thrd_success:
            printf("Thread %d: grabbed lock!\n", id);
            break;

        case thrd_busy:
            printf("Thread %d: lock already taken :(\n", id);
            return 1;

        case thrd_error:
            printf("Thread %d: Some kind of error\n", id);
            return 2;
    }

    mtx_unlock(&mutex);

    return 0;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t[THREAD_COUNT];
    int id[THREAD_COUNT];

    mtx_init(&mutex, mtx_plain);

    for (int i = 0; i < THREAD_COUNT; i++) {
        id[i] = i;
        thrd_create(t + i, run, id + i);
    }

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_join(t[i], NULL);

    mtx_destroy(&mutex);
}
```

输出（每次运行各不相同）：

```text
Thread 0: grabbed lock!
Thread 1: lock already taken :(
Thread 4: lock already taken :(
Thread 3: grabbed lock!
Thread 2: lock already taken :(
```

#### 另见

`mtx_lock()`、`mtx_timedlock()`、`mtx_unlock()`

---

## `mtx_unlock()`

**完成临界区操作后释放互斥量**

#### 概要

```c
#include <threads.h>

int mtx_unlock(mtx_t *mtx);
```

#### 说明

当你做完了所有危险的操作——也就是那些绝不能让相关线程互相踩脚的操作——之后，就可以调用 `mtx_unlock()`，松开你对互斥量的死死钳制。

#### 返回值

成功时返回 `thrd_success`，出错时返回 `thrd_error`。它在这方面没什么创意。

#### 示例

这里是一个通用的互斥量示例，不过你可以在 `run()` 函数中看到 `mtx_unlock()`：

```c
#include <stdio.h>
#include <threads.h>

cnd_t condvar;
mtx_t mutex;

int run(void *arg)
{
    (void)arg;

    static int count = 0;

    mtx_lock(&mutex);

    printf("Thread: I got %d!\n", count);
    count++;

    mtx_unlock(&mutex); // <-- 在这里解锁

    return 0;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t[THREAD_COUNT];

    mtx_init(&mutex, mtx_plain);

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_create(t + i, run, NULL);

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_join(t[i], NULL);

    mtx_destroy(&mutex);
}
```

输出：

```text
Thread: I got 0!
Thread: I got 1!
Thread: I got 2!
Thread: I got 3!
Thread: I got 4!
```

#### 另见

`mtx_lock()`、`mtx_timedlock()`、`mtx_trylock()`

---

## `thrd_create()`

创建一个新的执行线程

#### 概要

```c
#include <threads.h>

int thrd_create(thrd_t *thr, thrd_start_t func, void *arg);
```

#### 说明

现在你拥有了强大的力量！

对吧？

这就是你启动新线程、让程序同时做多件事情的方式[^66]！

要实现这一点，你需要传入一个指向 `thrd_t` 的指针，用来表示你正在创建的线程。

该线程将从你在 `func` 中传入指针所指向的函数开始运行。这是一个 `thrd_start_t` 类型的值，即指向一个返回 `int` 并接受单个 `void*` 参数的函数的指针，例如：

```c
int thread_run_func(void *arg)
```

而且正如你可能已经猜到的，你传给 `thrd_create()` 的 `arg` 参数指针会被继续传递给 `func` 函数。这就是你在线程启动时向它传递额外信息的方式。

当然，对于 `arg`，你必须确保传入的是指向线程安全对象或每个线程独有对象的指针。

如果线程从该函数返回，它的退出效果与调用了 `thrd_exit()` 完全一样。

最后，`func` 函数的返回值可以由父线程通过 `thrd_join()` 获取。

#### 返回值

如果一切顺利，返回 `thrd_success`。如果内存不足，则返回 `thrd_nomem`。否则返回 `thrd_error`。

#### 示例

```c
#include <stdio.h>
#include <threads.h>

int run(void *arg)
{
    int id = *(int*)arg;

    printf("Thread %d: I'm alive!!\n", id);

    return id;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t[THREAD_COUNT];
    int id[THREAD_COUNT];  // 每个线程对应一个

    for (int i = 0; i < THREAD_COUNT; i++) {
        id[i] = i;  // 把线程序号作为 ID 传进去
        thrd_create(t + i, run, id + i);
    }

    for (int i = 0; i < THREAD_COUNT; i++) {
        int res;

        thrd_join(t[i], &res);

        printf("Main: thread %d exited with code %d\n", i, res);
    }
}
```

输出（每次运行可能会有所不同）：

```
Thread 1: I'm alive!!
Thread 0: I'm alive!!
Thread 3: I'm alive!!
Thread 2: I'm alive!!
Main: thread 0 exited with code 0
Main: thread 1 exited with code 1
Main: thread 2 exited with code 2
Main: thread 3 exited with code 3
Thread 4: I'm alive!!
Main: thread 4 exited with code 4
```

#### 另见

`thrd_exit()`、`thrd_join()`

---

## `thrd_current()`

获取调用线程的 ID

#### 概要

```c
#include <threads.h>

thrd_t thrd_current(void);
```

#### 说明

每个线程都有一个类型为 `thrd_t` 的不透明 ID。这就是我们调用 `thrd_create()` 时被初始化的值。

但如果想获取当前正在运行的线程的 ID 呢？

没问题！直接调用这个函数，它就会把 ID 返回给你。

为什么要这么做？谁知道呢！

好吧，说实话，我能想到几个用得上的地方。

1. 你可以用它让线程通过 `thrd_detach()` 分离自身。不过我不太确定你为什么会想这么做。
1. 你可以用它配合 `thrd_equal()` 函数，将当前线程的 ID 与你保存在某个变量中的另一个线程 ID 进行比较。这看起来是最靠谱的用途。
1. ……
1. 坐享其成！

如果有人知道其他用途，请告诉我。

#### 返回值

返回调用线程的 ID。

#### 示例

下面是一个通用示例，展示了如何获取当前线程 ID，将其与先前记录的线程 ID 进行比较，并根据结果采取激动人心的行动！由阿诺·施瓦辛格倾情主演！

```c
#include <stdio.h>
#include <threads.h>

thrd_t first_thread_id;

int run(void *arg)
{
    (void)arg;

    thrd_t my_id = thrd_current();  // <-- 获取当前线程 ID

    if (thrd_equal(my_id, first_thread_id))
        printf("I'm the first thread!\n");
    else
        printf("I'm not the first!\n");

    return 0;
}

int main(void)
{
    thrd_t t;

    thrd_create(&first_thread_id, run, NULL);
    thrd_create(&t, run, NULL);

    thrd_join(first_thread_id, NULL);
    thrd_join(t, NULL);
}
```

输出：

```
Come on, you got what you want, Cohaagen! Give deez people ay-ah!
```

不对，等等，那是阿诺·施瓦辛格在《全面回忆》（**Total Recall**）里的台词——史上最伟大的科幻电影之一。现在就去看一遍，然后再回来读完这页参考手册。

天哪——那结局绝了！还有强尼出租车（Johnny Cab）？太赞了。好了，言归正传！

输出：

```
I'm the first thread!
I'm not the first!
```

#### 另见

`thrd_equal()`、`thrd_detach()`

---

## `thrd_detach()`

线程退出时自动清理资源

#### 概要

```c
#include <threads.h>

int thrd_detach(thrd_t thr);
```

#### 说明

通常你必须调用 `thrd_join()` 来清理与已终止线程关联的资源。（最明显的是，它的退出状态仍留在那里等着被取走。）

但如果你先对该线程调用了 `thrd_detach()`，就不再需要手动清理了。它们直接退出，并由操作系统负责清理。

（注意，无论如何，当主线程终止时，所有线程都会随之终止。）

#### 返回值

如果线程成功分离，返回 `thrd_success`；否则返回 `thrd_error`。

#### 示例

```c
#include <stdio.h>
#include <threads.h>

thrd_t first_thread_id;

int run(void *arg)
{
    (void)arg;

    printf("Thread running!\n");

    return 0;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t;

    for (int i = 0; i < THREAD_COUNT; i++) {
        thrd_create(&t, run, NULL);
        thrd_detach(t);
    }

    // 无需调用 thrd_join()！

    // 休眠四分之一秒，让所有线程运行完毕
    thrd_sleep(&(struct timespec){.tv_nsec=250000000}, NULL);
}
```

#### 另见

`thrd_join()`、`thrd_exit()`

---

## `thrd_equal()`

比较两个线程描述符是否相等

#### 概要

```c
#include <threads.h>

int thrd_equal(thrd_t thr0, thrd_t thr1);
```

#### 说明

如果你有两个保存在 `thrd_t` 变量中的线程描述符，可以用这个函数测试它们是否相等。

例如，也许其中一个线程拥有其他线程所没有的特殊能力，而运行函数需要能够把它们区分开来，就像下面示例中那样。

#### 返回值

如果两个线程相等，返回非零值；如果不相等，返回 0。

#### 示例

下面是一个通用示例，展示了如何获取当前线程 ID，将其与先前记录的线程 ID 进行比较，并根据结果采取平平无奇的行动。

```c
#include <stdio.h>
#include <threads.h>

thrd_t first_thread_id;

int run(void *arg)
{
    (void)arg;

    thrd_t my_id = thrd_current();

    if (thrd_equal(my_id, first_thread_id))  // <-- 比较！
        printf("I'm the first thread!\n");
    else
        printf("I'm not the first!\n");

    return 0;
}

int main(void)
{
    thrd_t t;

    thrd_create(&first_thread_id, run, NULL);
    thrd_create(&t, run, NULL);

    thrd_join(first_thread_id, NULL);
    thrd_join(t, NULL);
}
```

输出：

```
I'm the first thread!
I'm not the first!
```

#### 另见

`thrd_current()`

---

## `thrd_exit()`

停止并退出当前线程

#### 概要

```c
#include <threads.h>

_Noreturn void thrd_exit(int res);
```

#### 说明

线程通常通过从其运行函数返回来退出。但如果它想提前退出（也许是从调用栈更深处），这个函数就能帮你搞定。

`res` 退出码可以由调用 `thrd_join()` 的线程获取，其效果等同于从运行函数返回一个值。

与从运行函数返回一样，这也会妥善清理与该线程关联的所有线程特定存储——该线程所有 TSS 变量的析构函数都会被调用。如果在第一轮析构之后仍有带有析构函数的 TSS 变量残留[^67]，剩余的析构函数会继续被调用。这个过程会不断重复，直到不再有残留，或者这场“清理大战”的轮数达到 `TSS_DTOR_ITERATIONS`。

如果主线程调用此函数，效果就如同调用了 `exit(EXIT_SUCCESS)`。

#### 返回值

该函数永远不会返回，因为调用它的线程在执行过程中就被终止了。真奇妙！

#### 示例

本示例中的线程如果收到的 `arg` 为 `NULL`，就会带着结果码 22 提前退出。

```c
#include <stdio.h>
#include <threads.h>

thrd_t first_thread_id;

int run(void *arg)
{
    (void)arg;

    if (arg == NULL)
        thrd_exit(22);

    return 0;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t[THREAD_COUNT];

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_create(t + i, run, i == 2? NULL: "spatula");

    for (int i = 0; i < THREAD_COUNT; i++) {
        int res;

        thrd_join(t[i], &res);

        printf("Thread %d exited with code %d\n", i, res);
    }
}
```

输出：

```
Thread 0 exited with code 0
Thread 1 exited with code 0
Thread 2 exited with code 22
Thread 3 exited with code 0
Thread 4 exited with code 0
```

#### 另见

`thrd_join()`

---

## `thrd_join()`

等待一个线程退出

#### 概要

```c
#include <threads.h>

int thrd_join(thrd_t thr, int *res);
```

#### 说明

当父线程启动了一些子线程后，可以通过此调用等待它们完成。

#### 返回值

#### 示例

本示例中的线程如果收到的 `arg` 为 `NULL`，就会带着结果码 22 提前退出。父线程通过 `thrd_join()` 获取该结果码。

```c
#include <stdio.h>
#include <threads.h>

thrd_t first_thread_id;

int run(void *arg)
{
    (void)arg;

    if (arg == NULL)
        thrd_exit(22);

    return 0;
}

#define THREAD_COUNT 5

int main(void)
{
    thrd_t t[THREAD_COUNT];

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_create(t + i, run, i == 2? NULL: "spatula");

    for (int i = 0; i < THREAD_COUNT; i++) {
        int res;
        thrd_join(t[i], &res);

        printf("Thread %d exited with code %d\n", i, res);
    }
}
```

输出：

```
Thread 0 exited with code 0
Thread 1 exited with code 0
Thread 2 exited with code 22
Thread 3 exited with code 0
Thread 4 exited with code 0
```

#### 另见

`thrd_exit()`

---

## `thrd_sleep()`

休眠指定的秒数和纳秒数

#### 概要

```c
#include <threads.h>

int thrd_sleep(const struct timespec *duration, struct timespec *remaining);
```

#### 说明

该函数会让当前线程休眠一段时间[^68]，以便让其他线程运行。

调用线程会在指定时间过去后醒来，或者在被信号之类的事件中断时醒来。

如果没有被中断，它至少会休眠你要求的时间，甚至可能稍微多睡一会儿。你也知道起床有多难。

该结构体定义如下：

```c
struct timespec {
    time_t tv_sec;   // 秒
    long tv_nsec;    // 纳秒（十亿分之一秒）
};
```

不要将 `tv_nsec` 设为大于 999,999,999。我没查到标准规定这么做会怎样，但在我的系统上，`thrd_sleep()` 会返回 `-2` 并失败。

#### 返回值

超时正常返回 `0`；如果被信号中断，返回 `-1`；发生其他错误时返回任意负值。

奇怪的是，标准规范允许这个“其他错误的负值”也等于 `-1`，所以祝你好运吧。

#### 示例

```c
#include <stdio.h>
#include <threads.h>

int main(void)
{
    // 休眠 3.25 秒
    thrd_sleep(&(struct timespec){.tv_sec=3, .tv_nsec=250000000}, NULL);

    return 0;
}
```

#### 另见

`thrd_yield()`

---

## `thrd_yield()`

暂停运行以便其他线程有机会运行

#### 概要

```c
#include <threads.h>

void thrd_yield(void);
```

#### 说明

如果你有一个线程一直霸占着 CPU，而你想给其他线程一些运行时间，可以调用 `thrd_yield()`。如果系统认为合适，就会让调用线程休眠，转而运行其他线程之一。

如果你想鼓励程序里的其他线程去运行，这是对它们表现出“礼貌”的好方法。

#### 返回值

无返回值！

#### 示例

这个例子其实不算太好，因为操作系统本来就可能在输出时重新调度线程，但它足以说明问题。

主线程每做完一小块无聊的工作，就会给其他线程一次运行的机会。

```c
#include <stdio.h>
#include <threads.h>

int run(void *arg)
{
    int main_thread = arg != NULL;

    if (main_thread) {
        long int total = 0;

        for (int i = 0; i < 10; i++) {
            for (long int j = 0; j < 1000L; j++)
                total++;

            printf("Main thread yielding\n");
            thrd_yield();  // <-- 在这里让出 CPU
        }
    } else
        printf("Other thread running!\n");

    return 0;
}

#define THREAD_COUNT 10

int main(void)
{
    thrd_t t[THREAD_COUNT];

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_create(t + i, run, i == 0? "main": NULL);

    for (int i = 0; i < THREAD_COUNT; i++)
        thrd_join(t[i], NULL);

    return 0;
}
```

每次运行的输出都会有所不同。请注意，即使在调用 `thrd_yield()` 之后，其他线程也可能尚未准备好运行，于是主线程会继续执行。

```
Main thread yielding
Main thread yielding
Main thread yielding
Other thread running!
Other thread running!
Other thread running!
Other thread running!
Main thread yielding
Other thread running!
Other thread running!
Main thread yielding
Main thread yielding
Main thread yielding
Other thread running!
Main thread yielding
Main thread yielding
Main thread yielding
Other thread running!
Other thread running!
```

#### 另见

`thrd_sleep()`

---

## `tss_create()`

创建新的线程特定存储

#### 概要

```c
#include <threads.h>

int tss_create(tss_t *key, tss_dtor_t dtor);
```

#### 说明

当你需要为每个线程单独存储不同的值时，这个函数就能派上用场。

一个常见场景是：你有一个文件作用域的变量，被一堆函数共享并且经常被返回。这并不是线程安全的。一种重构方式就是把它替换成线程特定存储（TSS），这样每个线程都有自己独立的一份，不会踩到其他线程的脚。

要使用它，你需要传入一个指向 `tss_t` 键的指针——在后续调用 `tss_set()` 和 `tss_get()` 设置与获取该键关联的值时，都要用到这个变量。

这里有意思的部分是类型为 `tss_dtor_t` 的析构函数指针 `dtor`。它实际上是指向一个接受 `void*` 参数并返回 `void` 的函数的指针，即：

```c
void dtor(void *p) { ... }
```

当线程通过 `thrd_exit()` 退出（或从运行函数返回）时，每个线程都会调用这个函数。

在其他线程的析构函数正在运行时调用此函数属于未指定行为。

#### 返回值

无返回值！

#### 示例

这是一个通用的 TSS 示例。注意，TSS 变量是在 `main()` 开头附近创建的。

```c
#include <stdio.h>
#include <stdlib.h>
#include <threads.h>

tss_t str;

void some_function(void)
{
    // 获取当前线程专属的该字符串值
    char *tss_string = tss_get(str);

    // 然后打印它
    printf("TSS string: %s\n", tss_string);
}

int run(void *arg)
{
    int serial = *(int*)arg;  // 获取当前线程的编号
    free(arg);

    // 用 malloc() 分配空间来存放该线程的数据
    char *s = malloc(64);
    sprintf(s, "thread %d! :)", serial);  // 开心的小字符串

    // 将该 TSS 变量设置为指向此字符串
    tss_set(str, s);

    // 调用一个会读取该变量的函数
    some_function();

    return 0;  // 等价于 thrd_exit(0)；会触发析构函数
}

#define THREAD_COUNT 15

int main(void)
{
    thrd_t t[THREAD_COUNT];

    // 创建一个新的 TSS 变量，以 free() 函数作为析构函数
    tss_create(&str, free);  // <-- 创建 TSS 变量！

    for (int i = 0; i < THREAD_COUNT; i++) {
        int *n = malloc(sizeof *n);  // 存放线程编号
        *n = i;
        thrd_create(t + i, run, n);
    }

    for (int i = 0; i < THREAD_COUNT; i++) {
        thrd_join(t[i], NULL);
    }

    // 所有线程都结束了，于是释放它
    tss_delete(str);
}
```

输出：

```
TSS string: thread 0! :)
TSS string: thread 2! :)
TSS string: thread 1! :)
TSS string: thread 5! :)
TSS string: thread 3! :)
TSS string: thread 6! :)
TSS string: thread 4! :)
TSS string: thread 7! :)
TSS string: thread 8! :)
TSS string: thread 9! :)
TSS string: thread 10! :)
TSS string: thread 13! :)
TSS string: thread 12! :)
TSS string: thread 11! :)
TSS string: thread 14! :)
```

#### 另见

`tss_delete()`、`tss_set()`、`tss_get()`、`thrd_exit()`

---

## `tss_delete()`

清理一个线程特定存储变量

#### 概要

```c
#include <threads.h>

void tss_delete(tss_t key);
```

#### 说明

这是 `tss_create()` 的反向操作。在使用之前，你先创建（初始化）TSS 变量；然后，当所有需要它的线程都结束后，用此函数将其删除（反初始化/释放）。

这不会调用任何析构函数！那些都是由 `thrd_exit()` 调用的！

#### 返回值

无返回值！

#### 示例

这是一个通用的 TSS 示例。注意，TSS 变量是在 `main()` 末尾附近删除的。

```c
#include <stdio.h>
#include <stdlib.h>
#include <threads.h>

tss_t str;

void some_function(void)
{
    // 获取当前线程专属的该字符串值
    char *tss_string = tss_get(str);

    // 然后打印它
    printf("TSS string: %s\n", tss_string);
}

int run(void *arg)
{
    int serial = *(int*)arg;  // 获取当前线程的编号
    free(arg);

    // 用 malloc() 分配空间来存放该线程的数据
    char *s = malloc(64);
    sprintf(s, "thread %d! :)", serial);  // 开心的小字符串

    // 将该 TSS 变量设置为指向此字符串
    tss_set(str, s);

    // 调用一个会读取该变量的函数
    some_function();

    return 0;  // 等价于 thrd_exit(0)；会触发析构函数
}

#define THREAD_COUNT 15

int main(void)
{
    thrd_t t[THREAD_COUNT];

    // 创建一个新的 TSS 变量，以 free() 函数作为析构函数
    tss_create(&str, free);

    for (int i = 0; i < THREAD_COUNT; i++) {
        int *n = malloc(sizeof *n);  // 存放线程编号
        *n = i;
        thrd_create(t + i, run, n);
    }

    for (int i = 0; i < THREAD_COUNT; i++) {
        thrd_join(t[i], NULL);
    }

    // 所有线程都结束了，于是释放它
    tss_delete(str);  // <-- 删除 TSS 变量！
}
```

输出：

```
TSS string: thread 0! :)
TSS string: thread 2! :)
TSS string: thread 1! :)
TSS string: thread 5! :)
TSS string: thread 3! :)
TSS string: thread 6! :)
TSS string: thread 4! :)
TSS string: thread 7! :)
TSS string: thread 8! :)
TSS string: thread 9! :)
TSS string: thread 10! :)
TSS string: thread 13! :)
TSS string: thread 12! :)
TSS string: thread 11! :)
TSS string: thread 14! :)
```

#### 另见

`tss_create()`、`tss_set()`、`tss_get()`、`thrd_exit()`

---

## `tss_get()`

获取线程特定数据

#### 概要

```c
#include <threads.h>

void *tss_get(tss_t key);
```

#### 说明

一旦你用 `tss_set()` 设置了某个变量，就可以用 `tss_get()` 取回它的值——只需传入对应的键，就能拿回指向该值的指针。

不要在析构函数中调用此函数。

#### 返回值

返回给定 `key` 所存储的值；如果出现问题，返回 `NULL`。

#### 示例

这是一个通用的 TSS 示例。注意，TSS 变量是在下面的 `some_function()` 中获取的。

```c
#include <stdio.h>
#include <stdlib.h>
#include <threads.h>

tss_t str;

void some_function(void)
{
    // 获取当前线程专属的该字符串值
    char *tss_string = tss_get(str);  // <-- 获取该值

    // 然后打印它
    printf("TSS string: %s\n", tss_string);
}

int run(void *arg)
{
    int serial = *(int*)arg;  // 获取当前线程的编号
    free(arg);

    // 用 malloc() 分配空间来存放该线程的数据
    char *s = malloc(64);
    sprintf(s, "thread %d! :)", serial);  // 开心的小字符串

    // 将该 TSS 变量设置为指向此字符串
    tss_set(str, s);

    // 调用一个会读取该变量的函数
    some_function();

    return 0;  // 等价于 thrd_exit(0)；会触发析构函数
}

#define THREAD_COUNT 15

int main(void)
{
    thrd_t t[THREAD_COUNT];

    // 创建一个新的 TSS 变量，以 free() 函数作为析构函数
    tss_create(&str, free);

    for (int i = 0; i < THREAD_COUNT; i++) {
        int *n = malloc(sizeof *n);  // 存放线程编号
        *n = i;
        thrd_create(t + i, run, n);
    }

    for (int i = 0; i < THREAD_COUNT; i++) {
        thrd_join(t[i], NULL);
    }

    // 所有线程都结束了，于是释放它
    tss_delete(str);
}
```

输出：

```
TSS string: thread 0! :)
TSS string: thread 2! :)
TSS string: thread 1! :)
TSS string: thread 5! :)
TSS string: thread 3! :)
TSS string: thread 6! :)
TSS string: thread 4! :)
TSS string: thread 7! :)
TSS string: thread 8! :)
TSS string: thread 9! :)
TSS string: thread 10! :)
TSS string: thread 13! :)
TSS string: thread 12! :)
TSS string: thread 11! :)
TSS string: thread 14! :)
```

#### 另见

`tss_set()`

---

## `tss_set()`

设置线程特定数据

#### 概要

```c
#include <threads.h>

int tss_set(tss_t key, void *val);
```

#### 说明

用 `tss_create()` 建立好你的 TSS 变量后，就可以通过 `tss_set()` 按线程分别进行设置。

`key` 是该数据的标识符，`val` 是指向该数据的指针。

线程退出时，会为所设置的值调用在 `tss_create()` 中指定的析构函数。

此外，如果存在析构函数且该键已经存有旧值，那么不会为已存在的旧值调用析构函数。事实上，这个函数永远不会触发析构函数调用。所以这事得靠你自己——最好在用新值覆盖旧值之前，先把旧值清理掉。

#### 返回值

一切顺利时返回 `thrd_success`，否则返回 `thrd_error`。

#### 示例

这是一个通用的 TSS 示例。注意，TSS 变量是在下面的 `run()` 中设置的。

```c
#include <stdio.h>
#include <stdlib.h>
#include <threads.h>

tss_t str;

void some_function(void)
{
    // 获取当前线程专属的该字符串值
    char *tss_string = tss_get(str);

    // 然后打印它
    printf("TSS string: %s\n", tss_string);
}

int run(void *arg)
{
    int serial = *(int*)arg;  // 获取当前线程的编号
    free(arg);

    // 用 malloc() 分配空间来存放该线程的数据
    char *s = malloc(64);
    sprintf(s, "thread %d! :)", serial);  // 开心的小字符串

    // 将该 TSS 变量设置为指向此字符串
    tss_set(str, s);  // <-- 设置 TSS 变量

    // 调用一个会读取该变量的函数
    some_function();

    return 0;  // 等价于 thrd_exit(0)；会触发析构函数
}

#define THREAD_COUNT 15

int main(void)
{
    thrd_t t[THREAD_COUNT];

    // 创建一个新的 TSS 变量，以 free() 函数作为析构函数
    tss_create(&str, free);

    for (int i = 0; i < THREAD_COUNT; i++) {
        int *n = malloc(sizeof *n);  // 存放线程编号
        *n = i;
        thrd_create(t + i, run, n);
    }

    for (int i = 0; i < THREAD_COUNT; i++) {
        thrd_join(t[i], NULL);
    }

    // 所有线程都结束了，于是释放它
    tss_delete(str);
}
```

输出：

```
TSS string: thread 0! :)
TSS string: thread 2! :)
TSS string: thread 1! :)
TSS string: thread 5! :)
TSS string: thread 3! :)
TSS string: thread 6! :)
TSS string: thread 4! :)
TSS string: thread 7! :)
TSS string: thread 8! :)
TSS string: thread 9! :)
TSS string: thread 10! :)
TSS string: thread 13! :)
TSS string: thread 12! :)
TSS string: thread 11! :)
TSS string: thread 14! :)
```

#### 另见

`tss_get()`

# `<time.h>` 日期与时间函数

| 函数 | 说明 |
| --- | --- |
| `clock()` | 此进程已使用的处理器时间 |
| `difftime()` | 计算两个时间之间的差值 |
| `mktime()` | 将 `struct tm` 转换为 `time_t` |
| `time()` | 获取当前日历时间 |
| `timespec_get()` | 获取更高分辨率的时间，通常是当前时间 |
| `asctime()` | 返回 `struct tm` 的人类可读版本 |
| `ctime()` | 返回 `time_t` 的人类可读版本 |
| `gmtime()` | 将日历时间转换为 UTC 分解时间 |
| `localtime()` | 将日历时间转换为本地分解时间 |
| `strftime()` | 格式化日期和时间输出 |

说到 C 语言中的时间处理，有两个主要类型需要关注：

- `time_t` 保存一个日历时间。这是一个潜在的不透明数值类型，表示一个可以转换为 UTC[^69]或本地时间的绝对时间。
- `struct tm` 保存一个分解时间（broken-down time）。它包含星期几、每月的第几天、小时、分钟、秒等字段。

在 POSIX 系统和 Windows 上，`time_t` 是一个整数，表示自 1970 年 1 月 1 日 00:00 UTC 以来经过的秒数。

一个 `struct tm` 包含以下字段：

```c
struct tm {
    int tm_sec;   // 当前分钟内的秒数 -- [0, 60]
    int tm_min;   // 当前小时内的分钟数 -- [0, 59]
    int tm_hour;  // 自午夜以来的小时数 -- [0, 23]
    int tm_mday;  // 每月的第几天 -- [1, 31]
    int tm_mon;   // 自一月以来的月数 -- [0, 11]
    int tm_year;  // 自 1900 年以来的年数
    int tm_wday;  // 自星期日以来的天数 -- [0, 6]
    int tm_yday;  // 自 1 月 1 日以来的天数 -- [0, 365]
    int tm_isdst; // 夏令时标志
};
```

你可以使用 `mktime()`、`gmtime()` 和 `localtime()` 在这两种类型之间进行转换。

你可以使用 `ctime()`、`asctime()` 和 `strftime()` 将时间信息输出为字符串。

## 线程安全警告

`asctime()`、`ctime()`：这两个函数返回指向静态内存区域的指针，而且它们俩甚至可能返回同一个指针。如果你需要线程安全，就必须对它们加互斥锁。如果你需要同时保留两者的结果，请用 `strcpy()` 把其中一个复制出来。

使用更灵活且线程安全的 `strftime()` 函数，就可以避开 `asctime()` 和 `ctime()` 的所有这些问题。

`localtime()`、`gmtime()`：另外这两个函数同样返回指向静态内存区域的指针，而且它们俩也可能返回同一个指针。如果你需要线程安全，就必须对它们加互斥锁。如果你需要同时保留两者的结果，请把结构体复制到另一个变量中。

---

## `clock()`

此进程已使用的处理器时间

#### 概要

```c
#include <time.h>

clock_t clock(void);
```

#### 说明

你的处理器此刻正在同时应付一大堆事情。一个进程存活了 20 分钟，并不意味着它用了 20 分钟的“CPU 时间”。

大多数时候，普通进程都在休眠，而休眠时间是不计入所消耗的 CPU 时间的。

此函数返回一个不透明类型，表示进程运行所消耗的“时钟滴答（clock ticks）”[^70]数。

你可以将它除以宏 `CLOCKS_PER_SEC` 来得到秒数。由于这是一个整数，你需要把表达式的一部分强制转换为浮点类型，才能得到带小数的秒数。

请注意，这并不是程序的“挂钟时间（wall clock time）”。如果你想大致获取挂钟时间，可以使用 `time()` 和 `difftime()`（它们可能只提供 1 秒的分辨率），或者使用 `timespec_get()`（它的分辨率可能也比较低，但至少有可能达到纳秒级别）。

#### 返回值

返回此进程所消耗的 CPU 时间。返回值的形式可以通过除以 `CLOCKS_PER_SEC` 来换算为以秒为单位的时间。

#### 示例

```c
#include <stdio.h>
#include <time.h>

// 故意写得很朴素的斐波那契函数
long long int fib(long long int n) {
    if (n <= 1) return n;

    return fib(n-1) + fib(n-2);
}

int main(void)
{
    printf("The 42nd Fibonacci Number is %lld\n", fib(42));

    printf("CPU time: %f\n", clock() / (double)CLOCKS_PER_SEC);
}
```

在我的系统上的输出：

```
The 42nd Fibonacci Number is 267914296
CPU time: 1.863078
```

#### 另见

`time()`、`difftime()`、`timespec_get()`

---

## `difftime()`

计算两个时间之间的差值

#### 概要

```c
#include <time.h>

double difftime(time_t time1, time_t time0);
```

#### 说明

由于 `time_t` 类型在技术上是不透明的，你不能直接把两个 `time_t` 相减来求它们的差值[^71]。请使用这个函数来做减法。

标准不保证这个差值的分辨率，但通常精确到秒。

#### 返回值

返回两个 `time_t` 之间以秒为单位的差值。

#### 示例

```c
#include <stdio.h>
#include <time.h>

int main(void)
{
    // 1982 年 4 月 12 日零点过一点
    struct tm time_a = { .tm_year=82, .tm_mon=3, .tm_mday=12,
        .tm_hour=4, .tm_min=00, .tm_sec=04, .tm_isdst=-1,
    };

    // 2020 年 11 月 15 日过一点
    struct tm time_b = { .tm_year=120, .tm_mon=10, .tm_mday=15,
        .tm_hour=16, .tm_min=27, .tm_sec=00, .tm_isdst=-1,
    };

    time_t cal_a = mktime(&time_a);
    time_t cal_b = mktime(&time_b);

    double diff = difftime(cal_b, cal_a);

    double years = diff / 60 / 60 / 24 / 365.2425; // 差不多够准了

    printf("%f seconds (%f years) between events\n", diff, years);
}
```

输出：

```
1217996816.000000 seconds (38.596783 years) between events
```

#### 另见

`time()`、`mktime()`

---

## `mktime()`

将表示本地时间的 `struct tm` 转换为 `time_t`

#### 概要

```c
#include <time.h>

time_t mktime(struct tm *timeptr);
```

#### 说明

如果你有一个本地日期和时间，并且想将它转换为 `time_t`（这样你就可以对它调用 `difftime()` 或做别的操作），可以用这个函数进行转换。

基本上，你只需按本地时间填好 `struct tm` 中的字段，`mktime()` 就会把它们转换为等价的 UTC `time_t`。

有几点需要注意：

- 不必费心填写 `tm_wday` 或 `tm_yday`，`mktime()` 会帮你填好。
- 你可以将 `tm_isdst` 设为 `0` 表示该时间不是夏令时（DST），设为 `1` 表示是夏令时，或者设为 `-1` 让 `mktime()` 根据你的区域设置自行判断并填入。

如果你没有 C23 编译器但又需要输入 UTC 时间，请参阅类 Unix 系统上的非标准函数 `timegm()`[^72] 和 Windows 上的 `_mkgmtime()`[^73]。

#### 返回值

将 `struct tm` 中的本地时间作为 `time_t` 日历时间返回。

出错时返回 `(time_t)(-1)`。

#### 示例

在下面的示例中，我们让 `mktime()` 告诉我们那个时间是否处于夏令时。

```c
#include <stdio.h>
#include <time.h>

int main(void)
{
    struct tm broken_down_time = {
        .tm_year=82,  // 自 1900 年以来的年数
        .tm_mon=3,    // 自一月以来的月数 -- [0, 11]
        .tm_mday=12,  // 每月的第几天 -- [1, 31]
        .tm_hour=4,   // 自午夜以来的小时数 -- [0, 23]
        .tm_min=00,   // 当前小时内的分钟数 -- [0, 59]
        .tm_sec=04,   // 当前分钟内的秒数 -- [0, 60]
        .tm_isdst=-1, // 夏令时标志
    };

    time_t calendar_time = mktime(&broken_down_time);

    char *days[] = {"Sunday", "Monday", "Tuesday",
        "Wednesday", "Furzeday", "Friday", "Saturday"};

    // 这将打印 broken_down_time 中的时间
    printf("Local time : %s", asctime(localtime(&calendar_time)));
    printf("Is DST     : %d\n", broken_down_time.tm_isdst);
    printf("Day of week: %s\n\n", days[broken_down_time.tm_wday]);

    // 这将打印上面本地时间对应的 UTC 时间
    printf("UTC        : %s", asctime(gmtime(&calendar_time)));
}
```

输出（我在太平洋时区——UTC 比本地快 8 小时）：

```
Local time : Mon Apr 12 04:00:04 1982
Is DST     : 0
Day of week: Monday

UTC        : Mon Apr 12 12:00:04 1982
```

#### 另见

`timegm()`、`localtime()`、`gmtime()`

---

## `timegm()`

将表示 UTC 时间的 `struct tm` 转换为 `time_t`

#### 概要

C23 新增！

```c
#include <time.h>

time_t timegm(struct tm *timeptr);
```

#### 说明

如果你有一个 UTC 日期和时间，并且想将它转换为 `time_t`（这样你就可以对它调用 `difftime()` 或做别的操作），可以用这个函数进行转换。

基本上，你只需按本地时间填好 `struct tm` 中的字段，`mktime()` 就会把它们转换为等价的 UTC `time_t`。

有几点需要注意：

- 不必费心填写 `tm_wday` 或 `tm_yday`，`mktime()` 会帮你填好。
- 标准规范对夏令时标志 `tm_isdst` 只字未提，不过既然 UTC 不受夏令时影响，我猜它会被忽略，或者被自动设为 `0`。

如果你没有 C23 编译器但又需要输入 UTC 时间，请参阅类 Unix 系统上的非标准函数 `timegm()`[^74] 和 Windows 上的 `_mkgmtime()`[^75]。

#### 返回值

将 `struct tm` 中的 UTC 时间作为 `time_t` 日历时间返回。

出错时返回 `(time_t)(-1)`。

#### 示例

```c
#include <stdio.h>
#include <time.h>

int main(void)
{
    struct tm broken_down_time = {
        .tm_year=82,  // 自 1900 年以来的年数
        .tm_mon=3,    // 自一月以来的月数 -- [0, 11]
        .tm_mday=12,  // 每月的第几天 -- [1, 31]
        .tm_hour=4,   // 自午夜以来的小时数 -- [0, 23]
        .tm_min=00,   // 当前小时内的分钟数 -- [0, 59]
        .tm_sec=04,   // 当前分钟内的秒数 -- [0, 60]
        .tm_isdst=-1, // 夏令时标志
    };

    time_t calendar_time = timegm(&broken_down_time);

    char *days[] = {"Sunday", "Monday", "Tuesday",
        "Wednesday", "Furzeday", "Friday", "Saturday"};

    // 这将打印 broken_down_time 中的时间
    printf("UTC        : %s", asctime(gmtime(&calendar_time)));
    printf("Day of week: %s\n\n", days[broken_down_time.tm_wday]);

    // 这将打印上面本地时间对应的 UTC 时间
    printf("Local time : %s", asctime(localtime(&calendar_time)));
}
```

#### 另见

`mktime()`、`timegm()`、`localtime()`、`gmtime()`

---

## `time()`

获取当前日历时间

#### 概要

```c
#include <time.h>

time_t time(time_t *timer);
```

#### 说明

返回就在此刻的当前日历时间。我是说，此刻。不对，是此刻！

如果 `timer` 不为 `NULL`，当前时间也会同时存入其中。

你可以使用 `localtime()` 或 `gmtime()` 将它转换为 `struct tm`，或者直接用 `ctime()` 打印出来。

#### 返回值

返回当前日历时间。如果 `timer` 不为 `NULL`，同时将当前时间写入 `timer`。

如果你掉出了时空连续体，并且/或者系统不支持时间功能导致无法获取时间，则返回 `(time_t)(-1)`。

#### 示例

```c
#include <stdio.h>
#include <time.h>

int main(void)
{
    time_t now = time(NULL);

    printf("The local time is %s", ctime(&now));
}
```

示例输出：

```
The local time is Mon Mar 1 18:45:14 2021
```

#### 另见

`localtime()`、`gmtime()`、`ctime()`

---

## `timespec_get()`

获取更高分辨率的时间，通常是当前时间

#### 概要

```c
#include <time.h>

int timespec_get(struct timespec *ts, int base);
```

#### 说明

此函数将当前的 UTC 时间（除非另有指示）载入给定的 `struct timespec` 结构体 `ts` 中。

该结构体有两个字段：

```c
struct timespec {
    time_t tv_sec; // 整秒数
    long tv_nsec;  // 纳秒数，0-999999999
}
```

纳秒是十亿分之一秒。你可以除以 `1000000000.0` 来换算为秒。

按照标准规范，`base` 参数只有一个已定义的值：`TIME_UTC`。所以为了可移植性，请直接传它。这会将自系统定义的纪元（Epoch）[^76]（通常是 1970 年 1 月 1 日 00:00 UTC）以来经过的当前秒数载入 `ts`。

你的具体实现可能会为 `base` 定义其他值。

#### 返回值

当 `base` 为 `TIME_UTC` 时，将当前 UTC 时间载入 `ts`。

成功时返回 `base`（其有效值始终非零）；出错时返回 `0`。

#### 示例

```c
struct timespec ts;

timespec_get(&ts, TIME_UTC);

printf("%ld s, %ld ns\n", ts.tv_sec, ts.tv_nsec);

double float_time = ts.tv_sec + ts.tv_nsec/1000000000.0;
printf("%f seconds since epoch\n", float_time);
```

示例输出：

```
1614654187 s, 825540756 ns
1614654187.825541 seconds since epoch
```

下面是一个辅助函数，用于给 `struct timespec` 加上时间增量，能够正确处理负值和纳秒溢出。

```c
#include <stdlib.h>

// 向 ts 加上秒数增量和纳秒增量。
// 允许负值。两个分量分别相加。
//
// 从当前值减去 1.5 秒：
//
//     timespec_add(&ts, -1, -500000000L);

struct timespec *timespec_add(struct timespec *ts, long dsec, long dnsec)
{
    long sec = (long)ts->tv_sec + dsec;
    long nsec = ts->tv_nsec + dnsec;

    ldiv_t qr = ldiv(nsec, 1000000000L);

    if (qr.rem < 0) {
        nsec = 1000000000L + qr.rem;
        sec += qr.quot - 1;
    } else {
        nsec = qr.rem;
        sec += qr.quot;
    }

    ts->tv_sec = sec;
    ts->tv_nsec = nsec;

    return ts;
}
```

此外，如果你更习惯用小数来思考，这里还有一些在 `long double` 和 `struct timespec` 之间来回转换的函数。不过相比使用整数值，这种方式的有效数字精度会更受限。

```c
#include <math.h>

// 将 struct timespec 转换为 long double
long double timespec_to_ld(struct timespec *ts)
{
    return ts->tv_sec + ts->tv_nsec / 1000000000.0;
}

// 将 long double 转换为 struct timespec
struct timespec ld_to_timespec(long double t)
{
    long double f;
    struct timespec ts;
    ts.tv_nsec = modfl(t, &f) * 1000000000L;
    ts.tv_sec = f;

    return ts;
}
```

#### 另见

`time()`、`mtx_timedlock()`、`cnd_timedwait()`

---

## `asctime()`

返回 `struct tm` 的人类可读版本

#### 概要

```c
#include <time.h>

char *asctime(const struct tm *timeptr)
```

#### 说明

此函数接收一个 `struct tm` 中的时间，并返回如下格式的日期字符串：

```
Sun Sep 16 01:03:52 1973
```

而且还相当不贴心地在末尾附带了一个换行符。（`strftime()` 会给你更大的灵活性。）

它和 `ctime()` 几乎一模一样，只不过接收的是 `struct tm` 而不是 `time_t`。

**警告：**此函数返回一个指向静态 `char*` 区域的指针，它不是线程安全的，并且可能与 `ctime()` 函数共享同一块内存。如果你需要线程安全，请使用 `strftime()`，或者用一个互斥锁同时保护 `ctime()` 和 `asctime()`。

以下情况的行为是未定义的：

- 年份小于 1000
- 年份大于 9999
- `timeptr` 的任何成员超出范围

#### 返回值

返回指向人类可读日期字符串的指针。

#### 示例

```c
#include <stdio.h>
#include <time.h>

int main(void)
{
    time_t now = time(NULL);

    printf("Local: %s", asctime(localtime(&now)));
    printf("UTC  : %s", asctime(gmtime(&now)));
}
```

示例输出：

```
Local: Mon Mar 1 21:17:34 2021
UTC  : Tue Mar 2 05:17:34 2021
```

#### 另见

`ctime()`、`localtime()`、`gmtime()`

---

## `ctime()`

返回 `time_t` 的人类可读版本

#### 概要

```c
#include <time.h>

char *ctime(const time_t *timer);
```

#### 说明

此函数接收一个 `time_t` 中的时间，并返回如下格式的本地时间与日期字符串：

```
Sun Sep 16 01:03:52 1973
```

而且还相当不贴心地在末尾附带了一个换行符。（`strftime()` 会给你更大的灵活性。）

它和 `asctime()` 几乎一模一样，只不过接收的是 `time_t` 而不是 `struct tm`。

**警告：**此函数返回一个指向静态 `char*` 区域的指针，它不是线程安全的，并且可能与 `asctime()` 函数共享同一块内存。如果你需要线程安全，请使用 `strftime()`，或者用一个互斥锁同时保护 `ctime()` 和 `asctime()`。

以下情况的行为是未定义的：

- 年份小于 1000
- 年份大于 9999
- `timeptr` 的任何成员超出范围

#### 返回值

指向人类可读本地时间与日期字符串的指针。

#### 示例

```c
time_t now = time(NULL);

printf("Local: %s", ctime(&now));
```

示例输出：

```
Local: Mon Mar 1 21:32:23 2021
```

#### 另见

`asctime()`

---

## `gmtime()`

将日历时间转换为 UTC 分解时间

#### 概要

```c
#include <time.h>

struct tm *gmtime(const time_t *timer);
```

#### 说明

如果你有一个 `time_t`，可以把它传给这个函数，从而得到一个装满对应 UTC 分解时间信息的 `struct tm`。

它和 `localtime()` 几乎一模一样，只不过处理的是 UTC 而不是本地时间。

拿到这个 `struct tm` 之后，你就可以把它喂给 `strftime()` 来打印输出。

**警告：**此函数返回一个指向静态 `struct tm*` 区域的指针，它不是线程安全的，并且可能与 `localtime()` 函数共享同一块内存。如果你需要线程安全，请用一个互斥锁同时保护 `gmtime()` 和 `localtime()`。

#### 返回值

返回指向 UTC 分解时间的指针；如果无法获取，则返回 `NULL`。

#### 示例

```c
#include <stdio.h>
#include <time.h>

int main(void)
{
    time_t now = time(NULL);

    printf("UTC  : %s", asctime(gmtime(&now)));
    printf("Local: %s", asctime(localtime(&now)));
}
```

示例输出：

```
UTC  : Tue Mar 2 05:40:05 2021
Local: Mon Mar 1 21:40:05 2021
```

#### 另见

`localtime()`、`asctime()`、`strftime()`

---

## `localtime()`

将日历时间转换为本地分解时间

#### 概要

```c
#include <time.h>

struct tm *localtime(const time_t *timer);
```

#### 说明

如果你有一个 `time_t`，可以把它传给这个函数，从而得到一个装满对应本地分解时间信息的 `struct tm`。

它和 `gmtime()` 几乎一模一样，只不过处理的是本地时间而不是 UTC。

拿到这个 `struct tm` 之后，你就可以把它喂给 `strftime()` 来打印输出。

**警告：**此函数返回一个指向静态 `struct tm*` 区域的指针，它不是线程安全的，并且可能与 `gmtime()` 函数共享同一块内存。如果你需要线程安全，请用一个互斥锁同时保护 `gmtime()` 和 `localtime()`。

#### 返回值

返回指向本地分解时间的指针；如果无法获取，则返回 `NULL`。

#### 示例

```c
#include <stdio.h>
#include <time.h>

int main(void)
{
    time_t now = time(NULL);

    printf("Local: %s", asctime(localtime(&now)));
    printf("UTC  : %s", asctime(gmtime(&now)));
}
```

示例输出：

```
Local: Mon Mar 1 21:40:05 2021
UTC  : Tue Mar 2 05:40:05 2021
```

#### 另见

`gmtime()`、`asctime()`、`strftime()`

---

## `strftime()`

格式化日期和时间输出

#### 概要

```c
#include <time.h>

size_t strftime(char * restrict s, size_t maxsize,
                const char * restrict format,
                const struct tm * restrict timeptr);
```

#### 说明

这是日期与时间函数中的 `sprintf()`。它接收一个 `struct tm`，几乎可以按你想要的任何形式生成字符串，例如：

```
2021-03-01
Monday, March 1 at 9:54 PM
It's Monday!
```

它是 `asctime()` 的超级灵活版，而且还是线程安全的，因为它不依赖静态缓冲区来存放结果。

基本上，你只需给它一个目标缓冲区 `s` 以及它的最大字节数 `maxsize`，再提供一个类似于 `printf()` 格式字符串（但使用不同格式说明符）的 `format` 字符串，最后提供一个包含待打印分解时间信息的 `struct tm`。

举个例子，格式字符串像这样工作：

```c
"It's %A, %B %d!"
```

它会生成：

```
It's Monday, March 1!
```

其中 `%A` 是星期的完整名称，`%B` 是月份的完整名称，`%d` 是每月的第几天。`strftime()` 会把它们替换成正确的内容来生成结果。太棒了！

那么所有的格式说明符都有哪些呢？很高兴你问了！

我准备偷个懒，直接把标准规范里的这张表搬过来。

| 说明符 | 说明 |
| --- | --- |
| `%a` | 当前区域设置下的星期缩写名称。[`tm_wday`] |
| `%A` | 当前区域设置下的星期完整名称。[`tm_wday`] |
| `%b` | 当前区域设置下的月份缩写名称。[`tm_mon`] |
| `%B` | 当前区域设置下的月份完整名称。[`tm_mon`] |
| `%c` | 当前区域设置下恰当的日期与时间表示法。 |
| `%C` | 年份除以 100 并截断为整数后的十进制数（00–99）。[`tm_year`] |
| `%d` | 十进制表示的每月第几天（01–31）。[`tm_mday`] |
| `%D` | 等价于 `"%m/%d/%y"`。[`tm_mon`、`tm_mday`、`tm_year`] |
| `%e` | 十进制表示的每月第几天（1–31）；个位数前补一个空格。[`tm_mday`] |
| `%F` | 等价于 `"%Y-%m-%d"`（ISO 8601 日期格式）。[`tm_year`、`tm_mon`、`tm_mday`] |
| `%g` | 基于周的年份（见下文）的后 2 位十进制数字（00–99）。[`tm_year`、`tm_wday`、`tm_yday`] |
| `%G` | 十进制表示的基于周的年份（见下文，例如 `1997`）。[`tm_year`、`tm_wday`、`tm_yday`] |
| `%h` | 等价于 `"%b"`。[`tm_mon`] |
| `%H` | 十进制表示的小时（24 小时制，00–23）。[`tm_hour`] |
| `%I` | 十进制表示的小时（12 小时制，01–12）。[`tm_hour`] |
| `%j` | 十进制表示的一年中的第几天（001–366）。[`tm_yday`] |
| `%m` | 十进制表示的月份（01–12）。 |
| `%M` | 十进制表示的分钟（00–59）。[`tm_min`] |
| `%n` | 一个换行符。 |
| `%p` | 当前区域设置下与 12 小时制对应的 AM/PM 标记。[`tm_hour`] |
| `%r` | 当前区域设置下的 12 小时制时间。[`tm_hour`、`tm_min`、`tm_sec`] |
| `%R` | 等价于 `"%H:%M"`。[`tm_hour`、`tm_min`] |
| `%S` | 十进制表示的秒（00–60）。[`tm_sec`] |
| `%t` | 一个水平制表符。 |
| `%T` | 等价于 `"%H:%M:%S"`（ISO 8601 时间格式）。[`tm_hour`、`tm_min`、`tm_sec`] |
| `%u` | 十进制表示的 ISO 8601 星期几（1–7），其中星期一为 1。[`tm_wday`] |
| `%U` | 十进制表示的一年中的第几周（以第一个星期日作为第 1 周的第一天，00–53）。[`tm_year`、`tm_wday`、`tm_yday`] |
| `%V` | 十进制表示的 ISO 8601 周数（见下文，01–53）。[`tm_year`、`tm_wday`、`tm_yday`] |
| `%w` | 十进制表示的星期几（0–6），其中星期日为 0。 |
| `%W` | 十进制表示的一年中的第几周（以第一个星期一作为第 1 周的第一天，00–53）。[`tm_year`、`tm_wday`、`tm_yday`] |
| `%x` | 当前区域设置下恰当的日期表示法。 |
| `%X` | 当前区域设置下恰当的时间表示法。 |
| `%y` | 年份的后 2 位十进制数字（00–99）。[`tm_year`] |
| `%Y` | 十进制表示的年份（例如 `1997`）。[`tm_year`] |
| `%z` | ISO 8601 格式的 UTC 偏移量，如 `"-0430"`（表示比 UTC 晚 4 小时 30 分钟，位于格林尼治以西）；若无法确定时区则不输出任何字符。[`tm_isdst`] |
| `%Z` | 当前区域设置下的时区名称或缩写；若无法确定时区则不输出任何字符。[`tm_isdst`] |
| `%%` | 一个普普通通的 `%` |

呼，真够拼的。

`%G`、`%g` 和 `%v` 有点古怪，因为它们使用的是所谓“ISO 8601 基于周的年份（ISO 8601 week-based year）”。我以前从没听说过这玩意儿。不过，再次从标准规范里抄一段，规则如下：

> `%g`、`%G` 和 `%V` 根据 ISO 8601 基于周的年份给出数值。在此体系中，每周从星期一开始，一年的第 1 周是包含 1 月 4 日的那一周——也就是包含该年第一个星期四的那一周，同时也是该年中至少包含四天的第一周。如果 1 月的第一个星期一是 2 日、3 日或 4 日，则之前的几天属于上一年的最后一周；因此，对于 1999 年 1 月 2 日星期六，`%G` 会被替换为 `1998`，而 `%V` 会被替换为 `53`。如果 12 月 29 日、30 日或 31 日是星期一，则该日及之后的任何日期都属于下一年的第 1 周。因此，对于 1997 年 12 月 30 日星期二，`%G` 会被替换为 `1998`，而 `%V` 会被替换为 `01`。

真是活到老学到老！如果你想了解更多，维基百科上有一个专门介绍它的页面[^77]。

如果你处于 `"C"` 区域设置下，这些说明符会产生以下结果（再次从标准规范里搬运）：

| 说明符 | 说明 |
| --- | --- |
| `%a` | `%A` 的前三个字符。 |
| `%A` | `Sunday`、`Monday`、……、`Saturday` 之一。 |
| `%b` | `%B` 的前三个字符。 |
| `%B` | `January`、`February`、……、`December` 之一。 |
| `%c` | 等价于 `%a %b %e %T %Y`。 |
| `%p` | `AM` 或 `PM` 之一。 |
| `%r` | 等价于 `%I:%M:%S %p`。 |
| `%x` | 等价于 `%m/%d/%y`。 |
| `%X` | 等价于 `%T`。 |
| `%Z` | 由实现定义。 |

格式说明符还有一些额外的变体，用来指示你希望使用区域设置的替代格式。并非所有区域设置都存在这些替代格式。它们是在上述格式说明符之一前加上 `E` 或 `O` 前缀：

```
%Ec %EC %Ex %EX %Ey %EY %Od %Oe %OH %OI
%Om %OM %OS %Ou %OU %OV %Ow %OW %Oy
```

在 `"C"` 区域设置下，`E` 和 `O` 前缀会被忽略。

#### 返回值

返回写入结果字符串的总字节数，不包括 NUL 终止符。

如果结果在字符串中放不下，则返回零，且 `s` 中的值是不确定的。

#### 示例

```c
#include <stdio.h>
#include <time.h>

int main(void)
{
    char s[128];
    time_t now = time(NULL);

    // %c: 按当前区域设置打印日期
    strftime(s, sizeof s, "%c", localtime(&now));
    puts(s); // Sun Feb 28 22:29:00 2021

    // %A: 星期完整名称
    // %B: 月份完整名称
    // %d: 每月的第几天
    strftime(s, sizeof s, "%A, %B %d", localtime(&now));
    puts(s); // Sunday, February 28

    // %I: 小时（12 小时制）
    // %M: 分钟
    // %S: 秒
    // %p: AM 或 PM
    strftime(s, sizeof s, "It's %I:%M:%S %p", localtime(&now));
    puts(s); // It's 10:29:00 PM

    // %F: ISO 8601 yyyy-mm-dd
    // %T: ISO 8601 hh:mm:ss
    // %z: ISO 8601 时区偏移量
    strftime(s, sizeof s, "ISO 8601: %FT%T%z", localtime(&now));
    puts(s); // ISO 8601: 2021-02-28T22:29:00-0800
}
```

#### 另见

`ctime()`、`asctime()`

# `<uchar.h>` Unicode 实用函数

| 函数 | 说明 |
| --- | --- |
| `c16rtomb()` | 将 `char16_t` 转换为多字节字符 |
| `c32rtomb()` | 将 `char32_t` 转换为多字节字符 |
| `mbrtoc16()` | 将多字节字符转换为 `char16_t` |
| `mbrtoc32()` | 将多字节字符转换为 `char32_t` |

这些函数都是可重启的（restartable），也就是说多个线程可以安全地同时调用它们。它们通过为每次调用维护各自的转换状态变量（类型为 `mbstate_t`）来实现这一点。

## 类型

此头文件定义了四种类型。

| 类型 | 说明 |
| --- | --- |
| `char16_t` | 用于保存 16 位字符的类型 |
| `char32_t` | 用于保存 32 位字符的类型 |
| `mbstate_t` | 保存可重启函数的转换状态（也定义于 `<wchar.h>` 中） |
| `size_t` | 用于保存各种计数（也定义于 `<stddef.h>` 中） |

这些字符类型的字符串字面量前缀分别为 `u`（对应 `char16_t`）和 `U`（对应 `char32_t`）。

```c
char16_t *str1 = u"Hello, world!";
char32_t *str2 = U"Hello, world!";

char16_t *chr1 = u'A';
char32_t *chr2 = U'B';
```

请注意，`char16_t` 和 `char32_t` 里存放的可能是 Unicode，也可能不是。如果 `__STDC_UTF_16__` 或 `__STDC_UTF_32__` 被定义为 `1`，那么 `char16_t` 和 `char32_t` 分别使用 Unicode。否则就不使用 Unicode，实际存储的值取决于区域设置。而如果你没在用 Unicode，我深表同情。

## OS X 问题

OS X 上不存在这个头文件——真扫兴。如果你只是想要这些类型，可以这样写：

```c
#include <stdint.h>

typedef int_least16_t char16_t;
typedef int_least32_t char32_t;
```

但如果你还想要那些函数，那就只能全靠你自己了。

---

## `mbrtoc16()` `mbrtoc32()`

可重启地将多字节字符转换为 `char16_t` 或 `char32_t`

#### 概要

```c
#include <uchar.h>

size_t mbrtoc16(char16_t * restrict pc16, const char * restrict s, size_t n,
                mbstate_t * restrict ps);

size_t mbrtoc32(char32_t * restrict pc32, const char * restrict s, size_t n,
                mbstate_t * restrict ps);
```

#### 说明

给定源字符串 `s` 和目标缓冲区 `pc16`（对于 `mbrtoc32()` 则是 `pc32`），将源字符串的第一个字符转换为 `char16_t`（对于 `mbrtoc32()` 则是 `char32_t`）。

基本上，当你手头有一个普通字符并想把它变成 `char16_t` 或 `char32_t` 时，就可以用这些函数来完成。请注意，无论 `s` 中有多少个字符，每次都只转换一个字符。

在函数扫描 `s` 时，你肯定不希望它越界读过末尾。因此你要传入 `n` 作为最多检查的字节数。函数会在检查完那么多字节，或者凑齐一个完整的多字节字符时停止——以先到者为准。

由于它们是可重启的，请传入一个转换状态变量供函数工作使用。

转换结果将被放入 `pc16`（对于 `mbrtoc32()` 则是 `pc32`）中。

#### 返回值

成功时，此函数返回一个介于 `1` 和 `n`（含）之间的数字，表示构成该多字节字符的字节数。

同样属于成功类别的是：如果源字符是 NUL 字符（值为 `0`），它们会返回 `0`。

当并非完全成功时，它们可能返回多种状态码。这些值全部都是 `size_t` 类型，实际上是负值强制转换为该类型后的结果。

| 返回值 | 说明 |
| --- | --- |
| `(size_t)(-1)` | 编码错误——这不是一个有效的字节序列。`errno` 被设为 `EILSEQ`。 |
| `(size_t)(-2)` | 检查了 `n` 个字节，它们构成了一个有效字符的一部分，但还不完整。 |
| `(size_t)(-3)` | 无法用单个值表示的字符的后续值。见下文。 |

`(size_t)(-3)` 这种情况有点奇特。基本上，有些字符无法用 16 位表示，因此无法存入单个 `char16_t`。这类字符以（在 Unicode 世界里称为）代理对（surrogate pairs）的形式存储。也就是说，用两个紧挨着的 16 位值来表示一个更大的 Unicode 值。

例如，如果你想读取 Unicode 字符 `\U0001fbc5`（这是一个火柴人[^78]——我只是没把它放进正文里，因为我的字体渲染不出来），它超过了 16 位。但每次调用 `mbrtoc16()` 都只返回一个 `char16_t`！

因此，随后再次调用 `mbrtoc16()` 会解析出代理对中的下一个值，并返回 `(size_t)(-3)` 来告诉你发生了这种情况。

你也可以为 `pc16` 或 `pc32` 传入 `NULL`。这样不会存储任何结果，但如果你只关心函数的返回值，可以这么用。

最后，如果你为 `s` 传入 `NULL`，该调用等价于：

```c
mbrtoc16(NULL, "", 1, ps)
```

由于这种情况下字符是一个 NUL，其效果就是将 `ps` 中的状态重置为初始转换状态。

#### 示例

常规用法示例，我们从多字节字符串 `"€Zillion"` 中获取前两个字符值：

```c
#include <uchar.h>
#include <stdio.h>  // 用于 printf()
#include <locale.h> // 用于 setlocale()
#include <string.h> // 用于 memset()

int main(void)
{
    char *s = "\u20acZillion"; // 20ac 是 "€"
    char16_t pc16;
    size_t r;
    mbstate_t mbs;

    setlocale(LC_ALL, "");
    memset(&mbs, 0, sizeof mbs);

    // 检查接下来的 8 个字节，看看里面有没有完整字符
    r = mbrtoc16(&pc16, s, 8, &mbs);

    printf("%zu\n", r);   // 打印一个 >= 1 的值（在 UTF-8 区域设置下为 3）
    printf("%#x\n", pc16); // 为 "€" 打印 0x20ac

    s += r; // 移动到下一个字符

    // 检查接下来的 8 个字节，看看里面有没有完整字符
    r = mbrtoc16(&pc16, s, 8, &mbs);

    printf("%zu\n", r);   // 打印 1
    printf("%#x\n", pc16); // 为 "Z" 打印 0x5a
}
```

使用代理对的示例。在这种情况下，我们读取的字节数足以获得整个字符，但结果必须存储在两个 `char16_t` 中，需要两次调用才能把它们都取出来。

```c
#include <uchar.h>
#include <stdio.h>  // 用于 printf()
#include <string.h> // 用于 memset()
#include <locale.h> // 用于 setlocale()

int main(void)
{
    char *s = "\U0001fbc5*"; // 火柴人字形，超过 16 位
    char16_t pc16;
    mbstate_t mbs;
    size_t r;

    setlocale(LC_ALL, "");
    memset(&mbs, 0, sizeof mbs);

    r = mbrtoc16(&pc16, s, 8, &mbs);

    printf("%zd\n", r);   // 在 UTF-8 区域设置下 r 为 4 字节
    printf("%#x\n", pc16); // 代理对的第一个值

    s += r; // 移动到下一个字符

    r = mbrtoc16(&pc16, s, 8, &mbs);

    printf("%zd\n", r);   // 此处 r 为 (size_t)(-3)，表示……
    printf("%#x\n", pc16); // ……代理对的第二个值

    // 因为 r 是 -3，说明我们仍在处理同一个字符，
    // 所以这次不要移动到下一个字符
    //s += r;  // 注释掉

    r = mbrtoc16(&pc16, s, 8, &mbs);

    printf("%zd\n", r);   // "*" 占 1 字节
    printf("%#x\n", pc16); // "*" 对应 0x2a
}
```

在我的系统上的输出，表明第一个字符由代理对 `(0xd83e, 0xdfc5)` 表示，而第二个字符由 `0x2a` 表示：

```
4
0xd83e
-3
0xdfc5
1
0x2a
```

#### 另见

`c16rtomb()`、`c32rtomb()`

---

## `c16rtomb()` `c32rtomb()`

可重启地将 `char16_t` 或 `char32_t` 转换为多字节字符

#### 概要

```c
#include <uchar.h>

size_t c16rtomb(char * restrict s, char16_t c16, mbstate_t * restrict ps);

size_t c32rtomb(char * restrict s, char32_t c32, mbstate_t * restrict ps);
```

#### 说明

如果你有一个存放在 `char16_t` 或 `char32_t` 中的字符，可以用这些函数将它们转换为多字节字符。

这些函数会算出在当前区域设置下该多字节字符需要多少字节，并将它们存入 `s` 指向的缓冲区中。

但这个缓冲区要开多大呢？幸运的是有一个宏可以帮忙：它不需要大于 `MB_CUR_MAX`。

作为一种特殊情况，如果 `s` 为 `NULL`，它等价于调用

```c
c16rtomb(buf, L'\0', ps); // 或者……
c32rtomb(buf, L'\0', ps);
```

其中 `buf` 是由系统维护、你无法访问的内部缓冲区。

这具有将 `ps` 状态重置为初始状态的效果。

最后，对于代理对（即字符被拆分到两个 `char16_t` 中的情况），你先用代理对的第一个值调用一次——此时函数会返回 `0`。然后再用代理对的第二个值调用一次，函数就会返回字节数并将结果存入数组 `s` 中。

#### 返回值

返回存入 `s` 所指数组中的字节数。

如果当前字符的处理尚未完成（例如代理对的情况），则返回 `0`。

如果发生编码错误，函数返回 `(size_t)(-1)`，并将 `errno` 设为 `EILSEQ`。

#### 示例

```c
#include <uchar.h>
#include <stdlib.h> // 用于 MB_CUR_MAX
#include <stdio.h>  // 用于 printf()
#include <string.h> // 用于 memset()
#include <locale.h> // 用于 setlocale()

int main(void)
{
    char16_t c16 = 0x20ac; // 欧元符号的 Unicode 码点
    char dest[MB_CUR_MAX];
    size_t r;
    mbstate_t mbs;

    setlocale(LC_ALL, "");
    memset(&mbs, 0, sizeof mbs); // 重置转换状态

    // 转换
    r = c16rtomb(dest, c16, &mbs);

    printf("r == %zd\n", r); // 在我的系统上 r == 3

    // 这应该会打印一个欧元符号
    printf("dest == \"%s\"\n", dest);
}
```

在我的系统上的输出：

```
r == 3
dest == "€"
```

下面是一个更复杂的示例，它先将多字节字符串中的一个大码点字符转换为代理对（就像上面 `mbrtoc16()` 的示例那样），然后再把它转换回多字节字符串并打印出来。

```c
#include <uchar.h>
#include <stdlib.h> // 用于 MB_CUR_MAX
#include <stdio.h>  // 用于 printf()
#include <string.h> // 用于 memset()
#include <locale.h> // 用于 setlocale()

int main(void)
{
    char *src = "\U0001fbc5*"; // 火柴人字形，超过 16 位
    char dest[MB_CUR_MAX];
    char16_t surrogate0, surrogate1;
    mbstate_t mbs;
    size_t r;

    setlocale(LC_ALL, "");
    memset(&mbs, 0, sizeof mbs); // 重置转换状态

    // 获取第一个代理字符
    r = mbrtoc16(&surrogate0, src, 8, &mbs);

    // 获取下一个代理字符
    src += r; // 移动到下一个字符
    r = mbrtoc16(&surrogate1, src, 8, &mbs);

    printf("Surrogate pair: %#x, %#x\n", surrogate0, surrogate1);

    // 现在反向转换回去
    memset(&mbs, 0, sizeof mbs); // 重置转换状态

    // 处理第一个代理字符
    r = c16rtomb(dest, surrogate0, &mbs);

    // 此时 r 应该为 0，因为字符尚未处理完毕。
    // 而且 dest 里现在还没有任何有用的东西……暂时还没有！
    printf("r == %zd\n", r); // r == 0

    // 处理第二个代理字符
    r = c16rtomb(dest, surrogate1, &mbs);

    // 现在应该大功告成了。r 应该是字节数，
    // 而 dest 应该保存着这个字符。
    printf("r == %zd\n", r); // 在我的系统上 r == 4

    // 如果你的字体支持，这应该会打印一个火柴人
    printf("dest == \"%s\"\n", dest);
}
```

#### 另见

`mbrtoc16()`、`mbrtoc32()`

# `<wchar.h>` 宽字符处理

| 函数 | 说明 |
| --- | --- |
| `btowc()` | 将单字节字符转换为宽字符 |
| `fgetwc()` | 从宽流读取一个宽字符 |
| `fgetws()` | 从宽流读取一个宽字符串 |
| `fputwc()` | 向宽流写入一个宽字符 |
| `fputws()` | 向宽流写入一个宽字符串 |
| `fwide()` | 获取或设置流的定向 |
| `fwprintf()` | 向宽流进行格式化宽字符输出 |
| `fwscanf()` | 从宽流进行格式化宽字符输入 |
| `getwchar()` | 从 `stdin` 读取一个宽字符 |
| `getwc()` | 从 `stdin` 读取一个宽字符 |
| `mbrlen()` | 可重启地计算多字节字符的字节数 |
| `mbrtowc()` | 可重启地将多字节字符转换为宽字符 |
| `mbsinit()` | 测试 `mbstate_t` 是否处于初始转换状态 |
| `mbsrtowcs()` | 可重启地将多字节字符串转换为宽字符串 |
| `putwchar()` | 向 `stdout` 写入一个宽字符 |
| `putwc()` | 向 `stdout` 写入一个宽字符 |
| `swprintf()` | 向宽字符串进行格式化宽字符输出 |
| `swscanf()` | 从宽字符串进行格式化宽字符输入 |
| `ungetwc()` | 将一个宽字符推回输入流 |
| `vfwprintf()` | 向宽流进行可变参数格式化宽字符输出 |
| `vfwscanf()` | 从宽流进行可变参数格式化宽字符输入 |
| `vswprintf()` | 向宽字符串进行可变参数格式化宽字符输出 |
| `vswscanf()` | 从宽字符串进行可变参数格式化宽字符输入 |
| `vwprintf()` | 可变参数格式化宽字符输出 |
| `vwscanf()` | 可变参数格式化宽字符输入 |
| `wcscat()` | 危险地拼接宽字符串 |
| `wcschr()` | 在宽字符串中查找宽字符 |
| `wcscmp()` | 比较宽字符串 |
| `wcscoll()` | 按区域设置比较两个宽字符串 |
| `wcscpy()` | 危险地复制宽字符串 |
| `wcscspn()` | 统计宽字符串开头不属于指定集合的字符数 |
| `wcsftime()` | 格式化日期与时间输出 |
| `wcslen()` | 返回宽字符串的长度 |
| `wcsncat()` | 更安全地拼接宽字符串 |
| `wcsncmp()` | 限长比较宽字符串 |
| `wcsncpy()` | 更安全地复制宽字符串 |
| `wcspbrk()` | 在宽字符串中搜索指定集合中的任意宽字符 |
| `wcsrchr()` | 从末尾起在宽字符串中查找宽字符 |
| `wcsrtombs()` | 可重启地将宽字符串转换为多字节字符串 |
| `wcsspn()` | 统计宽字符串开头属于指定集合的字符数 |
| `wcsstr()` | 在宽字符串中查找另一个宽字符串 |
| `wcstod()` | 将宽字符串转换为 `double` |
| `wcstof()` | 将宽字符串转换为 `float` |
| `wcstok()` | 切分宽字符串 |
| `wcstold()` | 将宽字符串转换为 `long double` |
| `wcstoll()` | 将宽字符串转换为 `long long` |
| `wcstol()` | 将宽字符串转换为 `long` |
| `wcstoull()` | 将宽字符串转换为 `unsigned long long` |
| `wcstoul()` | 将宽字符串转换为 `unsigned long` |
| `wcsxfrm()` | 转换宽字符串以便按区域设置进行比较 |
| `wctob()` | 将宽字符转换为单字节字符 |
| `wctombr()` | 可重启地将宽字符转换为多字节字符 |
| `wmemcmp()` | 比较内存中的宽字符 |
| `wmemcpy()` | 复制宽字符内存 |
| `wmemmove()` | 复制可能重叠的宽字符内存 |
| `wprintf()` | 格式化宽字符输出 |
| `wscanf()` | 格式化宽字符输入 |

这些是 `<stdio.h>` 中对应函数的宽字符变体。

请记住，你不能把多字节输出函数（比如 `printf()`）和宽字符输出函数（比如 `wprintf()`）混着用。输出流具有多字节定向或宽字符定向，会在对该流发起第一次 I/O 调用时确定下来（也可以通过 `fwide()` 显式设置）。

所以，选好其中一种，然后从一而终。

你可以通过在前面加上前缀 `L` 来指定宽字符常量和宽字符串字面量：

```c
wchar_t *s = L"Hello, world!";
wchar_t c = L'B';
```

这个头文件还引入了字符 I/O 函数所使用的 `wint_t` 类型。它是一种可以容纳任意单个宽字符的类型，同时还能容纳用于表示宽文件结束的宏 `WEOF`。

## 可重启函数

最后，稍微说明一下这里包含的“可重启（restartable）”函数。在进行字符转换时，某些编码要求 C 语言持续记录转换到目前为止的某些进度状态。

对于很多函数而言，C 语言会使用一个内部变量来保存状态，而且这个变量在多次函数调用之间是共享的。问题在于，如果你在写多线程代码，这个状态就可能会被其他线程踩踏破坏。

为了避免这种情况，每个线程都需要用不透明类型 `mbstate_t` 的变量来维护自己的状态。而“可重启”函数允许你将这个状态传进去，从而让每个线程都能各用各的。

## `wprintf()`、`fwprintf()`、`swprintf()`

使用宽字符串进行格式化输出

#### 概要

```c
#include <stdio.h>  // 用于 fwprintf()
#include <wchar.h>

int wprintf(const wchar_t * restrict format, ...);

int fwprintf(FILE * restrict stream, const wchar_t * restrict format, ...);

int swprintf(wchar_t * restrict s, size_t n,
             const wchar_t * restrict format, ...);
```

#### 说明

这些函数分别是 `printf()`、`fprintf()` 和 `sprintf()` 的宽字符版本。详细而完整的用法请参阅它们的参考页面。

它们与原版基本相同，只是格式字符串换成了宽字符串而非多字节字符串。

此外，`swprintf()` 类似于 `snprintf()`，二者都会接收目标数组的大小作为参数。

还有一点：为 `%s` 说明符指定的精度对应的是打印的宽字符数，而不是字节数。如果你还知道其他差异，请告诉我。

#### 返回值

返回输出的宽字符数量；如果发生错误，则返回 `-1`。

#### 示例

```c
#include <stdio.h>
#include <wchar.h>

int main(void)
{
    char *mbs = "multibyte";
    wchar_t *ws = L"wide";

    wprintf(L"We're all wide for %s and %ls!\n", mbs, ws);

    double pi = 3.14159265358979;
    wprintf(L"pi = %f\n", pi);
}
```

输出：

```
We're all wide for multibyte and wide!
pi = 3.141593
```

#### 另见

`printf()`、`vwprintf()`

---

## `wscanf()`、`fwscanf()`、`swscanf()`

从宽流或宽字符串中扫描格式化输入

#### 概要

```c
#include <stdio.h>  // 用于 fwscanf()
#include <wchar.h>

int wscanf(const wchar_t * restrict format, ...);

int fwscanf(FILE * restrict stream, const wchar_t * restrict format, ...);

int swscanf(const wchar_t * restrict s, const wchar_t * restrict format, ...);
```

#### 说明

这些是 `scanf()`、`fscanf()` 和 `sscanf()` 的宽字符变体。

所有细节请参阅 `scanf()` 参考页。

#### 返回值

返回成功扫描的项数；如果发生某种输入失败，则返回 `EOF`。

#### 示例

```c
#include <stdio.h>
#include <wchar.h>

int main(void)
{
    int quantity;
    wchar_t item[100];

    wprintf(L"Enter \"quantity: item\"\n");

    if (wscanf(L"%d:%99ls", &quantity, item) != 2)
        wprintf(L"Malformed input!\n");
    else
        wprintf(L"You entered: %d %ls\n", quantity, item);
}
```

输出（输入为 `12: apples`）：

```
Enter "quantity: item"
12: apples
You entered: 12 apples
```

#### 另见

`scanf()`、`vwscanf()`

---

## `vwprintf()`、`vfwprintf()`、`vswprintf()`

使用可变参数列表（`va_list`）的 `wprintf()` 变体

#### 概要

```c
#include <stdio.h>  // 用于 vfwprintf()
#include <stdarg.h>
#include <wchar.h>

int vwprintf(const wchar_t * restrict format, va_list arg);

int vswprintf(wchar_t * restrict s, size_t n,
              const wchar_t * restrict format, va_list arg);

int vfwprintf(FILE * restrict stream, const wchar_t * restrict format,
              va_list arg);
```

#### 说明

这些函数是 `vprintf()` 系列函数的宽字符变体。你可以参考那一页了解更多细节。

#### 返回值

返回存储的宽字符数；出错时返回负值。

#### 示例

在这个示例里，我们自己写了一个带时间戳输出功能的 `wprintf()` 版本，叫做 `wlogger()`。注意看调用 `wlogger()` 时，它拥有 `wprintf()` 的所有花哨功能。

```c
#include <stdarg.h>
#include <wchar.h>
#include <time.h>

int wlogger(wchar_t *format, ...)
{
    va_list va;
    time_t now_secs = time(NULL);
    struct tm *now = gmtime(&now_secs);

    // 按 "YYYY-MM-DD hh:mm:ss : " 格式输出时间戳
    wprintf(L"%04d-%02d-%02d %02d:%02d:%02d : ",
            now->tm_year + 1900, now->tm_mon + 1, now->tm_mday,
            now->tm_hour, now->tm_min, now->tm_sec);

    va_start(va, format);
    int result = vwprintf(format, va);
    va_end(va);

    wprintf(L"\n");

    return result;
}

int main(void)
{
    int x = 12;
    float y = 3.2;

    wlogger(L"Hello!");
    wlogger(L"x = %d and y = %.2f", x, y);
}
```

输出：

```
2021-03-30 04:25:49 : Hello!
2021-03-30 04:25:49 : x = 12 and y = 3.20
```

#### 另见

`printf()`、`vprintf()`

---

## `vwscanf()`、`vfwscanf()`、`vswscanf()`

使用可变参数列表（`va_list`）的 `wscanf()` 变体

#### 概要

```c
#include <stdio.h>  // 用于 vfwscanf()
#include <stdarg.h>
#include <wchar.h>

int vwscanf(const wchar_t * restrict format, va_list arg);

int vfwscanf(FILE * restrict stream, const wchar_t * restrict format,
             va_list arg);

int vswscanf(const wchar_t * restrict s, const wchar_t * restrict format,
             va_list arg);
```

#### 说明

这些是 `vscanf()` 系列函数的宽字符对应版本。详情请参阅它们的参考页面。

#### 返回值

返回成功扫描的项数；如果发生某种输入失败，则返回 `EOF`。

#### 示例

我得承认，我绞尽脑汁才想出来你什么时候会想用这玩意。我能找到的最好例子来自 Stack Overflow[^79]，它把 `scanf()` 的返回值与预期值做比对来进行错误检查。下面展示的就是它的一个变体。

```c
#include <stdarg.h>
#include <wchar.h>
#include <assert.h>

int error_check_wscanf(int expected_count, wchar_t *format, ...)
{
    va_list va;

    va_start(va, format);
    int count = vwscanf(format, va);
    va_end(va);

    // 如果条件为假，这一行会让程序崩溃：
    assert(count == expected_count);

    return count;
}

int main(void)
{
    int a, b;
    float c;

    error_check_wscanf(3, L"%d, %d/%f", &a, &b, &c);
    error_check_wscanf(2, L"%d", &a);
}
```

#### 另见

`wscanf()`

---

## `getwc()`、`fgetwc()`、`getwchar()`

从输入流读取一个宽字符

#### 概要

```c
#include <stdio.h>  // 用于 getwc() 和 fgetwc()
#include <wchar.h>

wint_t getwchar(void);

wint_t getwc(FILE *stream);

wint_t fgetwc(FILE *stream);
```

#### 说明

这些是 `fgetc()` 的宽字符变体。

`fgetwc()` 和 `getwc()` 完全相同，只不过 `getwc()` 可能以宏的形式实现，并且允许对 `stream` 参数求值多次。

`getwchar()` 等价于将 `stream` 设为 `stdin` 的 `getwc()`。

我真不知道为什么会有人用 `getwc()` 而不用 `fgetwc()`，不过要是谁知道原因，给我发个消息说说。

#### 返回值

返回输入流中的下一个宽字符。遇到文件结束或出错时返回 `WEOF`。

如果发生 I/O 错误，流上的错误标志也会被设置。

如果遇到无效的字节序列，`errno` 会被设为 `ILSEQ`。

#### 示例

读取文件中的所有字符，只输出在文件中找到的字母 `'b'`：

```c
#include <stdio.h>
#include <wchar.h>

int main(void)
{
    FILE *fp;
    wint_t c;

    fp = fopen("datafile.txt", "r");  // 记得检查错误！

    // 这个 while 语句先把返回值赋给 c，再与 EOF 比较：

    while((c = fgetc(fp)) != WEOF)
        if (c == L'b')
            fputwc(c, stdout);

    fclose(fp);
}
```

#### 另见

`fputwc`、`fgetws`、`errno`

---

## `fgetws()`

从文件读取一个宽字符串

#### 概要

```c
#include <stdio.h>
#include <wchar.h>

wchar_t *fgetws(wchar_t * restrict s, int n, FILE * restrict stream);
```

#### 说明

这是 `fgets()` 的宽字符版本。详情请参阅它的参考页面。

字符串会以宽 NUL 字符结尾。

#### 返回值

成功时返回 `s`；遇到文件结束或出错时返回 `NULL` 指针。

#### 示例

下面的示例从文件中逐行读取内容，并在每行前面加上行号：

```c
#include <stdio.h>
#include <wchar.h>

#define BUF_SIZE 1024

int main(void)
{
    FILE *fp;
    wchar_t buf[BUF_SIZE];

    fp = fopen("textfile.txt", "r");  // 记得检查错误！

    int line_count = 0;

    while ((fgetws(buf, BUF_SIZE, fp)) != NULL)
        wprintf(L"%04d: %ls", ++line_count, buf);

    fclose(fp);
}
```

对于包含以下各行（不含前置行号）的文件，示例输出如下：

```
0001: line 1
0002: line 2
0003: something
0004: line 4
```

#### 另见

`fgetwc()`、`fgets()`

---

## `putwchar()`、`putwc()`、`fputwc()`

向控制台或文件写入单个宽字符

#### 概要

```c
#include <stdio.h>  // 用于 putwc() 和 fputwc()
#include <wchar.h>

wint_t putwchar(wchar_t c);

wint_t putwc(wchar_t c, FILE *stream);

wint_t fputwc(wchar_t c, FILE *stream);
```

#### 说明

这些是 `fputc()` 一组函数的宽字符等价物。你可以在那个参考章节中找到更多信息。

`fputwc()` 和 `putwc()` 完全相同，只不过 `putwc()` 可能以宏的形式实现，并且允许对 `stream` 求值多次。

`putwchar()` 等价于将 `stream` 设为 `stdin` 的 `putwc()`。

我真不知道为什么会有人用 `putwc()` 而不用 `fputwc()`，不过要是谁知道原因，给我发个消息说说。

#### 返回值

返回写入的宽字符；出错时返回 `WEOF`。

如果是 I/O 错误，流上的错误标志会被设置。

如果是编码错误，`errno` 会被设为 `EILSEQ`。

#### 示例

读取文件中的所有字符，只输出在文件中找到的字母 `'b'`：

```c
#include <stdio.h>
#include <wchar.h>

int main(void)
{
    FILE *fp;
    wint_t c;

    fp = fopen("datafile.txt", "r");  // 记得检查错误！

    // 这个 while 语句先把返回值赋给 c，再与 EOF 比较：

    while((c = fgetc(fp)) != WEOF)
        if (c == L'b')
            fputwc(c, stdout);

    fclose(fp);
}
```

#### 另见

`fgetwc()`、`fputc()`、`errno`

---

## `fputws()`

向文件写入一个宽字符串

#### 概要

```c
#include <stdio.h>
#include <wchar.h>

int fputws(const wchar_t * restrict s, FILE * restrict stream);
```

#### 说明

这是 `fputs()` 的宽字符版本。

传入一个宽字符串和一个输出流，它就会照样写进去。

#### 返回值

成功时返回非负值；出错时返回 `EOF`。

#### 示例

```c
#include <stdio.h>
#include <wchar.h>

int main(void)
{
    fputws(L"Hello, world!\n", stdout);
}
```

#### 另见

`fputwc()`、`fputs()`

---

## `fwide()`

获取或设置流的定向

#### 概要

```c
#include <stdio.h>
#include <wchar.h>

int fwide(FILE *stream, int mode);
```

#### 说明

流既可以是宽定向的（wide-oriented，表示正在使用宽字符函数），也可以是字节定向的（byte-oriented，表示正在使用常规多字节函数）。或者，在尚未选定定向之前，处于未定向状态（unoriented）。

有两种方法可以设置未定向流的定向：

- 隐式设置：直接使用类似 `printf()`（字节定向）或 `wprintf()`（宽定向）的函数，流的定向就会随之确定。
- 显式设置：使用本函数来进行设置。

你可以通过向 `mode` 传入不同的数字来设置流的定向：

| `mode` | 说明 |
| --- | --- |
| `0` | 不改变定向 |
| `-1` | 将流设为字节定向 |
| `1` | 将流设为宽定向 |

（我这里写的是 `-1` 和 `1`，但实际上任意正数或负数都可以。）

大多数人都是选好宽字符函数或字节函数（`printf()` 或 `wprintf()`）就直接开始用，压根不会用 `fwide()` 来设置定向。

而且一旦定向确定下来，你就没法再更改它了。所以在这方面你也用不上 `fwide()`。

那它到底能用来干嘛呢？

你可以把 `0` 作为 `mode` 传进去并检查返回值，借此检测一个流当前处于什么定向。

#### 返回值

如果流是宽定向的，返回大于零的值。

如果流是字节定向的，返回小于零的值。

如果流是未定向的，返回零。

#### 示例

设置为字节定向的示例：

```c
#include <stdio.h>
#include <wchar.h>

int main(void)
{
    printf("Hello world!\n");  // 隐式设为字节定向

    int mode = fwide(stdout, 0);

    printf("Stream is %s-oriented\n", mode < 0? "byte": "wide");
}
```

输出：

```
Hello world!
Stream is byte-oriented
```

设置为宽定向的示例：

```c
#include <stdio.h>
#include <wchar.h>

int main(void)
{
    wprintf(L"Hello world!\n");  // 隐式设为宽定向

    int mode = fwide(stdout, 0);

    wprintf(L"Stream is %ls-oriented\n", mode < 0? L"byte": L"wide");
}
```

输出：

```
Hello world!
Stream is wide-oriented
```

---

## `ungetwc()`

将一个宽字符推回输入流

#### 概要

```c
#include <stdio.h>
#include <wchar.h>

wint_t ungetwc(wint_t c, FILE *stream);
```

#### 说明

这是 `ungetc()` 的宽字符变体。

它执行与 `fgetwc()` 相反的操作，将一个字符推回输入流中。

标准保证你至少可以连续这么做一次。你也许还能多推回几次，但这取决于具体实现。如果中间没有读取操作就调用太多次，可能会返回错误。

设置文件位置会丢弃任何通过 `ungetwc()` 推回但尚未被随后读取的字符。

调用成功后，文件结束标志会被清除。

#### 返回值

成功时返回被推回字符的值；失败时返回 `WEOF`。

#### 示例

这个示例先读取一个标点符号，然后读取它之后直到下一个标点符号之前的所有内容。它返回开头的标点符号，并把其余内容存入字符串中。

```c
#include <stdio.h>
#include <wctype.h>
#include <wchar.h>

wint_t read_punctstring(FILE *fp, wchar_t *s)
{
    wint_t origpunct, c;

    origpunct = fgetwc(fp);

    if (origpunct == WEOF)  // 遇到文件结束时返回 EOF
        return WEOF;

    while (c = fgetwc(fp), !iswpunct(c) && c != WEOF)
        *s++ = c;  // 将其保存到字符串中

    *s = L'\0';  // 用 NUL 终止字符串

    // 如果最后读到的是标点符号，就把它推回流中，以便下次
    // 读取：
    if (iswpunct(c))
        ungetwc(c, fp);

    return origpunct;
}

int main(void)
{
    wchar_t s[128];
    wint_t c;

    while ((c = read_punctstring(stdin, s)) != WEOF) {
        wprintf(L"%lc: %ls\n", c, s);
    }
}
```

示例输入：

```
!foo#bar*baz
```

示例输出：

```
!: foo
#: bar
*: baz
```

#### 另见

`fgetwc()`、`ungetc()`

---

## `wcstod()`、`wcstof()`、`wcstold()`

将宽字符串转换为浮点数

#### 概要

```c
#include <wchar.h>

double wcstod(const wchar_t * restrict nptr, wchar_t ** restrict endptr);

float wcstof(const wchar_t * restrict nptr, wchar_t ** restrict endptr);

long double wcstold(const wchar_t * restrict nptr, wchar_t ** restrict endptr);
```

#### 说明

这些是 `strtod()` 家族函数的宽字符对应版本。详情请参阅它们的参考页面。

#### 返回值

返回字符串转换后的浮点值。

如果字符串中没有有效的数字，则返回 `0`。

发生上溢时，根据返回类型返回带有适当符号的 `HUGE_VAL`、`HUGE_VALF` 或 `HUGE_VALL`，并将 `errno` 设为 `ERANGE`。

发生下溢时，返回一个绝对值不大于最小规格化正数且带有适当符号的数值。具体实现可能会将 `errno` 设为 `ERANGE`。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    wchar_t *inp = L" 123.4567beej";
    wchar_t *badchar;

    double val = wcstod(inp, &badchar);

    wprintf(L"Converted string to %f\n", val);
    wprintf(L"Encountered bad characters: %ls\n", badchar);

    val = wcstod(L"987.654321beej", NULL);
    wprintf(L"Ignoring bad chars: %f\n", val);

    val = wcstod(L"11.2233", &badchar);

    if (*badchar == L'\0')
        wprintf(L"No bad chars: %f\n", val);
    else
        wprintf(L"Found bad chars: %f, %ls\n", val, badchar);
}
```

输出：

```
Converted string to 123.456700
Encountered bad characters: beej
Ignoring bad chars: 987.654321
No bad chars: 11.223300
```

#### 另见

`wcstol()`、`strtod()`、`errno`

---

## `wcstol()`、`wcstoll()`、`wcstoul()`、`wcstoull()`

将宽字符串转换为整数值

#### 概要

```c
#include <wchar.h>

long int wcstol(const wchar_t * restrict nptr,
                wchar_t ** restrict endptr, int base);

long long int wcstoll(const wchar_t * restrict nptr,
                      wchar_t ** restrict endptr, int base);

unsigned long int wcstoul(const wchar_t * restrict nptr,
                          wchar_t ** restrict endptr, int base);

unsigned long long int wcstoull(const wchar_t * restrict nptr,
                                wchar_t ** restrict endptr, int base);
```

#### 说明

这些是 `strtol()` 家族函数的宽字符对应版本，因此详情请参阅它们的参考页面。

#### 返回值

返回该字符串的整数值。

如果找不到任何可转换的内容，则返回 `0`。

如果结果超出表示范围，返回值会视情况为 `LONG_MIN`、`LONG_MAX`、`LLONG_MIN`、`LLONG_MAX`、`ULONG_MAX` 或 `ULLONG_MAX` 之一，并且将 `errno` 设为 `ERANGE`。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    // 全部以十进制（基数 10）输出

    wprintf(L"%ld\n", wcstol(L"123", NULL, 0));     // 123
    wprintf(L"%ld\n", wcstol(L"123", NULL, 10));    // 123
    wprintf(L"%ld\n", wcstol(L"101010", NULL, 2));  // 二进制，42
    wprintf(L"%ld\n", wcstol(L"123", NULL, 8));     // 八进制，83
    wprintf(L"%ld\n", wcstol(L"123", NULL, 16));    // 十六进制，291

    wprintf(L"%ld\n", wcstol(L"0123", NULL, 0));    // 八进制，83
    wprintf(L"%ld\n", wcstol(L"0x123", NULL, 0));   // 十六进制，291

    wchar_t *badchar;
    long int x = wcstol(L" 1234beej", &badchar, 0);

    wprintf(L"Value is %ld\n", x);                     // Value is 1234
    wprintf(L"Bad chars at \"%ls\"\n", badchar);       // Bad chars at "beej"
}
```

输出：

```
123
123
42
83
291
83
291
Value is 1234
Bad chars at "beej"
```

#### 另见

`wcstod()`、`strtol()`、`errno`、`wcstoimax()`、`wcstoumax()`

---

## `wcscpy()`、`wcsncpy()`

复制宽字符串

#### 概要

```c
#include <wchar.h>

wchar_t *wcscpy(wchar_t * restrict s1, const wchar_t * restrict s2);

wchar_t *wcsncpy(wchar_t * restrict s1,
                 const wchar_t * restrict s2, size_t n);
```

#### 说明

这些是 `strcpy()` 和 `strncpy()` 的宽字符版本。

它们会一直复制字符串直到遇到宽 NUL 字符；或者在更安全的 `wcsncpy()` 中，复制到遇到宽 NUL 字符或已复制 `n` 个宽字符为止。

如果 `s1` 中的字符串短于 `n`，`wcsncpy()` 会用宽 NUL 字符填充 `s2`，直到达到第 `n` 个宽字符为止。

尽管 `wcsncpy()` 因为绝不会越过 `s2` 末尾（前提是你正确设置了 `n`）而更安全，但如果 `s1` 的前 `n` 个字符中找不到 NUL，它依然不安全。在这种情况下，`s2` 将不会以 NUL 结尾。请务必确保 `n` 大于 `s1` 的字符串长度！

#### 返回值

返回 `s1`。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    wchar_t *s1 = L"Hello!";
    wchar_t s2[10];

    wcsncpy(s2, s1, 10);

    wprintf(L"\"%ls\"\n", s2);  // "Hello!"
}
```

#### 另见

`wmemcpy()`、`wmemmove()`、`strcpy()`、`strncpy()`

---

## `wmemcpy()`、`wmemmove()`

复制宽字符

#### 概要

```c
#include <wchar.h>

wchar_t *wmemcpy(wchar_t * restrict s1,
                 const wchar_t * restrict s2, size_t n);

wchar_t *wmemmove(wchar_t *s1, const wchar_t *s2, size_t n);
```

#### 说明

这些是 `memcpy()` 和 `memmove()` 的宽字符版本。

它们将 `n` 个宽字符从 `s2` 复制到 `s1`。

两者功能相同，区别在于 `wmemmove()` 保证能正确处理重叠的内存区域，而 `wmemcpy()` 不保证。

#### 返回值

两个函数都返回指针 `s1`。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    wchar_t s[100] = L"Goats";
    wchar_t t[100];

    wmemcpy(t, s, 6);        // 复制不重叠的内存

    wmemmove(s + 2, s, 6);   // 复制重叠的内存

    wprintf(L"s is \"%ls\"\n", s);
    wprintf(L"t is \"%ls\"\n", t);
}
```

输出：

```
s is "GoGoats"
t is "Goats"
```

#### 另见

`wcscpy()`、`wcsncpy()`、`memcpy()`、`memmove()`

---

## `wcscat()`、`wcsncat()`

拼接宽字符串

#### 概要

```c
#include <wchar.h>

wchar_t *wcscat(wchar_t * restrict s1, const wchar_t * restrict s2);

wchar_t *wcsncat(wchar_t * restrict s1,
                 const wchar_t * restrict s2, size_t n);
```

#### 说明

这些是 `strcat()` 和 `strncat()` 的宽字符变体。

它们将 `s2` 拼接到 `s1` 的末尾。

两者功能相同，区别在于 `wcsncat()` 允许你限制追加的宽字符数量。

请注意，`wcsncat()` 总会在末尾添加一个 NUL 终止符，即使已经追加了 `n` 个字符也是如此。因此请务必为它留出空间。

#### 返回值

两个函数都返回指针 `s1`。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    wchar_t dest[30] = L"Hello";
    wchar_t *src = L", World!";
    wchar_t numbers[] = L"12345678";

    wprintf(L"dest before strcat: \"%ls\"\n", dest);  // "Hello"

    wcscat(dest, src);
    wprintf(L"dest after strcat: \"%ls\"\n", dest);   // "Hello, world!"

    wcsncat(dest, numbers, 3);  // 拼接 numbers 的前 3 个字符
    wprintf(L"dest after strncat: \"%ls\"\n", dest);  // "Hello, world!123"
}
```

#### 另见

`strcat()`、`strncat()`

---

## `wcscmp()`、`wcsncmp()`、`wmemcmp()`

比较宽字符串或内存

#### 概要

```c
#include <wchar.h>

int wcscmp(const wchar_t *s1, const wchar_t *s2);

int wcsncmp(const wchar_t *s1, const wchar_t *s2, size_t n);

int wmemcmp(const wchar_t *s1, const wchar_t *s2, size_t n);
```

#### 说明

这些是 `memcmp()`、`strcmp()` 和 `strncmp()` 的宽字符变体。

`wcscmp()` 和 `wcsncmp()` 都会一直比较字符串直到遇到 NUL 字符。

`wcsncmp()` 还多了一项限制：它最多只比较前 `n` 个字符。

`wmemcmp()` 类似于 `wcsncmp()`，只不过它在遇到 NUL 时不会停止。

比较是针对字符值进行的（这个值可能是、也可能不是它的 Unicode 码点）。

#### 返回值

如果两块区域相等，返回零。

如果 `s1` 指向的区域小于 `s2`，返回负数。

如果 `s1` 指向的区域大于 `s2`，返回正数。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    wchar_t *s1 = L"Muffin";
    wchar_t *s2 = L"Muffin Sandwich";
    wchar_t *s3 = L"Muffin";

    wprintf(L"%d\n", wcscmp(L"Biscuits", L"Kittens"));  // <0，因为 'B' < 'K'
    wprintf(L"%d\n", wcscmp(L"Kittens", L"Biscuits"));  // >0，因为 'K' > 'B'

    if (wcscmp(s1, s2) == 0)
        wprintf(L"This won't get printed because the strings differ\n");

    if (wcscmp(s1, s3) == 0)
        wprintf(L"This will print because s1 and s3 are the same\n");

    // 这看起来有点怪……但如果两个字符串相同，它会返回零，
    // 而零也可以看作“假”。非假就是“真”，所以如果字符串相同，
    // (!wcscmp()) 就会为真。没错，这确实挺别扭的，但在实际代码里
    // 到处都能见到这种写法，你最好还是习惯一下：

    if (!wcscmp(s1, s3))
        wprintf(L"The strings are the same!\n");

    if (!wcsncmp(s1, s2, 6))
        wprintf(L"The first 6 characters of s1 and s2 are the same\n");
}
```

输出：

```
-1
1
This will print because s1 and s3 are the same
The strings are the same!
The first 6 characters of s1 and s2 are the same
```

#### 另见

`wcscoll()`、`memcmp()`、`strcmp()`、`strncmp()`

---

## `wcscoll()`

按区域设置比较两个宽字符串

#### 概要

```c
#include <wchar.h>

int wcscoll(const wchar_t *s1, const wchar_t *s2);
```

#### 说明

这是 `strcoll()` 的宽字符版本。详情请参阅该函数的参考页面。

它比 `wcscmp()` 慢，因此只在需要按特定区域设置进行比较时才使用它。

#### 返回值

如果两个区域在当前区域设置下相等，则返回零。

如果 `s1` 指向的区域在当前区域设置下小于 `s2`，则返回一个负数。

如果 `s1` 指向的区域在当前区域设置下大于 `s2`，则返回一个正数。

#### 示例

```c
#include <wchar.h>
#include <locale.h>

int main(void)
{
    setlocale(LC_ALL, "");

    // 如果你的源字符集不支持字符串中的 "é"，
    // 你可以将其替换为 `\u00e9`，即 "é" 的 Unicode 码点。

    wprintf(L"%d\n", wcscmp(L"é", L"f"));  // 报告 é > f，真讨厌。
    wprintf(L"%d\n", wcscoll(L"é", L"f")); // 报告 é < f，耶！
}
```

#### 另见

`wcscmp()`, `wcsxfrm()`, `strcoll()`

---

## `wcsxfrm()`

根据区域设置转换宽字符串以便比较

#### 概要

```c
#include <wchar.h>

size_t wcsxfrm(wchar_t * restrict s1,
               const wchar_t * restrict s2, size_t n);
```

#### 说明

这是 `strxfrm()` 的宽字符变体。详情请参阅该函数的参考页面。

#### 返回值

返回转换后的宽字符串的长度（以宽字符计）。

如果返回值大于 `n`，那么 `s1` 中的结果就完全靠不住了。

#### 示例

```c
#include <wchar.h>
#include <locale.h>
#include <stdlib.h>

// 转换字符串以便比较，返回一个 malloc 分配的结果
wchar_t *get_xfrm_str(wchar_t *s)
{
    int len = wcsxfrm(NULL, s, 0) + 1;
    wchar_t *d = malloc(len * sizeof(wchar_t));

    wcsxfrm(d, s, len);

    return d;
}

// 只做普通 wcscoll() 一半的工作，因为第二个字符串
// 传进来时就已经转换好了。
int half_wcscoll(wchar_t *s1, wchar_t *s2_transformed)
{
    wchar_t *s1_transformed = get_xfrm_str(s1);

    int result = wcscmp(s1_transformed, s2_transformed);

    free(s1_transformed);

    return result;
}

int main(void)
{
    setlocale(LC_ALL, "");

    // 预先转换要用于比较的目标字符串
    wchar_t *s = get_xfrm_str(L"éfg");

    // 反复与 "éfg" 进行比较
    wprintf(L"%d\n", half_wcscoll(L"fgh", s)); // "fgh" > "éfg"
    wprintf(L"%d\n", half_wcscoll(L"àbc", s)); // "àbc" < "éfg"
    wprintf(L"%d\n", half_wcscoll(L"ĥij", s)); // "ĥij" > "éfg"

    free(s);
}
```

输出：

```
1
-1
1
```

#### 另见

`wcscmp()`, `wcscoll()`, `strxfrm()`

---

## `wcschr()` `wcsrchr()`

在宽字符串中查找宽字符

#### 概要

```c
#include <wchar.h>

// C23 之前：
wchar_t *wcschr(const wchar_t *s, wchar_t c);
wchar_t *wcsrchr(const wchar_t *s, wchar_t c);
wchar_t *wmemchr(const wchar_t *s, wchar_t c, size_t n);

// C23：
QWchar_t *wcschr(QWchar_t *s, wchar_t c);
QWchar_t *wcsrchr(QWchar_t *s, wchar_t c);
QWchar_t *wmemchr(QWchar_t *s, wchar_t c, size_t n);
```

#### 说明

这些是 `strchr()`、`strrchr()` 和 `memchr()` 的宽字符等价函数。

它们在宽字符串中查找宽字符：从头开始查找（`wcschr()`）、从尾开始查找（`wcsrchr()`），或者在任意数量的宽字符范围内查找（`wmemchr()`）。

#### 返回值

这三个函数都会返回指向找到的宽字符的指针；如果很遗憾没有找到该字符，则返回 `NULL`。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    // "Hello, world!"
    //       ^  ^   ^
    //       A  B   C

    wchar_t *str = L"Hello, world!";
    wchar_t *p;

    p = wcschr(str, ',');      // p 现在指向位置 A
    p = wcsrchr(str, 'o');     // p 现在指向位置 B

    p = wmemchr(str, '!', 13); // p 现在指向位置 C

    // 反复查找所有出现的字母 'B'
    str = L"A BIG BROWN BAT BIT BEEJ";

    for(p = wcschr(str, 'B'); p != NULL; p = wcschr(p + 1, 'B')) {
        wprintf(L"Found a 'B' here: %ls\n", p);
    }
}
```

输出：

```
Found a 'B' here: BIG BROWN BAT BIT BEEJ
Found a 'B' here: BROWN BAT BIT BEEJ
Found a 'B' here: BAT BIT BEEJ
Found a 'B' here: BIT BEEJ
Found a 'B' here: BEEJ
```

#### 另见

`strchr()`, `strrchr()`, `memchr()`

---

## `wcsspn()` `wcscspn()`

返回宽字符串中完全由一组宽字符（或完全不由一组宽字符）组成的前缀长度

#### 概要

```c
#include <wchar.h>

size_t wcsspn(const wchar_t *s1, const wchar_t *s2);
size_t wcscspn(const wchar_t *s1, const wchar_t *s2);
```

#### 说明

它们是 `strspn()` 和 `strcspn()` 的宽字符对应函数。

它们计算 `s1` 所指向的字符串中完全由 `s2` 中出现的字符组成的前缀长度。或者，对于 `wcscspn()` 而言，计算完全由不在 `s2` 中出现的字符组成的前缀长度。

#### 返回值

`s1` 所指向的字符串中仅由 `s2` 中的字符组成的前缀长度（对于 `wcsspn()`），或由不在 `s2` 中的字符组成的前缀长度（对于 `wcscspn()`）。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    wchar_t str1[] = L"a banana";
    wchar_t str2[] = L"the bolivian navy on maneuvers in the south pacific";
    int n;

    // str1 中遇到非元音字母之前有多少个字母？
    n = wcsspn(str1, L"aeiou");
    wprintf(L"%d\n", n); // n == 1，只有 "a"

    // str1 中遇到非 a、b 或空格的字符之前有多少个字符？
    n = wcsspn(str1, L"ab ");
    wprintf(L"%d\n", n); // n == 4，"a ba"

    // str2 中遇到 "y" 之前有多少个字符？
    n = wcscspn(str2, L"y");
    wprintf(L"%d\n", n); // n = 16，"the bolivian nav"
}
```

#### 另见

`wcschr()`, `wcsrchr()`, `strspn()`

---

## `wcspbrk()`

在宽字符串中查找一组宽字符中的任意一个

#### 概要

```c
#include <wchar.h>

// C23 之前：
wchar_t *wcspbrk(const wchar_t *s1, const wchar_t *s2);

// C23：
QWchar_t *wcspbrk(QWchar_t *s1, const wchar_t *s2);
```

#### 说明

这是 `strpbrk()` 的宽字符变体。

它在宽字符串中查找一组宽字符中任意一个字符首次出现的位置。

#### 返回值

返回指向字符串 `s1` 中第一个也存在于字符串 `s2` 中的字符的指针。

如果 `s2` 中的任何字符都无法在 `s1` 中找到，则返回 `NULL`。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    //                  p 在调用 wcspbrk 后指向这里
    //                  v
    wchar_t *s1 = L"Hello, world!";
    wchar_t *s2 = L"dow!"; // 匹配这些字符中的任意一个

    wchar_t *p = wcspbrk(s1, s2); // p 指向字母 o

    wprintf(L"%ls\n", p); // "o, world!"
}
```

#### 另见

`wcschr()`, `wmemchr()`, `strpbrk()`

---

## `wcsstr()`

在另一个宽字符串中查找宽字符串

#### 概要

```c
#include <wchar.h>

// C23 之前：
wchar_t *wcsstr(const wchar_t *s1, const wchar_t *s2);

// C23：
QWchar_t *wcsstr(QWchar_t *s1, const wchar_t *s2);
```

#### 说明

这是 `strstr()` 的宽字符变体。

它在一个字符串中定位子字符串。

#### 返回值

返回指向 `s1` 中包含 `s2` 的位置的指针。

如果在 `s1` 中找不到 `s2`，则返回 `NULL`。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    wchar_t *str = L"The quick brown fox jumped over the lazy dogs.";
    wchar_t *p;

    p = wcsstr(str, L"lazy");
    wprintf(L"%ls\n", p == NULL? L"null": p); // "lazy dogs."

    // 此后 p 为 NULL，因为字符串 "wombat" 不在 str 中：
    p = wcsstr(str, L"wombat");
    wprintf(L"%ls\n", p == NULL? L"null": p); // "null"
}
```

#### 另见

`wcschr()`, `wcsrchr()`, `wcsspn()`, `wcscspn()`, `strstr()`

---

## `wcstok()`

将宽字符串拆分为词元

#### 概要

```c
#include <wchar.h>

wchar_t *wcstok(wchar_t * restrict s1, const wchar_t * restrict s2,
                wchar_t ** restrict ptr);
```

#### 说明

这是 `strtok()` 的宽字符版本。

而且和那个函数一样，它会修改字符串 `s1`。所以如果你想保留原字符串，请先复制一份。

一个关键区别在于，`wcstok()` 可以是线程安全的，因为你会把指向当前转换状态的指针 `ptr` 传进去。当首次传入非 `NULL` 的 `s1` 时，它会自动为你初始化该状态。（随后传入 `NULL` 作为 `s1` 的调用会更新该状态。）

#### 返回值

#### 示例

```c
#include <wchar.h>

int main(void)
{
    // 将字符串拆分为一系列由空格或标点符号分隔的单词
    wchar_t str[] = L"Where is my bacon, dude?";
    wchar_t *token;
    wchar_t *state;

    // 注意，下面这种 if-do-while 结构在使用 strtok() 时
    // 非常非常非常非常非常常见。

    // 获取第一个词元（确保确实存在第一个词元！）
    if ((token = wcstok(str, L".,?! ", &state)) != NULL) {
        do {
            wprintf(L"Word: \"%ls\"\n", token);

            // 现在，while 的继续条件会获取下一个词元
            // （通过将 NULL 作为第一个参数传入），
            // 并在词元不为 NULL 时继续循环：
        } while ((token = wcstok(NULL, L".,?! ", &state)) != NULL);
    }
}
```

输出：

```
Word: "Where"
Word: "is"
Word: "my"
Word: "bacon"
Word: "dude"
```

#### 另见

`strtok()`

---

## `wcslen()`

返回宽字符串的长度

#### 概要

```c
#include <wchar.h>

size_t wcslen(const wchar_t *s);
```

#### 说明

这是 `strlen()` 的宽字符对应函数。

#### 返回值

返回宽 NUL 终止符之前的宽字符数量。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    wchar_t *s = L"Hello, world!"; // 13 个字符

    // 打印 "The string is 13 characters long."：

    wprintf(L"The string is %zu characters long.\n", wcslen(s));
}
```

#### 另见

`strlen()`

---

## `wcsftime()`

格式化日期和时间输出

#### 概要

```c
#include <time.h>
#include <wchar.h>

size_t wcsftime(wchar_t * restrict s, size_t maxsize,
                const wchar_t * restrict format,
                const struct tm * restrict timeptr);
```

#### 说明

这是 `strftime()` 的宽字符等价函数。详情请参阅该函数的参考页面。

这里的 `maxsize` 指的是结果字符串中最多可以容纳的宽字符数。

#### 返回值

如果成功，返回写入的宽字符数量。

如果因为结果放不进分配的空间而失败，则返回 0，且字符串中的内容可能是任意值。

#### 示例

```c
#include <wchar.h>
#include <time.h>

#define BUFSIZE 128

int main(void)
{
    wchar_t s[BUFSIZE];
    time_t now = time(NULL);

    // %c：按当前区域设置打印日期
    wcsftime(s, BUFSIZE, L"%c", localtime(&now));
    wprintf(L"%ls\n", s); // Sun Feb 28 22:29:00 2021

    // %A：完整的星期名称
    // %B：完整的月份名称
    // %d：月份中的第几天
    wcsftime(s, BUFSIZE, L"%A, %B %d", localtime(&now));
    wprintf(L"%ls\n", s); // Sunday, February 28

    // %I：小时（12 小时制）
    // %M：分钟
    // %S：秒
    // %p：AM 或 PM
    wcsftime(s, BUFSIZE, L"It's %I:%M:%S %p", localtime(&now));
    wprintf(L"%ls\n", s); // It's 10:29:00 PM

    // %F：ISO 8601 格式 yyyy-mm-dd
    // %T：ISO 8601 格式 hh:mm:ss
    // %z：ISO 8601 时区偏移量
    wcsftime(s, BUFSIZE, L"ISO 8601: %FT%T%z", localtime(&now));
    wprintf(L"%ls\n", s); // ISO 8601: 2021-02-28T22:29:00-0800
}
```

#### 另见

`strftime()`

---

## `btowc()` `wctob()`

将单字节字符转换为宽字符

#### 概要

```c
#include <wchar.h>

wint_t btowc(int c);
int wctob(wint_t c);
```

#### 说明

这些函数用于在单字节字符和宽字符之间互相转换。

尽管参数和返回值涉及 `int`，但别被这误导了；它们在内部实际上会被转换为 `unsigned char`。

基本字符集中的字符保证是单字节的。

#### 返回值

`btowc()` 将单字节字符作为宽字符返回。如果传入了 `EOF`，或者该字节不对应任何有效的宽字符，则返回 `WEOF`。

`wctob()` 将宽字符作为单字节字符返回。如果传入了 `WEOF`，或者该宽字符不对应任何有效的单字节字符，则返回 `EOF`。

有关多字节字符与宽字符之间的转换，请参阅 `mbtowc()` 和 `wctomb()`。

#### 示例

```c
#include <wchar.h>

int main(void)
{
    wint_t wc = btowc('B');      // 将单字节转换为宽字符

    wprintf(L"Wide character: %lc\n", wc);

    unsigned char c = wctob(wc); // 转换回单字节

    wprintf(L"Single-byte character: %c\n", c);
}
```

输出：

```
Wide character: B
Single-byte character: B
```

#### 另见

`mbtowc()`, `wctomb()`

---

## `mbsinit()`

测试 `mbstate_t` 是否处于初始转换状态

#### 概要

```c
#include <wchar.h>

int mbsinit(const mbstate_t *ps);
```

#### 说明

对于 `mbstate_t` 变量中给定的转换状态，此函数用于判断它是否处于初始转换状态。

#### 返回值

如果 `ps` 指向的值处于初始转换状态，或者 `ps` 为 `NULL`，则返回非零值。

如果 `ps` 指向的值不处于初始转换状态，则返回 0。

#### 示例

对我来说，这个示例并没有做什么令人兴奋的事，它只会说 `mbstate_t` 变量始终处于初始状态。耶。

但如果你使用的是像 2022-JP 这样的有状态编码，不妨拿这个程序折腾一下，看看能不能让它进入中间状态。

这个程序开头有一小段代码，用来报告你当前区域设置的编码是否需要维护状态。

```c
#include <locale.h> // 为了 setlocale()
#include <string.h> // 为了 memset()
#include <stdlib.h> // 为了 mbtowc()
#include <wchar.h>

int main(void)
{
    mbstate_t state;
    wchar_t wc[128];

    setlocale(LC_ALL, "");

    int is_state_dependent = mbtowc(NULL, NULL, 0);

    wprintf(L"Is encoding state dependent? %d\n", is_state_dependent);

    memset(&state, 0, sizeof state); // 设为初始状态

    wprintf(L"In initial conversion state? %d\n", mbsinit(&state));

    mbrtowc(wc, "B", 5, &state);

    wprintf(L"In initial conversion state? %d\n", mbsinit(&state));
}
```

#### 另见

`mbtowc()`, `wctomb()`, `mbrtowc()`, `wcrtomb()`

---

## `mbrlen()`

可重启地计算多字节字符中的字节数

#### 概要

```c
#include <wchar.h>

size_t mbrlen(const char * restrict s, size_t n, mbstate_t * restrict ps);
```

#### 说明

这是 `mblen()` 的可重启版本。

它最多检查字符串 `s` 的 `n` 个字节，以确定当前字符包含多少个字节。

转换状态保存在 `ps` 中。

此函数不具备 `mblen()` 的那项功能——即查询当前字符编码是否有状态以及重置内部状态。

#### 返回值

返回该多字节字符所需的字节数。

如果 `s` 中的数据不是有效的多字节字符，则返回 `(size_t)(-1)`。

如果 `s` 中的数据是有效但不完整的多字节字符，则返回 `(size_t)(-2)`。

#### 示例

如果你的字符集不支持欧元符号“€”，请将下面代码中的该符号替换为 Unicode 转义序列 `\u20ac`。

```c
#include <locale.h> // 为了 setlocale()
#include <string.h> // 为了 memset()
#include <wchar.h>

int main(void)
{
    mbstate_t state;
    int len;

    setlocale(LC_ALL, "");

    memset(&state, 0, sizeof state); // 设为初始状态

    len = mbrlen("B", 5, &state);

    wprintf(L"Length of 'B' is %d byte(s)\n", len);

    len = mbrlen("€", 5, &state);

    wprintf(L"Length of '€' is %d byte(s)\n", len);
}
```

输出：

```
Length of 'B' is 1 byte(s)
Length of '€' is 3 byte(s)
```

#### 另见

`mblen()`

---

## `mbrtowc()`

可重启地将多字节字符转换为宽字符

#### 概要

```c
#include <wchar.h>

size_t mbrtowc(wchar_t * restrict pwc, const char * restrict s,
               size_t n, mbstate_t * restrict ps);
```

#### 说明

这是 `mbtowc()` 的可重启对应函数。

它将单个字符从多字节转换为宽字符，并在 `ps` 指向的变量中跟踪转换状态。

最多检查 `n` 个字节以转换为一个宽字符。

下面这两种写法是等价的，都会将 `ps` 指向的状态设为初始转换状态：

```c
mbrtowc(NULL, NULL, 0, &state);
mbrtowc(NULL, "", 1, &state);
```

另外，如果你只关心该多字节字符的字节长度，可以为 `pwc` 传入 `NULL`，这样就不会存储宽字符结果：

```c
int len = mbrtowc(NULL, "€", 5, &state);
```

此函数不具备 `mbtowc()` 的那项功能——即查询当前字符编码是否有状态以及重置内部状态。

#### 返回值

成功时，返回一个正数，对应于该多字节字符的字节数。

如果编码的字符是宽 NUL 字符，则返回 0。

如果 `s` 中的数据不是有效的多字节字符，则返回 `(size_t)(-1)`。

如果 `s` 中的数据是有效但不完整的多字节字符，则返回 `(size_t)(-2)`。

#### 示例

如果你的字符集不支持欧元符号“€”，请将下面代码中的该符号替换为 Unicode 转义序列 `\u20ac`。

```c
#include <string.h> // 为了 memset()
#include <stdlib.h> // 为了 mbtowc()
#include <locale.h> // 为了 setlocale()
#include <wchar.h>

int main(void)
{
    mbstate_t state;

    memset(&state, 0, sizeof state);

    setlocale(LC_ALL, "");

    wprintf(L"State dependency: %d\n", mbtowc(NULL, NULL, 0));

    wchar_t wc;
    int bytes;

    bytes = mbrtowc(&wc, "€", 5, &state);

    wprintf(L"L'%lc' takes %d bytes as multibyte char '€'\n", wc, bytes);
}
```

在我的系统上的输出：

```
State dependency: 0
L'€' takes 3 bytes as multibyte char '€'
```

#### 另见

`mbtowc()`, `wcrtomb()`

---

## `wcrtomb()`

可重启地将宽字符转换为多字节字符

#### 概要

```c
#include <wchar.h>

size_t wcrtomb(char * restrict s, wchar_t wc, mbstate_t * restrict ps);
```

#### 说明

这是 `wctomb()` 的可重启对应函数。

它将单个字符从宽字符转换为多字节字符，并在 `ps` 指向的变量中跟踪转换状态。

目标数组 `s` 的大小至少应为 `MB_CUR_MAX`[^80] 字节——此函数不会返回比这更大的结果。

请注意，结果数组中的值不会以 NUL 结尾。

如果你传入一个宽 NUL 字符，结果将包含将转换状态恢复到初始状态所需的任何字节，紧接着一个 NUL 字符，同时 `ps` 指向的状态也会被重置为初始状态：

```c
// 重置状态
wcrtomb(mb, L'\0', &state)
```

如果你不关心转换结果（也就是说，你只想重置状态或获取返回值），可以通过为 `s` 传入 `NULL` 来实现：

```c
wcrtomb(NULL, L'\0', &state); // 重置状态

int byte_count = wctomb(NULL, "X", &state); // 计算 'X' 的字节数
```

此函数不具备 `wctomb()` 的那项功能——即查询当前字符编码是否有状态以及重置内部状态。

#### 返回值

成功时，返回在当前区域设置下编码该宽字符所需的字节数。

如果输入是无效的宽字符，`errno` 将被设为 `EILSEQ`，并且函数返回 `(size_t)(-1)`。如果发生这种情况，转换状态就完全靠不住了，你最好直接重置它。

#### 示例

如果你的字符集不支持欧元符号“€”，请将下面代码中的该符号替换为 Unicode 转义序列 `\u20ac`。

```c
#include <string.h> // 为了 memset()
#include <stdlib.h> // 为了 mbtowc()
#include <locale.h> // 为了 setlocale()
#include <wchar.h>

int main(void)
{
    mbstate_t state;

    memset(&state, 0, sizeof state);

    setlocale(LC_ALL, "");

    wprintf(L"State dependency: %d\n", mbtowc(NULL, NULL, 0));

    char mb[10] = {0};
    int bytes = wcrtomb(mb, L'€', &state);

    wprintf(L"L'€' takes %d bytes as multibyte char '%s'\n", bytes, mb);
}
```

#### 另见

`mbrtowc()`, `wctomb()`, `errno`

---

## `mbsrtowcs()`

可重启地将多字节字符串转换为宽字符串

#### 概要

```c
#include <wchar.h>

size_t mbsrtowcs(wchar_t * restrict dst, const char ** restrict src,
                 size_t len, mbstate_t * restrict ps);
```

#### 说明

这是 `mbstowcs()` 的可重启版本。

它将多字节字符串转换为宽字符串。

结果存放在 `dst` 指向的缓冲区中，并且指针 `src` 会被更新以指示已经消耗了多少字符串（除非 `dst` 为 `NULL`）。

最多存储 `len` 个宽字符。

它还会接收一个指向其自身 `mbstate_t` 变量的指针 `ps`，用于保存转换状态。

如果你只关心返回值，可以将 `dst` 设为 `NULL`。这在获取多字节字符串中的字符数时非常有用。

在正常情况下，`src` 字符串会被消耗直到 NUL 字符，结果会被存入 `dst` 缓冲区，包括宽 NUL 字符在内。此时，`src` 指向的指针会被设为 `NULL`，转换状态也会被设为初始转换状态。

如果因为源字符串不是有效的字符序列而出错，转换会停止，且 `src` 指向的指针会被设为紧接在最后一个成功转换的多字节字符之后的地址。

#### 返回值

如果成功，返回转换的字符数，不包括任何 NUL 终止符。

如果多字节序列无效，函数返回 `(size_t)(-1)` 并将 `errno` 设为 `EILSEQ`。

#### 示例

下面我们将字符串“€5 ± π”转换为宽字符串：

```c
#include <locale.h> // 为了 setlocale()
#include <string.h> // 为了 memset()
#include <wchar.h>

#define WIDE_STR_SIZE 10

int main(void)
{
    const char *mbs = "€5 ± π"; // 这就是精确的价格范围

    wchar_t wcs[WIDE_STR_SIZE];

    setlocale(LC_ALL, "");

    mbstate_t state;
    memset(&state, 0, sizeof state);

    size_t count = mbsrtowcs(wcs, &mbs, WIDE_STR_SIZE, &state);

    wprintf(L"Wide string L\"%ls\" is %d characters\n", wcs, count);
}
```

输出：

```
Wide string L"€5 ± π" is 6 characters
```

下面是另一个使用 `mbsrtowcs()` 的示例：即使字符串里全是的多字节字符，也能获取它的字符长度。这与 `strlen()` 形成对比，后者返回的是字符串的总字节数。

```c
#include <stdio.h>  // 为了 printf()
#include <locale.h> // 为了 setlocale()

#include <string.h> // 为了 memset()
#include <stdint.h> // 为了 SIZE_MAX
#include <wchar.h>

size_t mbstrlen(const char *mbs)
{
    mbstate_t state;

    memset(&state, 0, sizeof state);

    return mbsrtowcs(NULL, &mbs, SIZE_MAX, &state);
}

int main(void)
{
    setlocale(LC_ALL, "");

    char *mbs = "€5 ± π"; // 这就是精确的价格范围

    printf("\"%s\" is %zu characters...\n", mbs, mbstrlen(mbs));
    printf("but it's %zu bytes!\n", strlen(mbs));
}
```

在我的系统上的输出：

```
"€5 ± π" is 6 characters...
but it's 10 bytes!
```

#### 另见

`mbrtowc()`, `mbstowcs()`, `wcsrtombs()`, `strlen()`, `errno`

---

## `wcsrtombs()`

可重启地将宽字符串转换为多字节字符串

#### 概要

```c
#include <wchar.h>

size_t wcsrtombs(char * restrict dst, const wchar_t ** restrict src,
                 size_t len, mbstate_t * restrict ps);
```

#### 说明

如果你有一个宽字符串，可以使用此函数将其转换为当前区域设置下的多字节字符串。

最多将 `len` 字节的数据存入 `dst` 指向的缓冲区中。复制完 NUL 终止符、复制满 `len` 字节，或发生其他错误时，转换即会停止。

如果 `dst` 是 `NULL` 指针，则不会存储任何结果。如果你只关心返回值（名义上是它在多字节字符串中占用的字节数，不包括 NUL 终止符），就可以这样做。

如果 `dst` 不是 `NULL` 指针，`src` 指向的指针会被修改，以指示复制了多少数据。如果它最终包含 `NULL`，说明一切顺利。在这种情况下，状态 `ps` 会被设为初始转换状态。

如果达到了 `len` 上限或发生了错误，它将指向 `dst+len` 之后的下一个地址。

#### 返回值

如果一切顺利，返回多字节字符串所需的字节数，不计 NUL 终止符。

如果字符串中有任何字符在当前区域设置下不对应有效的多字节字符，则返回 `(size_t)(-1)` 并将 `EILSEQ` 存入 `errno`。

#### 示例

下面我们将宽字符串“€5 ± π”转换为多字节字符串：

```c
#include <locale.h> // 为了 setlocale()
#include <string.h> // 为了 memset()
#include <wchar.h>

#define MB_STR_SIZE 20

int main(void)
{
    const wchar_t *wcs = L"€5 ± π"; // 这就是精确的价格范围

    char mbs[MB_STR_SIZE];

    setlocale(LC_ALL, "");

    mbstate_t state;
    memset(&state, 0, sizeof state);

    size_t count = wcsrtombs(mbs, &wcs, MB_STR_SIZE, &state);

    wprintf(L"Multibyte string \"%s\" is %d bytes\n", mbs, count);
}
```

下面是另一个示例辅助函数，它通过 `malloc()` 分配刚好能容纳转换后字符串的内存，然后返回结果。（当然，之后必须将其释放，以免内存泄漏。）

```c
#include <stdlib.h> // 为了 malloc()
#include <locale.h> // 为了 setlocale()
#include <string.h> // 为了 memset()
#include <stdint.h> // 为了 SIZE_MAX
#include <wchar.h>

char *get_mb_string(const wchar_t *wcs)
{
    setlocale(LC_ALL, "");

    mbstate_t state;
    memset(&state, 0, sizeof state);

    // 需要复制一份指针，因为 wcsrtombs 会修改它
    const wchar_t *p = wcs;

    // 计算存放结果所需的字节数
    size_t bytes_needed = wcsrtombs(NULL, &p, SIZE_MAX, &state);

    // 如果没有得到完整的有效转换，就放弃
    if (bytes_needed == (size_t)(-1))
        return NULL;

    // 为结果分配空间
    char *mbs = malloc(bytes_needed + 1); // +1 用于存放 NUL 终止符

    // 将转换状态设为初始状态
    memset(&state, 0, sizeof state);

    // 转换并存储结果
    wcsrtombs(mbs, &wcs, bytes_needed + 1, &state);

    // 确保一切顺利
    if (wcs != NULL) {
        free(mbs);
        return NULL;
    }

    // 成功！
    return mbs;
}

int main(void)
{
    char *mbs = get_mb_string(L"€5 ± π");

    wprintf(L"Multibyte result: \"%s\"\n", mbs);

    free(mbs);
}
```

#### 另见

`wcrtomb()`, `wcstombs()`, `mbsrtowcs()`, `errno`

# `<wctype.h>` 宽字符分类与转换

| 函数 | 说明 |
| --- | --- |
| `iswalnum()` | 测试宽字符是否为字母或数字。 |
| `iswalpha()` | 测试宽字符是否为字母 |
| `iswblank()` | 测试这是否为空白宽字符 |
| `iswcntrl()` | 测试这是否为控制宽字符。 |
| `iswctype()` | 确定宽字符分类 |
| `iswdigit()` | 测试此宽字符是否为数字 |
| `iswgraph()` | 测试宽字符是否为可打印的非空格字符 |
| `iswlower()` | 测试宽字符是否为小写字母 |
| `iswprint()` | 测试宽字符是否可打印 |
| `iswpunct()` | 测试宽字符是否为标点符号 |
| `iswspace()` | 测试宽字符是否为空白字符 |
| `iswupper()` | 测试宽字符是否为大写字母 |
| `iswxdigit()` | 测试宽字符是否为十六进制数字 |
| `towctrans()` | 将宽字符转换为大写或小写 |
| `towlower()` | 将大写宽字符转换为小写 |
| `towupper()` | 将小写宽字符转换为大写 |
| `wctrans()` | `towctrans()` 的辅助函数 |
| `wctype()` | `iswctype()` 的辅助函数 |

这就像 `<ctype.h>` 一样，只不过它是针对宽字符的。你可以用它来测试字符分类（比如“这个字符是空白字符吗？”），或者执行基本的字符转换（比如“把这个字符强制转换为小写”）。

## `iswalnum()`

测试宽字符是否为字母或数字。

#### 概要

```c
#include <wctype.h>

int iswalnum(wint_t wc);
```

#### 说明

基本上就是测试一个字符是否为字母（`A`-`Z` 或 `a`-`z`）或数字（`0`-`9`）。但根据区域设置（locale）的不同，其他一些字符也可能符合条件。

这等价于测试 `iswalpha()` 或 `iswdigit()` 是否为真。

#### 返回值

如果该字符是字母或数字，则返回真。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswalnum(L'a')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswalnum(L'B')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswalnum(L'5')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswalnum(L'?')? L"yes": L"no"); // no
}
```

#### 另见

`iswalpha()`、`iswdigit()`、`isalnum()`

---

## `iswalpha()`

测试宽字符是否为字母

#### 概要

```c
#include <wctype.h>

int iswalpha(wint_t wc);
```

#### 说明

基本上就是测试一个字符是否为字母（`A`-`Z` 或 `a`-`z`）。但根据区域设置（locale）的不同，其他一些字符也可能符合条件。（如果有其他字符符合条件，它们不会是控制字符、数字、标点符号或空格。）

这与测试 `iswupper()` 或 `iswlower()` 相同。

#### 返回值

如果该字符是字母，则返回真。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswalpha(L'a')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswalpha(L'B')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswalpha(L'5')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswalpha(L'?')? L"yes": L"no"); // no
}
```

#### 另见

`iswalnum()`、`isalpha()`

---

## `iswblank()`

测试这是否为空白宽字符

#### 概要

```c
#include <wctype.h>

int iswblank(wint_t wc);
```

#### 说明

空白字符（blank character）是在同一行中也用作单词分隔符的空白符。在 `"C"` 区域设置中，唯一的空白字符是空格和制表符。

其他区域设置可能会定义其他的空白字符。

#### 返回值

如果这是一个空白字符，则返回真。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswblank(L' ')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswblank(L'\t')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswblank(L'\n')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswblank(L'a')? L"yes": L"no");  // no
    wprintf(L"%ls\n", iswblank(L'?')? L"yes": L"no");  // no
}
```

#### 另见

`iswspace()`、`isblank()`

---

## `iswcntrl()`

测试这是否为控制宽字符。

#### 概要

```c
#include <wctype.h>

int iswcntrl(wint_t wc);
```

#### 说明

这方面的规范相当匮乏。不过我就假设它的工作方式和非宽字符版本一样吧。那我们就来看看非宽字符版本是怎么说的。

控制字符是特定于区域设置的非打印字符。

对于 `"C"` 区域设置，这意味着控制字符的范围在 `0x00` 到 `0x1F`（紧挨在 `SPACE` 之前的那个字符）以及 `0x7F`（`DEL` 字符）。

基本上，如果它不是一个 ASCII（或小于 128 的 Unicode）可打印字符，那么在 `"C"` 区域设置中它就是一个控制字符。

大概吧。

#### 返回值

如果这是一个控制字符，则返回真。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswcntrl(L'\t')? L"yes": L"no"); // yes（制表符）
    wprintf(L"%ls\n", iswcntrl(L'\n')? L"yes": L"no"); // yes（换行符）
    wprintf(L"%ls\n", iswcntrl(L'\r')? L"yes": L"no"); // yes（回车符）
    wprintf(L"%ls\n", iswcntrl(L'\a')? L"yes": L"no"); // yes（响铃符）
    wprintf(L"%ls\n", iswcntrl(L' ')? L"yes": L"no");  // no
    wprintf(L"%ls\n", iswcntrl(L'a')? L"yes": L"no");  // no
    wprintf(L"%ls\n", iswcntrl(L'?')? L"yes": L"no");  // no
}
```

#### 另见

`iscntrl()`

---

## `iswdigit()`

测试此宽字符是否为数字

#### 概要

```c
#include <wctype.h>

int iswdigit(wint_t wc);
```

#### 说明

测试宽字符是否为数字（`0`-`9`）。

#### 返回值

如果该字符是数字，则返回真。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswdigit(L'0')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswdigit(L'5')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswdigit(L'a')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswdigit(L'B')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswdigit(L'?')? L"yes": L"no"); // no
}
```

#### 另见

`iswalnum()`、`isdigit()`

---

## `iswgraph()`

测试宽字符是否为可打印的非空格字符

#### 概要

```c
#include <wctype.h>

int iswgraph(wint_t wc);
```

#### 说明

如果这是一个可打印（非控制）字符，且同时不是空白字符，则返回真。

基本上就是 `iswprint()` 为真且 `iswspace()` 为假的情况。

#### 返回值

如果这是一个可打印的非空格字符，则返回真。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswgraph(L'0')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswgraph(L'a')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswgraph(L'B')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswgraph(L'?')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswgraph(L' ')? L"yes": L"no");  // no
    wprintf(L"%ls\n", iswgraph(L'\n')? L"yes": L"no"); // no
}
```

#### 另见

`iswprint()`、`iswspace()`、`isgraph()`

---

## `iswlower()`

测试宽字符是否为小写字母

#### 概要

```c
#include <wctype.h>

int iswlower(wint_t wc);
```

#### 说明

测试字符是否为小写字母，范围为 `a`-`z`。

在其他区域设置中，可能还有其他小写字符。在所有情况下，要成为小写字母，以下条件必须为真：

```c
!iswcntrl(c) && !iswdigit(c) && !iswpunct(c) && !iswspace(c)
```

#### 返回值

如果宽字符为小写字母，则返回真。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswlower(L'c')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswlower(L'0')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswlower(L'B')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswlower(L'?')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswlower(L' ')? L"yes": L"no"); // no
}
```

#### 另见

`islower()`、`iswupper()`、`iswalpha()`、`towupper()`、`towlower()`

---

## `iswprint()`

测试宽字符是否可打印

#### 概要

```c
#include <wctype.h>

int iswprint(wint_t wc);
```

#### 说明

测试宽字符是否可打印，包括空格（`' '`）。所以它就像 `isgraph()` 一样，只不过没有把空格冷落在一旁。

#### 返回值

如果宽字符可打印（包括空格 `' '`），则返回真。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswprint(L'c')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswprint(L'0')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswprint(L' ')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswprint(L'\r')? L"yes": L"no"); // no
}
```

#### 另见

`isprint()`、`iswgraph()`、`iswcntrl()`

---

## `iswpunct()`

测试宽字符是否为标点符号

#### 概要

```c
#include <wctype.h>

int iswpunct(wint_t wc);
```

#### 说明

测试宽字符是否为标点符号。

对于任何给定的区域设置，这意味着：

```c
!isspace(c) && !isalnum(c)
```

#### 返回值

如果宽字符是标点符号，则为真。

#### 示例

结果可能会根据区域设置而有所不同。

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswpunct(L',')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswpunct(L'!')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswpunct(L'c')? L"yes": L"no");  // no
    wprintf(L"%ls\n", iswpunct(L'0')? L"yes": L"no");  // no
    wprintf(L"%ls\n", iswpunct(L' ')? L"yes": L"no");  // no
    wprintf(L"%ls\n", iswpunct(L'\n')? L"yes": L"no"); // no
}
```

#### 另见

`ispunct()`、`iswspace()`、`iswalnum()`

---

## `iswspace()`

测试宽字符是否为空白字符

#### 概要

```c
#include <wctype.h>

int iswspace(wint_t wc);
```

#### 说明

测试 `c` 是否为空白字符。它们通常是：

- 空格（`' '`）
- 换页符（`'\f'`）
- 换行符（`'\n'`）
- 回车符（`'\r'`）
- 水平制表符（`'\t'`）
- 垂直制表符（`'\v'`）

其他区域设置可能会指定其他的空白字符。对于所有空白字符，`iswalnum()`、`iswgraph()` 和 `iswpunct()` 均为假。

#### 返回值

如果该字符是空白字符，则为真。

#### 示例

结果可能会根据区域设置而有所不同。

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswspace(L' ')? L"yes": L"no");  // yes
    wprintf(L"%ls\n", iswspace(L'\n')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswspace(L'\t')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswspace(L',')? L"yes": L"no");  // no
    wprintf(L"%ls\n", iswspace(L'!')? L"yes": L"no");  // no
    wprintf(L"%ls\n", iswspace(L'c')? L"yes": L"no");  // no
}
```

#### 另见

`isspace()`、`iswblank()`

---

## `iswupper()`

测试宽字符是否为大写字母

#### 概要

```c
#include <wctype.h>

int iswupper(wint_t wc);
```

#### 说明

测试字符在当前区域设置中是否为大写字母。

要成为大写字母，以下条件必须为真：

```c
!iscntrl(c) && !isdigit(c) && !ispunct(c) && !isspace(c)
```

#### 返回值

如果宽字符为大写字母，则返回真。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswupper(L'B')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswupper(L'c')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswupper(L'0')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswupper(L'?')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswupper(L' ')? L"yes": L"no"); // no
}
```

#### 另见

`isupper()`、`iswlower()`、`iswalpha()`、`towupper()`、`towlower()`

---

## `iswxdigit()`

测试宽字符是否为十六进制数字

#### 概要

```c
#include <wctype.h>

int iswxdigit(wint_t wc);
```

#### 说明

如果宽字符是十六进制数字，则返回真。即它是 `0`-`9`、`a`-`f` 或 `A`-`F`。

#### 返回值

如果该字符是十六进制数字，则为真。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 测试这个字符
    //                v
    wprintf(L"%ls\n", iswxdigit(L'B')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswxdigit(L'c')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswxdigit(L'2')? L"yes": L"no"); // yes
    wprintf(L"%ls\n", iswxdigit(L'G')? L"yes": L"no"); // no
    wprintf(L"%ls\n", iswxdigit(L'?')? L"yes": L"no"); // no
}
```

#### 另见

`isxdigit()`、`iswdigit()`

---

## `iswctype()`

确定宽字符分类

#### 概要

```c
#include <wctype.h>

int iswctype(wint_t wc, wctype_t desc);
```

#### 说明

这是分类函数中的瑞士军刀；它把其他所有分类函数都集于一身。

你可以像这样调用它：

```c
if (iswctype(c, wctype("digit"))) // 或者 "alpha"、"space" 等等
```

它的行为就像你调用了：

```c
if (iswdigit(c))
```

区别在于你可以在运行时以字符串的形式指定想要进行的匹配类型，这可能会很方便。

`iswctype()` 依赖 `wctype()` 调用的返回值来完成它的工作。

从规范里“借”来的，以下是 `iswctype()` 调用及其等效写法：

| `iswctype()` 调用 | 硬编码等效写法 |
| --- | --- |
| `iswctype(c, wctype("alnum"))` | `iswalnum(c)` |
| `iswctype(c, wctype("alpha"))` | `iswalpha(c)` |
| `iswctype(c, wctype("blank"))` | `iswblank(c)` |
| `iswctype(c, wctype("cntrl"))` | `iswcntrl(c)` |
| `iswctype(c, wctype("digit"))` | `iswdigit(c)` |
| `iswctype(c, wctype("graph"))` | `iswgraph(c)` |
| `iswctype(c, wctype("lower"))` | `iswlower(c)` |
| `iswctype(c, wctype("print"))` | `iswprint(c)` |
| `iswctype(c, wctype("punct"))` | `iswpunct(c)` |
| `iswctype(c, wctype("space"))` | `iswspace(c)` |
| `iswctype(c, wctype("upper"))` | `iswupper(c)` |
| `iswctype(c, wctype("xdigit"))` | `iswxdigit(c)` |

有关该辅助函数如何工作的详情，请参阅 `wctype()` 文档。

#### 返回值

如果宽字符 `wc` 匹配 `desc` 中的字符类，则返回真。

#### 示例

在编译时不知道字符分类的情况下，测试给定的字符分类：

```c
#include <stdio.h> // 用于 fflush(stdout)
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    wchar_t c;      // 保存单个宽字符（用于测试）
    char desc[128]; // 保存字符类

    // 从用户获取字符和分类
    wprintf(L"Enter a character and character class: ");
    fflush(stdout);
    wscanf(L"%lc %s", &c, desc);

    // 根据给定的类计算类型
    wctype_t t = wctype(desc);

    if (t == 0)
        // 如果类型为 0，则表示是未知的类
        wprintf(L"Unknown character class: \"%s\"\n", desc);
    else {
        // 否则，让我们测试该字符并查看它是否属于该分类
        if (iswctype(c, t))
            wprintf(L"Yes! '%lc' is %s!\n", c, desc);
        else
            wprintf(L"Nope! '%lc' is not %s.\n", c, desc);
    }
}
```

输出：

```
Enter a character and character class: 5 digit
Yes! '5' is digit!

Enter a character and character class: b digit
Nope! 'b' is not digit.

Enter a character and character class: x alnum
Yes! 'x' is alnum!
```

#### 另见

`wctype()`

---

## `wctype()`

`iswctype()` 的辅助函数

#### 概要

```c
#include <wctype.h>

wctype_t wctype(const char *property);
```

#### 说明

此函数为给定的 `property` 返回一个不透明的值，旨在作为第二个参数传递给 `iswctype()`。

返回值的类型为 `wctype_t`。

在所有区域设置中都有效的属性有：

```c
"alnum"  "alpha"  "blank"  "cntrl"
"digit"  "graph"  "lower"  "print"
"punct"  "space"  "upper"  "xdigit"
```

其他属性可能会根据当前区域设置的 `LC_CTYPE` 类别来定义。

有关更多用法详情，请参阅 `iswctype()` 参考页面。

#### 返回值

返回与给定 `property` 关联的 `wctype_t` 值。

如果为 `property` 传入了无效值，则返回 `0`。

#### 示例

在编译时不知道字符分类的情况下，测试给定的字符分类：

```c
#include <stdio.h> // 用于 fflush(stdout)
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    wchar_t c;      // 保存单个宽字符（用于测试）
    char desc[128]; // 保存字符类

    // 从用户获取字符和分类
    wprintf(L"Enter a character and character class: ");
    fflush(stdout);
    wscanf(L"%lc %s", &c, desc);

    // 根据给定的类计算类型
    wctype_t t = wctype(desc);

    if (t == 0)
        // 如果类型为 0，则表示是未知的类
        wprintf(L"Unknown character class: \"%s\"\n", desc);
    else {
        // 否则，让我们测试该字符并查看它是否属于该分类
        if (iswctype(c, t))
            wprintf(L"Yes! '%lc' is %s!\n", c, desc);
        else
            wprintf(L"Nope! '%lc' is not %s.\n", c, desc);
    }
}
```

输出：

```
Enter a character and character class: 5 digit
Yes! '5' is digit!

Enter a character and character class: b digit
Nope! 'b' is not digit.

Enter a character and character class: x alnum
Yes! 'x' is alnum!
```

#### 另见

`iswctype()`

---

## `towlower()`

将大写宽字符转换为小写

#### 概要

```c
#include <wctype.h>

wint_t towlower(wint_t wc);
```

#### 说明

如果该字符是大写字母（即 `iswupper(c)` 为真），此函数将返回对应的小写字母。

不同的区域设置可能有不同的大小写字母。

#### 返回值

如果字母 `wc` 是大写字母，将根据当前区域设置返回该字母的小写版本。

如果该字母不是大写字母，则原样返回 `wc`。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 修改这个字符
    //                v
    wprintf(L"%lc\n", towlower(L'B')); // b（已转为小写！）
    wprintf(L"%lc\n", towlower(L'e')); // e（未改变）
    wprintf(L"%lc\n", towlower(L'!')); // !（未改变）
}
```

#### 另见

`tolower()`、`towupper()`、`iswlower()`、`iswupper()`

---

## `towupper()`

将小写宽字符转换为大写

#### 概要

```c
#include <wctype.h>

wint_t towupper(wint_t wc);
```

#### 说明

如果该字符是小写字母（即 `iswlower(c)` 为真），此函数将返回对应的大写字母。

不同的区域设置可能有不同的大小写字母。

#### 返回值

如果字母 `wc` 是小写字母，将根据当前区域设置返回该字母的大写版本。

如果该字母不是小写字母，则原样返回 `wc`。

#### 示例

```c
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    // 修改这个字符
    //                v
    wprintf(L"%lc\n", towupper(L'B')); // B（未改变）
    wprintf(L"%lc\n", towupper(L'e')); // E（已转为大写！）
    wprintf(L"%lc\n", towupper(L'!')); // !（未改变）
}
```

#### 另见

`toupper()`、`towlower()`、`iswlower()`、`iswupper()`

---

## `towctrans()`

将宽字符转换为大写或小写

#### 概要

```c
#include <wctype.h>

wint_t towctrans(wint_t wc, wctrans_t desc);
```

#### 说明

这是字符转换函数中的瑞士军刀；它把其他所有转换函数都集于一身。我说“其他所有”，其实指的就是 `towupper()` 和 `towlower()`，因为总共也就这两个。

你可以像这样调用它：

```c
if (towctrans(c, wctrans("toupper"))) // 或者 "tolower"
```

它的行为就像你调用了：

```c
towupper(c);
```

区别在于你可以在运行时以字符串的形式指定想要进行的转换类型，这可能会很方便。

`towctrans()` 依赖 `wctrans()` 调用的返回值来完成它的工作。

| `towctrans()` 调用 | 硬编码等效写法 |
| --- | --- |
| `towctrans(c, wctrans("toupper"))` | `towupper(c)` |
| `towctrans(c, wctrans("tolower"))` | `towlower(c)` |

有关该辅助函数如何工作的详情，请参阅 `wctrans()` 文档。

#### 返回值

返回经过 `towupper()` 或 `towlower()` 处理后的字符 `wc`，具体取决于 `desc` 的值。

如果该字符已经匹配该分类，则原样返回。

#### 示例

```c
#include <stdio.h> // 用于 fflush(stdout)
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    wchar_t c;      // 保存单个宽字符（用于测试）
    char desc[128]; // 保存转换类型

    // 从用户获取字符和转换类型
    wprintf(L"Enter a character and conversion type: ");
    fflush(stdout);
    wscanf(L"%lc %s", &c, desc);

    // 根据给定的转换类型计算类型值
    wctrans_t t = wctrans(desc);

    if (t == 0)
        // 如果类型为 0，则表示是未知的转换类型
        wprintf(L"Unknown conversion: \"%s\"\n", desc);
    else {
        // 否则，让我们执行转换
        wint_t result = towctrans(c, t);
        wprintf(L"'%lc' -> %s -> '%lc'\n", c, desc, result);
    }
}
```

在我的系统上的输出：

```
Enter a character and conversion type: b toupper
'b' -> toupper -> 'B'

Enter a character and conversion type: B toupper
'B' -> toupper -> 'B'

Enter a character and conversion type: B tolower
'B' -> tolower -> 'b'

Enter a character and conversion type: ! toupper
'!' -> toupper -> '!'
```

#### 另见

`wctrans()`、`towupper()`、`towlower()`

---

## `wctrans()`

`towctrans()` 的辅助函数

#### 概要

```c
#include <wctype.h>

wctrans_t wctrans(const char *property);
```

#### 说明

这是一个辅助函数，用于生成传递给 `towctrans()` 的第二个参数。

你可以为 `property` 传入以下两种值之一：

- `toupper` 使 `towctrans()` 的行为像 `towupper()`
- `tolower` 使 `towctrans()` 的行为像 `towlower()`

#### 返回值

成功时，返回一个可用作 `towctrans()` 的 `desc` 参数的值。

否则，如果无法识别 `property`，则返回 `0`。

#### 示例

```c
#include <stdio.h> // 用于 fflush(stdout)
#include <wchar.h>
#include <wctype.h>

int main(void)
{
    wchar_t c;      // 保存单个宽字符（用于测试）
    char desc[128]; // 保存转换类型

    // 从用户获取字符和转换类型
    wprintf(L"Enter a character and conversion type: ");
    fflush(stdout);
    wscanf(L"%lc %s", &c, desc);

    // 根据给定的转换类型计算类型值
    wctrans_t t = wctrans(desc);

    if (t == 0)
        // 如果类型为 0，则表示是未知的转换类型
        wprintf(L"Unknown conversion: \"%s\"\n", desc);
    else {
        // 否则，让我们执行转换
        wint_t result = towctrans(c, t);
        wprintf(L"'%lc' -> %s -> '%lc'\n", c, desc, result);
    }
}
```

在我的系统上的输出：

```
Enter a character and conversion type: b toupper
'b' -> toupper -> 'B'

Enter a character and conversion type: B toupper
'B' -> toupper -> 'B'

Enter a character and conversion type: B tolower
'B' -> tolower -> 'b'

Enter a character and conversion type: ! toupper
'!' -> toupper -> '!'
```

#### 另见

`towctrans()`

## 脚注

[^1]: <https://beej.us/guide/bgc/>
[^2]: <https://en.wikipedia.org/wiki/ANSI_C>
[^3]: <https://en.wikipedia.org/wiki/POSIX>
[^4]: <https://visualstudio.microsoft.com/vs/community/>
[^5]: <https://docs.microsoft.com/en-us/windows/wsl/install-win10>
[^6]: <https://developer.apple.com/xcode/>
[^7]: <https://beej.us/guide/bgclr/>
[^8]: <https://en.cppreference.com/>
[^9]: <https://groups.google.com/g/comp.lang.c>
[^10]: <https://www.reddit.com/r/C_Programming/>
[^11]: 这并不会改变 `x` 在其他上下文中的类型——它只对当前表达式中的这一次使用生效。
[^12]: 注意，这种隐式返回仅适用于 `main()`，不适用于其他任何函数。
[^13]: <https://en.wikipedia.org/wiki/Complex_conjugate>
[^14]: <https://en.wikipedia.org/wiki/Riemann_sphere>
[^15]: 准确地说，标准只要求它是一个可修改的左值（modifiable lvalue），因此未必是真正的变量。不过你完全可以把它当成变量来用。
[^16]: <https://man.archlinux.org/man/errno.3.en>
[^17]: <https://docs.microsoft.com/en-us/cpp/c-runtime-library/errno-constants?view=msvc-160>
[^18]: <https://en.wikipedia.org/wiki/Subnormal_number>
[^19]: `unsigned char` 的最小值是 `0`。`unsigned short` 和 `unsigned long` 也是如此。事实上，任何无符号类型都是如此。
[^20]: <https://en.wikipedia.org/wiki/Two%27s_complement>
[^21]: 记住，`char` 只是一个字节大小的整数。
[^22]: 虽然系统通常将 `MATH_ERRNO` 定义为 `1`、将 `MATH_ERREXCEPT` 定义为 `2`，但最好始终使用它们的符号名。以防万一。
[^23]: <https://en.wikipedia.org/wiki/Denormal_number>
[^24]: 这是在我系统上的输出。不同系统上数值变为次正规数的临界点可能不同，或者有些系统根本不支持次正规值。
[^25]: <https://en.wikipedia.org/wiki/E_(mathematical_constant)>
[^26]: <https://en.wikipedia.org/wiki/Denormal_number>
[^27]: <https://en.wikipedia.org/wiki/Pythagorean_theorem>
[^28]: <https://en.wikipedia.org/wiki/Error_function>
[^29]: <https://en.wikipedia.org/wiki/Error_function>
[^30]: <https://en.wikipedia.org/wiki/Gamma_function>
[^31]: <https://en.wikipedia.org/wiki/Gamma_function>
[^32]: <https://en.cppreference.com/w/c/numeric/math/remquo>
[^33]: <https://en.cppreference.com/w/c/numeric/math/remquo>
[^34]: 静默 NaN 是指不会引发任何异常的 NaN。
[^35]: <https://man.archlinux.org/man/sigaction.2.en>
[^36]: 就像 Unix 的 `kill` 命令发出的那样。
[^37]: <https://en.wikipedia.org/wiki/Data_structure_alignment>
[^38]: 也许这取决于运行时环境，在编译期无法确定。
[^39]: <https://en.cppreference.com/w/cpp/atomic/ATOMIC_VAR_INIT>
[^40]: <http://www.open-std.org/jtc1/sc22/wg21/docs/papers/2018/p1138r0.pdf>
[^41]: 这段代码的效果基本相同，但显然并不是原子的。
[^42]: 标准规范指出：“这种虚假失败使得比较并交换能够在更广泛的机器上实现，例如加载链接/条件存储（load-locked store-conditional）架构的机器。”并补充道：“当比较并交换位于循环中时，弱版本在某些平台上能带来更好的性能。如果弱版本需要循环而强版本不需要，则优先选用强版本。”
[^43]: 除非你清楚自己在做什么，否则不要使用这种写法——改用线程互斥锁功能吧。它能让被阻塞的线程休眠，而不会白白耗尽 CPU。
[^44]: 除非你清楚自己在做什么，否则不要使用这种写法——改用线程互斥锁功能吧。它能让被阻塞的线程休眠，而不会白白耗尽 CPU。
[^45]: <https://en.wikipedia.org/wiki/Data_structure_alignment>
[^46]: <https://man.archlinux.org/man/unlinkat.2.en#DESCRIPTION>
[^47]: <https://man.archlinux.org/man/mkstemp.3.en>
[^48]: <https://nee.lv/2021/02/28/How-I-cut-GTA-Online-loading-times-by-70/>
[^49]: <https://stackoverflow.com/questions/17017331/c99-vscanf-for-dummies/17018046#17018046>
[^50]: <http://man.cat-v.org/unix-1st/3/atof>
[^51]: <http://man.cat-v.org/unix-1st/3/atoi>
[^52]: <https://en.wikipedia.org/wiki/Radix>
[^53]: <https://stackoverflow.com/questions/10984974/why-do-people-say-there-is-modulo-bias-when-using-a-random-number-generator>
[^54]: <https://mumble.net/~campbell/2014/04/28/uniform-random-float>
[^55]: <https://www.gnu.org/software/gsl/doc/html/rng.html>
[^56]: 《我的世界》（Minecraft）爱好者可能记得，在生成新世界时，系统会提供一个输入随机数种子的选项。那单个数值就被用来生成整个随机世界。如果你的朋友用和你相同的种子创建世界，他们得到的世界就会和你的一模一样。
[^57]: <https://en.wikipedia.org/wiki/Unix_time>
[^58]: C 标准规范并没有确切规定 `time(NULL)` 会返回什么，但 POSIX 规范规定了！而且几乎所有实现都严格返回这个值：自纪元以来的秒数。
[^59]: <https://en.wikipedia.org/wiki/Data_structure_alignment>
[^60]: “试着想象一下，你所知的一切生命瞬间停止，你体内的每一个分子都以光速爆炸。”——埃贡·斯宾格勒（Egon Spengler）
[^61]: <https://en.wikipedia.org/wiki/Core_dump>
[^62]: `quick_exit()` 与 `exit()` 的区别在于，打开的文件可能不会被刷新，临时文件也可能不会被删除。
[^63]: “原地”（in-place）的意思是结果直接存放在原数组中，不会分配新数组。
[^64]: 它始终返回转换后字符串占用的字节数，但在此情况下因为 `s1` 是 `NULL`，它实际上并不会写入转换后的字符串。
[^65]: 由于存在虚假唤醒（spurious wakeups），你本来就应该这么做。
[^66]: 好吧，至少能同时做和空闲 CPU 核心数一样多的事情。你的操作系统会尽可能合理地调度它们。
[^67]: 例如，某个析构函数又导致更多变量被设置了。
[^68]: 类 Unix 系统有一个 `sleep()` 系统调用，可以休眠整数秒。但 `thrd_sleep()` 可能更具可移植性，而且还提供亚秒级精度！
[^69]: 当你说 GMT 时，除非你特指该时区而非时间本身，否则你大概率想表达的是“UTC”。
[^70]: 标准规范里其实并没有说“clock ticks”，但我……就这么叫了。
[^71]: 除非你是在 POSIX 系统上，那里明确规定 `time_t` 是一个整数，这种情况下确实可以直接相减。但为了获得最佳可移植性，你仍然应该使用 `difftime()`。
[^72]: <https://man.archlinux.org/man/timegm.3.en>
[^73]: <https://docs.microsoft.com/en-us/cpp/c-runtime-library/reference/mkgmtime-mkgmtime32-mkgmtime64?view=msvc-160>
[^74]: <https://man.archlinux.org/man/timegm.3.en>
[^75]: <https://docs.microsoft.com/en-us/cpp/c-runtime-library/reference/mkgmtime-mkgmtime32-mkgmtime64?view=msvc-160>
[^76]: <https://en.wikipedia.org/wiki/Unix_time>
[^77]: <https://en.wikipedia.org/wiki/ISO_week_date>
[^78]: <https://en.wikipedia.org/wiki/Symbols_for_Legacy_Computing>
[^79]: <https://stackoverflow.com/questions/17017331/c99-vscanf-for-dummies/17018046#17018046>
[^80]: 这是一个变量，而非宏，因此如果你用它来定义数组，得到的将是一个变长数组。
