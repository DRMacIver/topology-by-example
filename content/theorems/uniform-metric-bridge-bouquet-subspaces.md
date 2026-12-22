---
name: Subspace obstructions in uniform metric bridge bouquets
kind: transfer
operator: uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.has-dispersion-point]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.MetricBridge.plainNoPoint
lean_proof: "⟨TopologyByExample.MetricBridge.plainNoPoint X, TopologyByExample.MetricBridge.plainNotSD X⟩"
---
## Statement

For nonempty $X$ the [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) has no dispersion
point and contains a nontrivial convergent sequence.

## Proof

Each copy of the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md) embeds
into the bouquet, preserving the obstruction to a dispersion point and the
existence of a nontrivial convergent sequence. $\blacksquare$
