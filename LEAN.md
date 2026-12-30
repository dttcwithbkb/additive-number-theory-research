# Lean 4 / Mathlib 独立复核路线

[实际源码](formal/Segments.lean) 使用命名空间 **SegmentVolume**，已在 Lean 4.37.1、Mathlib 提交 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf 上检查。[脚本](code/check_lean.sh) 和 [公理依赖输出](logs/lean.txt) 可复现。六条已证明引理的依赖仅列出 propext、Classical.choice、Quot.sound。文件没有 sorry、admit 或自设公理。

**覆盖边界。** ConjectureTwo 和 WidthBound 是两个 Prop 定义。代码证明了 WidthBound → ConjectureTwo。最重要的未形式化目标是构造 WidthBound 的无条件证明。使用这个条件归约本身绝不意味着主定理已通过 Lean。下表和依赖图中的其余节点是给独立实现者的设计说明。

## 已编码的定义

- **DimOne A** 要求有限整数集至少两个点，并且对每个 $d\ge2$，每个二阶同构像 $g(A)\subset\mathbb Z^d$ 都满足一个实非零线性泛函为常数的方程。含至少两点保证恒等嵌入张成一维，故这与 FSS 的最大维数定义一致。函数在全体整数上定义，仅在 $A$ 上施加同构条件。限制和任意延拓不改变它。
- **Segments A s** 给出按序、非空、相邻段间有缺失整数的闭区间分解。要求任意 $i<j$ 都有 $h_i+1<l_j$，由相邻分隔和传递性可得。每段都极大，最少分解的任意两段不能相邻，否则可合并。任一最少分解排序后给出一个此类型的值。这个与自然语言的对应目前以数学论证给出。
- **VolumeLE A N** 用存在一个二阶整数同构实现、其每个有序差加一至多为 $N$ 表达。有限非空时某个有序差即为直径，整数实现非空且体积取自然数最小值。该谓词足以表达原题上界。**ConjectureTwo** 对所有 $A,s$ 使用 $s<|A|$，并将段数与基数先转为整数再作差。指数 $s-1$ 为自然数，$s=0$ 不会满足非空集的区间覆盖条件。
- **WidthBound** 明列每对 $a,b\in A$ 的上界 $a-b\le2^{s-1}\sum_i(h_i-l_i)$。证明时可直接把 $e_a-e_b$ 当作特殊行，无需在 Lean 中挑选最大和最小点。即使 $a=b$ 末行也合法。取等分类才需要真正端点。

## 已核验的六个节点

| 源文件名下的定理 | 输入与输出 |
|---|---|
| graph_iso | 二阶整数同态 $f$ 给出 $x\mapsto(x,f(x))$ 到图像的二阶同构。 |
| constant_of_pair | DimOne 下，同态在两个不同点同值就全体同值。用平面超平面方程，消掉第一坐标系数。 |
| compressed_constant | $p:A\to\mathrm{Fin}\ s$ 满射，$s<|A|$。若 $z\circ p$ 是二阶整数同态，则 $z$ 常值。抽屉原理给出同纤维的一对点。 |
| width_sum | Segments 的分隔性给出区间两两不交，由基数求和证明 $\sum_i(h_i-l_i)=|A|-s$。 |
| volumeLE_of_diameter | 任意有序差均至多 $D$ 时，恒等实现给 VolumeLE A $(D+1)$。 |
| conjectureTwo_of_widthBound | 以 WidthBound 为显式参数，使用前两项数值归约得到 ConjectureTwo。 |

## 原界依赖图

实线表示证明所需依赖，虚线是可选的交叉估计。方括号中标有“已验”的节点已进入 Lean。其余节点有[纸笔证明](RESULT.md)。

~~~mermaid
flowchart TD
  G["graph_iso 已验"] --> H["constant_of_pair 已验"]
  H --> I["compressed_constant 已验"]
  I --> R["R1 有理核与独立行"]
  P["P1 分段给出满射及示性列"] --> R
  R --> D["D1 直径与整数子式"]
  P --> T["T1 阈值分解"]
  D --> T
  D --> S["S1 切一块后的列变换"]
  E["E1 约化边行方阵的行列式"] --> E2["E2 每行分解为两边"]
  E2 --> S
  S --> W["WidthBound 待验"]
  T --> W
  D -.-> C["可选单圈估计"]
  C -.-> W
  W --> Q["ConjectureTwo 待验"]
  A["width_sum 已验"] --> B["条件归约 已验"]
  V["volumeLE_of_diameter 已验"] --> B
  B --> Q
~~~

### 各未完成节点的精确定义建议

