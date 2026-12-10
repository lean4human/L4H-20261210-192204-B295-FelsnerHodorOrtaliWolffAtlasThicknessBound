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
    
    The Lean target uses the equivalent bound $\operatorname{at}(P)\le F(d)$ whenever $\dim(P)\le d$. From a bound at the exact dimension, one obtains a bound of this form by taking the maximum over dimensions up to $d$. Lean expresses $\dim(P)\le d$ by an injective representation in the product of $d$ copies of a linear order, which gives the order on $P$ by coordinatewise comparison. For finite $P$, the values of each coordinate can be replaced by their ranks. The product representation is injective as a whole, so its induced relation is a partial order. Every finite poset can be represented on a finite carrier in Type, and any rank representation induces an order of dimension at most d. Repetition of identical ranks or maps does not affect the existence of a bound.
