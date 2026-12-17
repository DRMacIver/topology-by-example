---
name: Subspace obstructions in decorated loose countable metric bridge bouquets
kind: transfer
operator: decorated-loose-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.has-dispersion-point]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.MetricBridge.sharpExtra_noPoint
lean_proof: "⟨TopologyByExample.MetricBridge.sharpExtra_noPoint true X, TopologyByExample.MetricBridge.sharpExtra_notSD true X⟩"
---
## Statement

For nonempty $X$, the [decorated loose countable metric bridge bouquet](../operators/decorated-loose-countable-metric-bridge-bouquet.md) has no dispersion point and contains
a nontrivial convergent sequence.

## Proof

Each copy of the [countable metric bridge tree](../spaces/countable-metric-bridge-tree/index.md) embeds into the bouquet, preserving
the obstruction to a dispersion point and the existence of a nontrivial convergent sequence.
$\blacksquare$
