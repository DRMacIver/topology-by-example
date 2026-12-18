---
name: Subspace obstructions in decorated countable metric bridge bouquets
kind: transfer
operator: decorated-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.has-dispersion-point]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.MetricBridge.extraNoPoint
lean_proof: "⟨TopologyByExample.MetricBridge.extraNoPoint X, TopologyByExample.MetricBridge.extraNotSD X⟩"
---
## Statement

For nonempty $X$ the [decorated countable metric bridge bouquet](../operators/decorated-countable-metric-bridge-bouquet.md) has no dispersion
point and contains a nontrivial convergent sequence.

## Proof

Each copy of the [countable metric bridge tree](../spaces/countable-metric-bridge-tree/index.md) embeds
into the bouquet, preserving the obstruction to a dispersion point and the
existence of a nontrivial convergent sequence. $\blacksquare$
