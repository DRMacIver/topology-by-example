---
name: Subspace obstructions in loose countable metric bridge bouquets
kind: transfer
operator: loose-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.has-dispersion-point]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.MetricBridge.sharpPlain_noPoint
lean_proof: "⟨TopologyByExample.MetricBridge.sharpPlain_noPoint true X, TopologyByExample.MetricBridge.sharpPlain_notSD true X⟩"
---
## Statement

For nonempty $X$, the [loose countable metric bridge bouquet](../operators/loose-countable-metric-bridge-bouquet.md) has no dispersion point and contains
a nontrivial convergent sequence.

## Proof

Each copy of the [countable metric bridge tree](../spaces/countable-metric-bridge-tree/index.md) embeds into the bouquet, preserving
the obstruction to a dispersion point and the existence of a nontrivial convergent sequence.
$\blacksquare$
