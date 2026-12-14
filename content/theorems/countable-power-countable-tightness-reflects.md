---
name: Countable powers reflect countable tightness
kind: transfer
operator: countable-power
clauses:
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.GapTransfers.countablyTightSpace_of_power
lean_proof: "fun h ↦ (let _ := h; TopologyByExample.GapTransfers.countablyTightSpace_of_power)"
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ has [countable tightness](../properties/countable-tightness.md), then $X$ does.

## Proof

$X$ embeds into $X^{\mathbb{N}}$ via constant sequences, and subspaces inherit countable tightness. $\blacksquare$
