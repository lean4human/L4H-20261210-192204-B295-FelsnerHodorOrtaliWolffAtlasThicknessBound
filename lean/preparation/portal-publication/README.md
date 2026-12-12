# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can order dimension bound atlas thickness? (Felsner–Hodor–Ortali–Wolff, §6(2))

## Original statement

    Is there a function $F\colon\mathbb{N}\to\mathbb{N}$ such that every finite poset $P$ satisfies
    \[
    \operatorname{at}(P)\le F(\dim(P))?
    \]

## Source or original work

    Stefan Felsner, Jędrzej Hodor, Giacomo Ortali, and Alexander Wolff, Navigating Posets with Few Maps, arXiv:2605.20877v3 (4 November 2026), DOI 10.48550/arXiv.2605.20877. §6, item 2, p. 12. §1, pp. 2–3, defines the two parameters.

## Definitions and assumptions

    The order dimension $\dim(P)$ is the minimum size of a family of linear extensions whose intersection is the order of $P$. A plane map is an injection $\mu\colon P\to\mathbb{R}^2$. An element $x$ is tight on $\mu$ if for every $y\in P$,
    \[
    x\le_P y\quad\Longleftrightarrow\quad
    \mu_1(x)\le\mu_1(y)\ \text{and}\ \mu_2(x)\le\mu_2(y).
    \]
    An atlas is a family of plane maps in which each element is tight on at least one map. The atlas thickness $\operatorname{at}(P)$ is the least size of such a family.
    
    The Lean target uses the equivalent bound $\operatorname{at}(P)\le F(d)$ whenever $\dim(P)\le d$. From a bound at the exact dimension, one obtains a bound of this form by taking the maximum over dimensions up to $d$. Lean expresses $\dim(P)\le d$ by an injective representation in the product of $d$ copies of a linear order, which gives the order on $P$ by coordinatewise comparison. For finite $P$, the values of each coordinate can be replaced by their ranks. The product representation is injective as a whole, so its induced relation is a partial order. Every finite poset can be represented on a finite carrier in Type, and any rank representation induces an order of dimension at most $d$. Repetition of identical ranks or maps does not affect the existence of a bound.

## Source attribution

Authors: Stefan Felsner, Jędrzej Hodor, Giacomo Ortali, Alexander Wolff

Location: §6, item 2, printed and PDF p. 12, from “However, we did not find a family of posets with constant dimension and unbounded atlas thickness” through “functionally equivalent or not.”

Theorem 1 of the source gives the dimension bound in terms of atlas thickness. The fixed dossier records Fishburn’s 1990 partition-thickness result from its abstract, giving the qualitative obstruction at dimension three because the tight elements of a chart induce a poset of dimension at most two. The full Fishburn article remains unverified in that dossier. The fixed TrureTuring declaration gives unbounded atlas thickness on an explicit family of finite posets of dimension exactly three.

Previous manuscript commit: `4b43285bfc807a2379ebeb28f6e022d42920093f`

## 中文题面

是否存在函数 $F\colon\mathbb{N}\to\mathbb{N}$，使每个有限偏序集 $P$ 都满足
\[
\operatorname{at}(P)\le F(\dim(P))?
\]

## 中文假设

阶维数 $\dim(P)$ 是交集恰为 $P$ 的偏序关系的线性扩张族的最小大小。平面图是单射 $\mu\colon P\to\mathbb{R}^2$。如果对所有 $y\in P$ 都有
\[
x\le_P y\quad\Longleftrightarrow\quad
\mu_1(x)\le\mu_1(y)\ \text{且}\ \mu_2(x)\le\mu_2(y),
\]
就称元素 $x$ 在 $\mu$ 上是紧的。图册是一族平面图，其中每个元素都至少在一张图上是紧的。图册厚度 $\operatorname{at}(P)$ 是此类图册所含图数的最小值。

Lean 目标采用等价的上界写法，即只要 $\dim(P)\le d$，就有 $\operatorname{at}(P)\le F(d)$。若已知按实际维数取值的上界函数，对不超过 $d$ 的各维数取上界的最大值即可。Lean 用单射将 $P$ 表示为同一线性序的 $d$ 重乘积的子偏序，通过逐坐标比较给出 $P$ 的序关系。由于 $P$ 有限，可以用各坐标取值的秩来代替原值。 此乘积表示整体为单射，因此诱导的关系是偏序。每个有限偏序集都可通过重标号表示为 Type 中的有限类型，任意此类秩表示诱导的偏序阶维数至多为 $d$。秩坐标或平面图重复不影响函数界的存在性。

## Mathematical value

The first theorem bounds order dimension by twice the atlas thickness. The question asks for a bound in the reverse direction and tests whether order dimension alone can control the number of plane maps needed to recover successor sets.

## 中文价值说明

原论文第一条定理给出上界，阶维数至多为图册厚度的两倍。本题问反方向是否也存在函数界，即仅凭阶维数能否控制恢复各元素后继集合所需的平面图数量。
