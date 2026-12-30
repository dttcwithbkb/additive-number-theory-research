# 复现说明

## 有限反例搜索

在仓库根目录使用 Python 3.9 或更新版本的标准库。本次用 Python 3.12.14。可运行以下命令，第二条应无输出。

~~~sh
mkdir -p cache
python3 code/check.py > cache/check-again.txt
diff -u logs/check.txt cache/check-again.txt
~~~

[代码](code/check.py) 的所有比较均为精确整数比较，不使用随机数。出现不符即抛异常并打印示例。输出基准见 [logs/check.txt](logs/check.txt)。这些是有限核验。正文的数学证明完全不使用程序、输出或计算机证书。

**从集合直接判定维数。** 枚举无序下标对 $i\le j$，允许重复。按 $a_i+a_j$ 分组。对每组将其余每个向量 $e_i+e_j$ 减去组内第一个向量。任意两向量之差都是两个此类差的差，故张成空间和全关系矩阵相同。按主元列递增消元，把当前行乘以已有行的非零主元再减去相应倍数的已有行，保存新行时除去条目公因数。这些操作保持有理行空间，存下的主元列各异，故行数就是秩。只按秩等于 $k-2$ 来判定一维，依据见 [RESULT](RESULT.md)。不使用段交叠判据、行列式上界或中点生成性质来预筛维数。

**三类搜索。**

1. 固定最小值 0，在 $[1,16]$ 选非空子集。共 65,535 个，48,446 个一维，其中有相邻两点的 48,255 个满足原假设。直接找连续段，检查加强界及原界。独立地对 $2^{s-1}L\le16$ 的所有正整数 $s,L$，从两个端点逐轮枚举所有可插入的整数中点，给每一对相邻整数作标记，按分类定理补段并过滤。两边以排序后的坐标元组作集合比较，完全相同，共 64 个取等集，包括单段。反射所得不同集合分开计，生成顺序不同的同一个集合只计一次。
2. 对最小值为 0、最大值至多 8 的全部至少两点的一维集，逐点把新点放进已有块之一或新建一块，最后排除全为单点的划分。块按首个出现点排序，删掉最后一点可唯一还原上一步。因此每个无标号划分访问一次，允许块交错。121 个集合共 89,055 种划分，180 种紧达加强界。这里没有把原猜想的等号分类外推到一般划分的加强界上。
3. 对下列 $(s,L)$ 固定直径 $2^{s-1}L$。枚举和为 $L$ 的 $s$ 个非负段宽、和为 $(2^{s-1}-1)L$ 的 $s-1$ 个至少为 2 的段间点距。每个候选集合与这样两列整数一一对应。对每个集合算全关系秩，把筛得的所有一维集合与中点生成集合逐集比较。此项只搜索等号边界。

| $s$ | $L$ | 直径 | 候选数 | 取等数 |
|---:|---:|---:|---:|---:|
|2|4|8|5|2|
|3|3|12|60|4|
|4|1|8|12|2|
|4|2|16|450|10|
|4|3|24|2720|10|
|5|1|16|600|10|
|5|2|32|34500|30|
|6|1|32|75900|44|

这些搜索范围互有重叠，不相加。理论上任何一个差异都可能指出程序或数学论证的错误，有限范围内吻合本身无法确立全称命题。

## 英文稿

运行 `sh code/build.sh`。需要带有 amsmath、amsthm、lmodern、geometry、microtype、hyperref 等常规宏包的 pdfLaTeX。脚本在 cache/build 中编译两次并检查日志，输出 [paper/segments.pdf](paper/segments.pdf)。LaTeX 源文件自含参考文献。跨系统的字体和宏包版本可影响 PDF 的字节内容。

## 冻结与来源

~~~sh
git log --reverse --format='%h %ai %s'
git diff c4bb4d0 HEAD -- CANDIDATES.md SOURCES.md TARGET.md
git show c4bb4d0:TARGET.md
~~~

首批来源识别信息与检索记录见 [SOURCES](SOURCES.md)。后续检索见 [ORIGINALITY](ORIGINALITY.md)。外部全文只在本地缓存，克隆仓库无需下载它们也可运行检查或编译论文。

## 单独检验论文引理 6

~~~sh
mkdir -p cache
python3 code/check_rigidity.py > cache/check-rigidity-again.txt
diff -u logs/check_rigidity.txt cache/check-rigidity-again.txt
~~~

[独立脚本](code/check_rigidity.py) 不从整数集抽取关系，直接检验引理 6 的矩阵假设。取 $1\le n\le4$，即 $3$ 至 $6$ 个标签。末行端点相同则行列式为零，其他情形按重命名固定为 $0\to1$。各列向量之和为零，所以删任一列所得行列式只差符号。事实上用其余列的负和替换被保留的某一列时，交替多线性仅留下被删列的那一项。删标签 0 后沿末行展开，只需算前 $n$ 行去掉列 0、1 后的方阵。

每行遍历允许重复的两个无序标签对之差，只保留含奇数项的行。矩阵假设和结论都允许行变号和重排，相差符号的行若同时出现则行列式为零，故可只取互异行型的组合。用整数子式展开算行列式，阶数为 3、4 时按前两行作 Laplace 展开。对所有绝对值达到 $2^n$ 的矩阵，按定义尝试全部行排列，检查能否从标签 0、1 逐步取两个已知不同标签的中点引入新标签。没有调用平行族引理或收缩算法。引理只对矩阵的条目作结论，达到中点形状的行没有正负抵消，所以不同形式出现方式也不影响检查。

[结果](logs/check_rigidity.txt) 共 8,241,021 个代表矩阵，其中 1,657 个满界，全部通过。这里没有按所有剩余标签置换去重，数字只描述本程序枚举的范围。这也是有限检验。

## Lean 4 局部验证

在本机可运行

~~~sh
sh code/check_lean.sh > cache/lean-again.txt
diff -u logs/lean.txt cache/lean-again.txt
~~~

如首次执行，先用前文的 mkdir 命令建立 cache。脚本直接调用本机 /workspace/math-env 中的 Lean 4.37.1 和编译好的 Mathlib。其他机器可在相同版本的 Mathlib 环境中用 lake env lean 加上 formal/Segments.lean 的绝对路径，或设置 LEAN_BIN 为 lean 可执行文件且 LEAN_PATH 指向已构建的依赖，再运行脚本。脚本先单独检查源文件，再给临时副本附加六个公理依赖查询。版本、定理名和实际依赖见 [日志](logs/lean.txt)，覆盖边界见 [依赖图](LEAN.md)。它不声称检查了全篇论文。

## 离线历史

交付 ZIP 的 project6 目录另附 project6.bundle，保存本项目 main 分支及祖先提交。解压后，在该目录执行以下命令可在新的子目录恢复 Git 历史。只阅读材料无需克隆。仓库本身不跟踪压缩包、bundle 或第三方全文。

~~~sh
git clone -b main project6.bundle project6-history
git -C project6-history fsck --full
git -C project6-history log --oneline --reverse
~~~
