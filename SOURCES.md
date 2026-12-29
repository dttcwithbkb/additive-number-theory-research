# 冻结前文献与开放状态核查

**日期与口径**　2026-12-29 UTC（东八区 12 月 30 日）。使用 Ben Green 的 [100 Open Problems](https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf)（正文脚注写 December 2025，主页标 Jan 2026），Bajnok [问题集](https://arxiv.org/abs/1705.07444)，[CANT 问题会](https://arxiv.org/abs/1406.3558)，作者论文、学位论文、期刊原文及新预印本。没有把旧清单中的状态当作实时结论。未尝试验证每份外部证明，有具体解决声明即从本次候选中保守排除。下文的「未见」均有检索范围限制。

## 可复核记录

- [主检索](logs/screen-search.jsonl)和[群论检索](logs/screen-groups.jsonl)分别保存 Sider Scholar 的 OpenAlex 和 Google Scholar 接口相关查询（method 区分接口），返回条数 n 和头部若干项的标识、标题及所给链接。n 是本次返回条数，不能解释为全库命中数。P4–P7 另设起始日期，依次为 2019、2019、2025、2025 年元旦，K5 从 2025 年起。cite1 是无关键词限定的引用过滤 cites=W2888475733。筛掉的无关题目、重复和探路查询未逐一保留。接口空结果不支持任何否定判断。
- [Hexagon 检索](logs/screen-hexagon.json)用 https://hexagonmath.org/search 的 q 与 per_page=100，保留解析的题名和编号，少数公式同时含页面不同渲染文字。用 Crossref 题名、作者查 DOI，用 DataCite 查 Zenodo 记录。用下载的 PDF 文本定位，再对关键公式查看页面图像，尤其是 FSS pp. 3,5、CSS p. 286、Hegyvári p. 198。部分 PDF 的文本层会丢括号或上标。
- [PDF 校验表](logs/sha256.tsv)列出相关本地文件简称、字节数、SHA-256。原论文版权归作者或出版方，未将其打包进仓库。原文链接见本页和[逐项报告](CANDIDATES.md)。校验值标识所看版本，不能认证作者、日期或数学正确性。
- 环境限制包括 OpenAlex 直连共享匿名限额用尽、部分 Sider 结果标题字段校验失败、Consensus 额度或限速、部分 Zenodo 页返回 403、Erdős Problems 直连被拒、conjectures.io 超时或 403、Elsevier 伸缩和集论文 DOI 跳转在重试后仍为 403。使用其他索引、原作者稿、期刊 PDF 与 DataCite 元数据替代。DataCite 搜索 additive volume + Freiman 超时，Freiman + Spiegel + conjecture 返回后端报错，另两项 convex sets + sumset 和 3k-4 + Freiman 返回 8、3 项，未见相关完整结论。未获得对 MathSciNet、zbMATH 或未公开论文的穷尽检索。

## 逐项复核

**A**　查 Hegyvári 和 consecutive sums、convex sequences、sumsets of convex sets、convex difference set、additive structure，结合 [原始扫描](https://link.springer.com/content/pdf/10.1007/BF01949064.pdf) 与 [Combinatorica 2026](https://link.springer.com/content/pdf/10.1007/s00493-026-00200-7.pdf)。核对 2011 及 2026 的幂次界。未见一般正差集达到 $n^{2-o(1)}$ 或固定幂次反例。

**B**　查 3k−4 / 3k-4、modulo a prime、rectification、Freiman small doubling。核对 [CSS](https://jtnb.centre-mersenne.org/item/10.5802/jtnb.1122.pdf) 原文和 [Grynkiewicz](https://arxiv.org/abs/2402.15028) 例 6。后者推翻的是包含额外边界的旧说法（例如 [2019 会议稿](https://www.iam.fmph.uniba.sk/amuc/ojs/index.php/amuc/article/download/1177/690) 猜想 1.2）。B 的第二分支已排除这个边界。B5 的几条 Zenodo 记录从题名看有限制。未见解决 CSS 全文命题者。

**C**　查 Bajnok、sum-free exponent、abelian groups、$(k,\ell)$-sum-free，复核问题集 pp. 331–332、[2008 预印本](https://arxiv.org/abs/0803.4486)、[循环群定理及非循环群讨论](https://arxiv.org/abs/1809.01767)、[紧群版本](https://arxiv.org/abs/1901.03233)、[有限向量空间稳定性](https://arxiv.org/abs/2512.22835)。循环群本身的公式和某些剩余类不处理任意指数的任意秩群。未见一般结论或反驳。

**D、E、F**　查 additive volume、few arithmetic progressions、Freiman + segments + doubling、dimension + diameter、Spiegel、3k−3、small doubling、rectification，并沿以下文献相互核对。

1. Freiman [2012](https://arxiv.org/abs/1204.5288)、[2014](https://arxiv.org/abs/1412.5082) 讨论极值计划。[Freiman–Serra 的链](https://arxiv.org/abs/1608.04916) 与 [FSS](https://arxiv.org/abs/1808.08455) 参数不同，采用后者。FSS 的 PDF 内还有 2021 年排版日期，本项目按 arXiv v1 首发计算。
2. [FSS v1](https://arxiv.org/pdf/1808.08455v1) 定义与猜想 1、2，段交叠矩阵及归纳 §2–3，三个段的结构 §4。旧的 $2^{k-2}+1$ 界见其 p. 5 对 Freiman 专著的引述。Konyagin–Lev，Combinatorics and linear algebra of Freiman’s isomorphism，Mathematika 47 (2000)，39–51 的秩公式按 FSS 定理 2.1 查阅。
3. Sider 引用检索 W2888475733 返回 [Spiegel 博士论文](https://upcommons.upc.edu/bitstream/2117/328203/1/TCSS1de1.pdf)。核对第 6 章尤其 6.2、6.5、6.7、6.11。也查阅 CSS 命题 2.3。可能有未合并记录与不列预印本的引用，不能从单一命中推断引用次数。
4. 排查 [Wooley 的压缩问题](https://arxiv.org/abs/2305.19968)、[van Hintum–Keevash 的局部结构](https://arxiv.org/abs/2304.01189)、[Jing–Mudgal](https://arxiv.org/abs/2604.25893) 和 [保留整 Freiman 群的小子集](https://hexagonmath.org/2612.10438)。这些工作的参数和结论与逐段最佳直径有差别。没有找到三条猜想的一般证明或反例。F 的直接后续研究较少，已有扎实的有限段数证明与作者明确指出的分类障碍，故计入候选。

## 重要排除记录

- Green 6 的切片密度有 [Keevash–Lim](https://arxiv.org/abs/2605.00816)。Green 24 即使在 [Korsky](https://arxiv.org/abs/2609.02308) 之后仍须查更新，[DataCite 摘要](https://api.datacite.org/dois/10.5281/zenodo.25136342) 已声称最优常数 $1/3$ 并提及形式化，未核验代码。
- Green 60 与 [Cilleruelo–Granville](https://arxiv.org/abs/math/0608109) 猜想 4、5。[Cushman–Glidewell](https://arxiv.org/abs/2612.27034) 的算术级数长度损失本身不足以解决；[Zheng](https://hexagonmath.org/2612.02350) 摘要已声称对任意平方数集证明能量上界，依赖外部 uniform Bombieri–Lang 声明。若成立，Cauchy–Schwarz 即给强和集界。这里不对该依赖真伪作裁断。
- 伸缩和集虽有 [Du–Cao–Sun](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v21i1p13/pdf)、[Kaur–Singh](https://doi.org/10.5802/crmath.537)、[Kour–Singh](https://doi.org/10.59277/mrar.2026.28.78.1.2.63) 的局部文献，[Balog–Shakan](https://doi.org/10.4064/aa164-2-5) 定理 2.2 之前已有充分大集合的锐界声明。不能仅凭后续特殊情形文章判为开放。
- 秩二 Property D 在 [Sury–Thangadurai](https://doi.org/10.1007/BF02829793) 猜想 3、[Gao–Geroldinger](https://math.colgate.edu/~integers/d8/d8.pdf) 及 [Schlage-Puchta](https://arxiv.org/abs/2509.02436) 后有 [Liu v2 推论 1.4](https://arxiv.org/abs/2612.07936)。高秩一般版本另有 [Wang–Zeng](https://arxiv.org/abs/2610.25271) 反驳。均不选。
