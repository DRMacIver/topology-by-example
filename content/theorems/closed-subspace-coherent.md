---
name: Closed subspaces of coherent spaces are coherent
kind: general
status: lean
lean: Topology.IsClosedEmbedding.coherentSpace
concerns:
  properties: [coherent]
---
## Statement

If $e\colon X\to Y$ is a closed embedding and $Y$ is
[coherent](../properties/coherent.md), then $X$ is coherent.

## Proof

Identify $X$ with its closed image in $Y$. For each compact saturated
subset $K$ of $X$, let $K^*$ be the intersection of all open subsets of
$Y$ containing $K$. Then $K^*$ is saturated in $Y$. It is compact, since
any open cover of $K^*$ has a finite subfamily covering $K$, and the union
of this subfamily is open and therefore contains $K^*$. Also $K^*\cap X=K$,
since every open neighbourhood of $K$ in $X$ is the trace of one in $Y$.

For two such sets $K,L$, coherence makes $K^*\cap L^*$ compact. Its
intersection with the closed subspace $X$ is $K\cap L$, which is therefore
compact. $\blacksquare$
