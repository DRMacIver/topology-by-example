---
name: A space that is hereditarily connected is locally contractible
kind: implication
hypotheses:
- hereditarily-connected
conclusion: locally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.a8_3
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_3 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is hereditarily connected](../properties/hereditarily-connected.md), then $X$ [is locally contractible](../properties/locally-contractible.md).

## Proof

Every nonempty open subset of $X$ is itself hereditarily connected,
since its subspaces are subspaces of $X$. It is therefore
[contractible](hereditarily-connected-not-empty-space-property-implies-contractible.md).
The nonempty open sets form a basis for $X$. $\blacksquare$
