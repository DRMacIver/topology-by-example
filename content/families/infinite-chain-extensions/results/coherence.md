---
name: Coherence
order: 9
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.coherentSpace_iff
---
## Statement

Suppose compact residuals are closed. Then $E$ is
[coherent](../../../properties/coherent.md) if and only if $Z$ is.

## Proof

*From $Z$ to $E$.* Suppose $Z$ is coherent. For saturated subsets $S,T$ of $E$,
$$
\pi[S\cap T]=\pi[S]\cap\pi[T].
$$
Every fibre is [linearly ordered](order.md). If two upper sets meet
a fibre, the larger of the two chosen representatives lies in both.
Every subset of $Z$ is saturated since $Z$ is $T_1$. Now if $S,T$
are compact, their projections are compact, so the right-hand side
is compact. The [compactness criterion](compact-subsets.md) shows
that $S\cap T$ is compact.

*From $E$ to $Z$.* The inverse images of compact subsets of $Z$ are compact
by the same criterion and saturated by the order. Coherence of $E$
makes their intersection compact. Projecting gives compactness of
the intersection in $Z$. $\blacksquare$
