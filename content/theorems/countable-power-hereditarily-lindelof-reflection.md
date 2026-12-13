---
name: The hereditary Lindelöf property reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.hereditarily-lindelof
  - arg1.hereditarily-lindelof
status: lean
lean: TopologyByExample.Factors.Power.hereditaryLindelof
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.hereditaryLindelof
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md), then $X$ is hereditarily Lindelöf.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. Every subspace of this copy is a subspace of the ambient space, so the hereditary property passes to the copy. $\blacksquare$
