---
name: T0 topological groups are Hausdorff
kind: implication
hypotheses:
- t0
- admits-topological-group-structure
conclusion: t2
status: lean
lean: TopologyByExample.HomeoGroups.t0_admitsGroup_t2
---
## Statement

Every [$T_0$](../properties/t0.md) space that [admits a topological group structure](../properties/admits-topological-group-structure.md) is [Hausdorff](../properties/t2.md).

## Proof

In a topological group, the $T_0$ axiom makes the identity singleton closed, and continuity of $(x, y) \mapsto x y^{-1}$ then makes the diagonal closed. $\blacksquare$
