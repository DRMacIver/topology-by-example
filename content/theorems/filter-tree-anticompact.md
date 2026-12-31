---
name: 'A filter tree is anticompact exactly when no sequence of letters converges along the filter'
kind: general
concerns: {properties: [anticompact, sequentially-discrete]}
status: lean
lean: TopologyByExample.FilterTree.anticompact_iff
---
## Statement

Let $\mathcal F$ contain the complement of each singleton in
its alphabet. The [filter tree](filter-tree-monotonically-normal.md)
$T(\mathcal F)$ is [anticompact](../properties/anticompact.md) if
and only if no sequence of letters is eventually in every member
of $\mathcal F$.

## Proof

Given such a sequence of letters, the corresponding children of
the root converge to the root. There must be infinitely many distinct
letters, since the filter contains all cofinite sets. Hence the
sequence together with its limit is an infinite compact subset.

Conversely, let $K$ be compact. Fix a word $s$, and let $D$ be the
labels of child cones at $s$ meeting $K$. For any $A\in\mathcal F$,
the set
$$
(K\cap C(s))\setminus B(s,A)
$$
is compact, since the cone and star are clopen. The child cones at
$s$ cover it and are pairwise disjoint. Thus $D\setminus A$ is finite.
If $D$ were infinite, any injective sequence in $D$ would eventually
lie in every filter member. Hence $D$ is finite. Omitting $D$ from a
star at $s\in K$ isolates $s$ in $K$, so $K$ is compact discrete
and therefore finite. $\blacksquare$
