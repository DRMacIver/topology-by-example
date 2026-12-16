---
name: 'Every $k_3$-space is $T_1$'
kind: implication
hypotheses: [k3-space]
conclusion: t1
status: lean
lean: TopologyByExample.CompactTests.three_t1
cross_ids:
  pi-base: [T000070]
---
## Statement

Every [$k_3$-space](../properties/k3-space.md) is [$T_1$](../properties/t1.md).

## Proof

A singleton meets each compact Hausdorff subspace in a closed set, either a singleton or the empty set. The $k_3$ property makes the singleton closed in the whole space. $\blacksquare$
