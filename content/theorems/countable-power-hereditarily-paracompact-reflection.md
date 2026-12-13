---
name: Hereditary paracompactness reflected by countable powers
kind: transfer
operator: countable-power
clauses:
- - ~result.hereditarily-paracompact
  - arg1.hereditarily-paracompact
status: lean
lean: TopologyByExample.Factors.Power.hereditaryParacompact
lean_proof: fun _ ↦ TopologyByExample.Factors.Power.hereditaryParacompact
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is [hereditarily paracompact](../properties/hereditarily-paracompact.md), then $X$ is hereditarily paracompact.

## Proof

Use the [embedding by constant sequences](countable-power-diagonal-embedding.md) to identify $X$ with a subspace of $X^{\mathbb N}$. Every subspace of this copy is a subspace of the ambient space, so the hereditary property passes to the copy. $\blacksquare$
