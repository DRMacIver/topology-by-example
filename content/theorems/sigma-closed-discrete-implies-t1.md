---
name: "σ-closed-discrete spaces are $T_1$"
kind: implication
hypotheses: [sigma-closed-discrete]
conclusion: t1
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.t1
---
## Statement

Every [σ-closed-discrete](../properties/sigma-closed-discrete.md) space
is [$T_1$](../properties/t1.md).

## Proof

For each point, its singleton is closed in a closed discrete subspace
containing the point, and hence closed in the whole space. $\blacksquare$
