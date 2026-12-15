---
name: 'Every $k_3$-space is $T_1$'
kind: implication
hypotheses: [k3-space]
conclusion: t1
status: lean
lean: TopologyByExample.CompactTests.t1_of_three
---
## Statement

Every $k_3$-space is $T_1$.

## Proof

The trace of a singleton on any Hausdorff subspace is empty or a singleton,
so it is closed there. The [$k_3$ test](../properties/k3-space.md) therefore
makes each singleton closed in the whole space. $\blacksquare$
