---
name: 'Anticompact $k_1$-spaces are locally finite'
kind: implication
hypotheses: [anticompact, k1-space]
conclusion: locally-finite
status: lean
lean: TopologyByExample.AnticompactSpace.locallyFinite
cross_ids:
  pi-base: [T000292]
---
## Statement

Every [anticompact](../properties/anticompact.md) [$k_1$-space](../properties/k1-space.md) is [locally finite](../properties/locally-finite.md).

## Proof

Fix a point $x$ and let $N$ be the intersection of its open neighbourhoods. Any open cover of $N$ has a member containing $x$, which then covers $N$. Thus $N$ is compact and hence finite.

For each compact set $K$, the set $K \cap N$ is an intersection of open subsets of the finite space $K$. There are only finitely many distinct such subsets, so this intersection is open in $K$. The $k_1$ property now makes $N$ open. $\blacksquare$
