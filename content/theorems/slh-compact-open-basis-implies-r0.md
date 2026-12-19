---
name: Strongly locally homogeneous spaces with a compact open basis are R₀
kind: implication
hypotheses: [strongly-locally-homogeneous, compact-open-basis]
conclusion: r0
status: lean
lean: TopologyByExample.StrongLocalCones.r0_of_compactOpenBasis
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with a [basis of compact open sets](../properties/compact-open-basis.md)
is [$R_0$](../properties/r0.md).

## Proof

Suppose $R_0$ fails, so $x<z$ for some points in the specialisation
preorder, where $a\le b$ means $a\in\overline{\{b\}}$.
Take an open neighbourhood $U$ of $x$ on which homeomorphisms fixing
the complement act transitively. For any $u\in U$ a homeomorphism
taking $x$ to $u$ carries $z$ to a point strictly above $u$.

Choose a compact open $K$ with $x\in K\subseteq U$. Each $u\in K$
then has a [strict specialisation in $K$](slh-strict-specialisation.md).
This is impossible in a nonempty compact space. Indeed, every chain
of nonempty closed subsets of $K$ has nonempty intersection, so by
Zorn's lemma there is a minimal nonempty closed subset $F$. In $K$
every point of $F$ has closure $F$. None can have a strict specialisation
in $K$. $\blacksquare$
