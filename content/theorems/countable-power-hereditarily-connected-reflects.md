---
name: Countable powers reflect hereditary connectedness
kind: transfer
operator: countable-power
clauses:
  - [~result.hereditarily-connected, arg1.hereditarily-connected]
status: lean
lean: TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_power
lean_proof: "fun h ↦ (let _ := h; TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_power)"
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ is [hereditarily connected](../properties/hereditarily-connected.md), then $X$ is hereditarily connected.

## Proof

$X$ embeds as the diagonal subspace of constant sequences in $X^{\mathbb{N}}$, and hereditary connectedness passes to subspaces. $\blacksquare$
