# 项目 6　冻结目标

**唯一目标为 Freiman、Serra、Spiegel 猜想 2。** [原文 v1](https://arxiv.org/pdf/1808.08455v1) 第 5 页，式 (12)，定义见第 2 页及第 4 页式 (10)。arXiv 登记 2018-08-25。检索与选择见 [SOURCES](SOURCES.md) 及 [CANDIDATES](CANDIDATES.md)。

令 $A\subset\mathbb Z$ 为有限集。二阶 Freiman 同构是双射 $f$，满足
$$a+b=c+d\quad\Longleftrightarrow\quad f(a)+f(b)=f(c)+f(d)\qquad(a,b,c,d\in A).$$
允许重复。若与 $A$ 同构且仿射张成 $\mathbb R^d$ 的整格点集所能达到的最大 $d$ 是 1，称 $A$ 加法维数为 1。此时体积是同构整数实现的最小闭区间格点数，原文式 (4) 给出
$$\mathrm{vol}(A)=1+\frac{\max A-\min A}{\gcd\{a-\min A:a\in A\}}.$$

令 $s$ 是把原来的 $A$ 分解为两两不交的非空连续整数段 $[a,b]\cap\mathbb Z$ 的最小段数，允许单点。它等于极大连续段数。假定 $\dim A=1$ 且 $s\le |A|-1$。证明或严格反驳

$$\boxed{\mathrm{vol}(A)\le 2^{s-1}(|A|-s)+1.}$$

段按原整数坐标计，公差为一。假设保证有相邻元素，故最大公因数为 1。无关于倍增数、间距、可排序性或段长可比性的额外假设。允许 $s=1$。只解有界段数不构成解答。若发现前人已有完整解答，保留本目标并更正贡献归属。

本文件与筛选、检索文件在任何证明或反例搜索前独立提交。可运行 `git log --diff-filter=A --format=%H -- TARGET.md` 查冻结提交。
