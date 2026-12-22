---
name: Incompatible compactness and extent assertions for small normal spaces
kind: general
status: lean
lean: TopologyByExample.SmallNormalCompactness.not_smallNormalExtent
concerns:
  properties: [separable, first-countable, locally-compact, normal, t2, countably-compact, compact, countable-extent]
---
## Statement

Consider the [separable](../properties/separable.md) [first countable](../properties/first-countable.md) [locally compact](../properties/locally-compact.md) [normal](../properties/normal.md) [Hausdorff](../properties/t2.md) spaces of size at most $\aleph_1$. If every [countably compact](../properties/countably-compact.md) member of this class is [compact](../properties/compact.md), then some member of the class has an uncountable closed discrete subset.

## Proof

The [compactness hypothesis](small-normal-compactness.md) implies $\mathfrak t>\aleph_1$, so [Rothberger’s theorem](pseudo-intersection-and-tower-at-aleph-one.md) gives $\mathfrak p>\aleph_1$. By the [characterisation of countable extent](small-normal-extent.md), it suffices to produce an uncountable $Q$-set.

Fix $Q\subseteq 2^\omega$ of size $\aleph_1$. Given $S\subseteq Q$, enumerate the finite unions of basic cylinders of Cantor space as $(U_n)$, repeating each infinitely often. For each $x\in Q$ impose the requirement
$$
x\in U_n\quad\Longleftrightarrow\quad x\in S.
$$
Any finite group of requirements is met at infinitely many indices, since finitely many distinct points can be put in pairwise disjoint cylinders. The sets of acceptable indices therefore have the strong finite intersection property. There are fewer than $\mathfrak p$ of them. Enumerate an infinite [pseudo-intersection](../axioms/pseudo-intersection-number-continuum.md) in increasing order as $(n_k)$. Every requirement holds eventually, so
$$
S=Q\cap\bigcup_m\bigcap_{k\ge m}U_{n_k}.
$$
Each $U_n$ is clopen. Thus $S$ is a relative $F_\sigma$, as required. $\blacksquare$
