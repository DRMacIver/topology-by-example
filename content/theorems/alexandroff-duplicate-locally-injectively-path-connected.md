---
name: Local injective path connectedness passes from an Alexandroff duplicate to its space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.locally-injectively-path-connected, arg1.locally-injectively-path-connected]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.locallyInjectivelyPathConnectedSpace_of_duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[locally injectively path connected](../properties/locally-injectively-path-connected.md), then $X$ is locally injectively
path connected.

## Proof

Let $U \subseteq X$ be open and $x \in U$. Since $p^{-1}(U)$ is an open neighbourhood of
$i(x)$ in $D(X)$, there is an open injectively path connected neighbourhood $W \subseteq p^{-1}(U)$ of
$i(x)$. Because every outer singleton is clopen in $D(X)$ and $W$ is connected, $W$
contains no outer points, so $W \subseteq i[X]$. Hence $i^{-1}(W)$ is an open
neighbourhood of $x$ contained in $U$ and homeomorphic to $W$ via $i$, so $i^{-1}(W)$ is
injectively path connected. $\blacksquare$
