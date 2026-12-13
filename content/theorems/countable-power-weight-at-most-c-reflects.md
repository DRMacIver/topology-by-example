---
name: Countable powers reflect weight at most $\mathfrak{c}$
kind: transfer
operator: countable-power
clauses:
  - [~result.weight-at-most-c, arg1.weight-at-most-c]
status: lean
lean: TopologyByExample.GapTransfers.weightAtMostContinuum_of_power
lean_proof: "fun h ↦ (let _ := h; TopologyByExample.GapTransfers.weightAtMostContinuum_of_power)"
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb{N}}$ has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md), then $X$ does.

## Proof

$X$ embeds into $X^{\mathbb{N}}$ via constant sequences, and subspaces inherit weight at most $\mathfrak{c}$. $\blacksquare$
