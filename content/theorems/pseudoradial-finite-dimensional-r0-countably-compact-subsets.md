---
name: Countably compact subsets of finite-dimensional pseudoradial $R_0$ spaces are sequentially compact
kind: general
concerns:
  properties: [pseudoradial, finite-dimensional, r0, countably-compact, sequentially-compact]
status: lean
lean: TopologyByExample.RadialMore.Pseudo.isSeqCompact_of_finiteDimensional
---
## Statement

Every [countably compact](../properties/countably-compact.md) subset of a
[finite-dimensional](../properties/finite-dimensional.md)
[pseudoradial](../properties/pseudoradial.md) [$R_0$](../properties/r0.md)
space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Suppose a sequence in a countably compact subset $K$ has no subsequence
converging to a point of $K$. For each $m$ there is a subsequence
converging simultaneously to $m$ points with pairwise disjoint closures.

For $m=0$ take the original sequence. Given such a subsequence, let
$p\in K$ be a cluster point of it. The point $p$ lies outside the closures
of the $m$ limits, since otherwise the subsequence would converge to $p$.
The [subsequence lemma](pseudoradial-cluster-subsequence.md) gives a
further subsequence converging to a point in the open complement of
those closures. In an $R_0$ space any two point closures are equal or
disjoint, so this adds a limit whose closure misses all the others.

Let $d$ bound the covering dimension. For $m=d+2$ write the disjoint
point closures as $F_i$, $i<m$. The open sets
$X\setminus\bigcup_{j\ne i}F_j$ cover $X$. Shrink this cover to an
open cover in which no point lies in more than $d+1$ members. The
$i$th member must still contain $F_i$, as no other member meets it.
The subsequence eventually lies in every member, contradicting the
bound on the multiplicity. $\blacksquare$
