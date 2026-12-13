---
name: Spaces with closed retracts are T₁
kind: implication
hypotheses: [closed-retracts]
conclusion: t1
status: lean
lean: TopologyByExample.t1_of_closedRetracts
---
## Statement

Every space with [closed retracts](../properties/closed-retracts.md) is [T₁](../properties/t1.md).

## Proof

For each $x \in X$ the constant map with value $x$ is a retraction onto $\{x\}$. $\blacksquare$
