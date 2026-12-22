---
name: Weak Hausdorff $k_3$-spaces are KC
kind: implication
hypotheses: [k3-space, weak-hausdorff]
conclusion: kc-space
status: lean
lean: TopologyByExample.kc_of_three_weak
---
## Statement

Every [weak Hausdorff](../properties/weak-hausdorff.md)
[$k_3$-space](../properties/k3-space.md) is [KC](../properties/kc-space.md).

## Proof

Let $A$ be compact. For a compact Hausdorff subspace $K$, its inclusion
has closed image by weak Hausdorffness. Hence $A\cap K$ is closed in $A$
and therefore compact. It is closed in the Hausdorff space $K$.
The $k_3$ property now makes $A$ closed. $\blacksquare$
