---
name: Subspace obstructions in decorated sharp uniform metric bridge bouquets
kind: transfer
operator: decorated-sharp-uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.has-dispersion-point]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.MetricBridge.sharpExtra_noPoint
lean_proof: "⟨TopologyByExample.MetricBridge.sharpExtra_noPoint false X, TopologyByExample.MetricBridge.sharpExtra_notSD false X⟩"
---
## Statement

For nonempty $X$, the [decorated sharp uniform metric bridge bouquet](../operators/decorated-sharp-uniform-metric-bridge-bouquet.md) has no dispersion point and contains
a nontrivial convergent sequence.

## Proof

Each copy of the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md) embeds into the bouquet, preserving
the obstruction to a dispersion point and the existence of a nontrivial convergent sequence.
$\blacksquare$
