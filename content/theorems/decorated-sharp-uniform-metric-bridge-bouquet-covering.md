---
name: Covering properties of decorated sharp uniform metric bridge bouquets
kind: transfer
operator: decorated-sharp-uniform-metric-bridge-bouquet
clauses:
  - [~arg1.metacompact, result.metacompact]
  - [~result.metacompact, arg1.metacompact]
  - [~arg1.countably-metacompact, result.countably-metacompact]
  - [~result.countably-metacompact, arg1.countably-metacompact]
  - [~arg1.countably-paracompact, result.countably-paracompact]
  - [~result.countably-paracompact, arg1.countably-paracompact]
status: lean
lean: TopologyByExample.MetricBridge.extra_metacompactSpace_iff
lean_proof: "⟨(TopologyByExample.MetricBridge.extra_metacompactSpace_iff (A := TopologyByExample.SequentialBridge.I) false X).mpr, (TopologyByExample.MetricBridge.extra_metacompactSpace_iff (A := TopologyByExample.SequentialBridge.I) false X).mp, (TopologyByExample.MetricBridge.extra_countablyMetacompactSpace_iff (A := TopologyByExample.SequentialBridge.I) false X).mpr, (TopologyByExample.MetricBridge.extra_countablyMetacompactSpace_iff (A := TopologyByExample.SequentialBridge.I) false X).mp, (TopologyByExample.MetricBridge.extra_countablyParacompactSpace_iff (A := TopologyByExample.SequentialBridge.I) false X).mpr, (TopologyByExample.MetricBridge.extra_countablyParacompactSpace_iff (A := TopologyByExample.SequentialBridge.I) false X).mp⟩"
---
## Statement

The [decorated sharp uniform metric bridge bouquet](../operators/decorated-sharp-uniform-metric-bridge-bouquet.md) over a space $X$ is
[metacompact](../properties/metacompact.md),
[countably metacompact](../properties/countably-metacompact.md) or
[countably paracompact](../properties/countably-paracompact.md) if and only if $X$ has the same property.

## Proof

Write $M$ for the model from which the bouquet is made. It is paracompact, Hausdorff and first countable, and its apexes form a closed
discrete set. The proof for the
[sharp countable metric bridge bouquet](sharp-countable-metric-bridge-bouquet-covering.md) uses nothing else about the
model, so it applies here. $\blacksquare$
