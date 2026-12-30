---
name: Compact sets containing the extra point
status: lean
lean: TopologyByExample.ScaleEscape.compact_iff
---
## Statement

A set $C$ containing $p$ is compact if and only if there exists
$g\in\mathbb N^{\mathbb N}$ such that $f_\alpha(n)\leq g(n)$ for every
ordinal $\alpha\in C$ and every $n\in\mathbb N$.

## Proof

*Necessity.* Suppose $C$ is compact. Fix $n$. For each value attained by $f_\alpha(n)$
with $\alpha\in C$, choose one such $\alpha$. Let $S$ consist of these
representatives.

The set $S$ is closed in the space. Indeed, for every $D\subseteq S$,
the set $\{f_\alpha:\alpha\in D\}$ is closed in Baire space. Given any
$h$ outside it, the open cylinder fixing coordinate $n$ to $h(n)$ meets
it in at most one point. Removing that point if present leaves an open
neighbourhood of $h$ disjoint from the set.

Thus $S$ is closed and discrete in the compact set $C$, so it is
[finite](../../../theorems/discrete-compact-implies-finite.md).
Taking $g(n)$ to bound the finitely many values at each $n$ gives the
required function.

*Sufficiency.* Suppose $g$ is such a bound. The box
$\prod_n\{0,\ldots,g(n)\}$ is [compact](../../../theorems/tychonoff.md). In the
[K-analytic presentation](../k-analytic.md), the
[union of the values over this box](../../../theorems/k-analytic-compact-unions.md)
is therefore compact. It contains $C$, and $C$ is closed since all
points outside it are isolated. Hence $C$ is compact. $\blacksquare$
