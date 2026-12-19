---
name: Coherent k₃-spaces are KC
kind: implication
hypotheses: [coherent, k3-space]
conclusion: kc-space
status: lean
lean: TopologyByExample.CompactTests.kc_of_coherent
---
## Statement

Every [coherent](../properties/coherent.md)
[$k_3$-space](../properties/k3-space.md) is [KC](../properties/kc-space.md).

## Proof

Every set is saturated since the space is [$T_1$](k3-space-implies-t1.md).
Given a compact set $A$ and a compact Hausdorff subspace $K$, coherence
makes $A\cap K$ compact. Hence it is closed in $K$. These subspaces
detect closedness, so $A$ is closed. $\blacksquare$
