---
name: 'Compact coherence of closed subspaces'
kind: general
concerns: {properties: [k1-space]}
status: lean
lean: TopologyByExample.CompactTests.coherent_closed
---
## Statement

Every closed subspace of a [$k_1$-space](../properties/k1-space.md) is a $k_1$-space.

## Proof

Suppose $A$ lies in the closed subspace $Y$ and has closed trace on
each compact subspace of $Y$. For every compact $K$ of the whole space,
$Y\cap K$ is closed in $K$, hence compact. Thus $A\cap K$ is closed in
$Y\cap K$ and hence in $K$. It follows that $A$ is closed. $\blacksquare$