1. **P1**　给定 Segments，从 cover 在每点取唯一的区间编号，满射见各区间左端。先由非空推出 $s=n+1$，在 $A$ 外把 $p$ 取为 0。以 $A$ 的元素子类型为点索引，以满足 $a+b=c+d$ 的四元组子类型为关系索引。定义 $u_j(x)=[p(x)=j]$，$r(y)=y(a)+y(b)-y(c)-y(d)$。四元组不能用普通点集合表示，否则会丢失重复次数。
2. **R1**　删去标签 0，取矩阵 $T_{r,i}=r(u_{i+1})$，列指标 $\mathrm{Fin}\ n$。若 $Tz=0$ 且 $z$ 为有理向量，乘所有分母的积并在首坐标补零。用 isAddFreimanHom_two 和 compressed_constant，推出每项为零。由乘列映射单射得列独立，行张成整个 $\mathbb Q^n$，取一个行基。对这些实际四元组构成的整方阵 $B$，把行列式映至 $\mathbb Q$ 得非零，故 $1\le|\det B|$。不要求整环上的行空间饱和。空指标时单独用空行列式。
3. **D1**　按 $\mathrm{Fin}\ n\oplus\mathrm{Unit}$ 排行列，令 $H$ 末行为特殊点差，其他行为行基四元组。固定前 $n$ 列 $C_i=Hu_{i+1}$，定义 $D(y)=\det[C,Hy]$。证明它关于 $y$ 加性、整齐次，消去各 $u_j$。省略的首块用 $\sum u_j=1$ 处理。$y=x$ 为整坐标时右上角为零，分块行列式给 $D(x)=\det B\,(a-b)$。
4. **T1**　阈值指标可直接取 $\mathrm{Ioc}\ l_i\ h_i$，令 $v_{it}(x)=[p(x)=i\ \wedge\ t\le x]$。对固定点只需求 $\mathrm{Ioc}\ l_i\ x$ 的整数基数。得到 $D(x)=\sum_{i,t}D(v_{it})$。注意此处 $t$ 是实际阈值，中文证明用相对阈值，两者相差 $l_i$。
5. **E1**　证明任意整方阵若每行至多一个 $+1$ 与一个 $-1$，其余为零，则行列式绝对值至多一。沿只有一个非零元的行归纳，子矩阵用删去坐标的嵌入。全为双非零行时常数列在核内，需先排除空维。**E2** 用有限集合归纳计数尚未拆解的行，每拆一行用三角不等式把预算乘二。末行不拆。
6. **S1**　对 $i\ne0$ 将对应列减掉末列，$i=0$ 无需列操作。为每个点给出删一列后标签向量，它要么为 0，要么是一个单位列。点差在这些坐标上变成 E1 的行，四元组变成两条这样的行。无需给所有细分块重新排序。得 $|D(v_{it})|\le 2^n$。累加 T1 并用 D1 即得 WidthBound。
7. **可选支线**　先在 D1 把整行拆成两条边，需使用允许自环及重边的图，每个边实例有两个原点索引。连通时生成树外只有一条边，沿圈消元后各块只贡献一次同块点差。可绕开 T1、E1、E2、S1，详见论文附录。

本地核过的接口包括 Matrix.mulVec_injective_iff、Matrix.det_fromBlocks_zero₁₂、Matrix.det_updateCol_add、Matrix.det_updateCol_add_smul_self、Matrix.det_updateRow_add、Matrix.det_succ_row、Matrix.mul_adjugate。库中有 IsTotallyUnimodular 的定义，仍需为本项目的边行证明具体判据。接口名列出供定位，以上未完成节点没有声称编译通过。

## 附加结果的依赖

~~~mermaid
flowchart TD
  D["D1"] --> F["F 余子式与逐出现权重"]
  F --> K["K 形式拆标签"]
  E["E2"] --> K
  E --> T["满界迫使任意配对都成树"]
  P["平行族引理"] --> M["奇偶性和收缩给中点次序"]
  T --> M
  M --> U["原中心计数和满系数唯一性"]
  K --> U
  U --> B["定理 7"]
  B --> J["一个正宽度段和单位子式"]
  J --> N["伴随矩阵和中点次序排除零权"]
  M --> N
  N --> Y["实际端点及必要性"]
  Z["逐步中点和区间仿射延拓"] --> X["充分性及体积等号"]
  X --> A["定理 8 和推论 9"]
  Y --> A
~~~

K 的标签分派以出现位置为定义域，不能要求它来自点的函数。平行族引理可在 $\mathbb F_2$ 上处理，N 则必须在整数上，利用 $B\operatorname{adj}(B)=(\det B)I$。充分性要补齐一般一维同构的体积下界。只证冻结命题时完全可以跳过这一整支。两个 Python 枚举器在所有依赖图之外。
