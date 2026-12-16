---
name: Separation and covering properties of decorated countable metric bridge bouquets
kind: transfer
operator: decorated-countable-metric-bridge-bouquet
clauses:
  - [~arg1.t1, result.t1]
  - [~arg1.normal, result.normal]
  - [~arg1.normal, ~arg1.paracompact, result.paracompact]
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.LiphamBouquet.para
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.t1 (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow) X, fun _ ↦ TopologyByExample.LiphamBouquet.normal (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow) X, fun _ _ ↦ TopologyByExample.LiphamBouquet.para (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow) X, (TopologyByExample.LiphamBouquet.complete (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow) X).mp, (TopologyByExample.LiphamBouquet.complete (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow) X).mpr, (TopologyByExample.LiphamBouquet.perfect (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow) X).mp, (TopologyByExample.LiphamBouquet.perfect (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow) X).mpr⟩"
---
## Statement

The [decorated countable metric bridge bouquet](../operators/decorated-countable-metric-bridge-bouquet.md) preserves $T_1$ and normality,
takes normal paracompact spaces to paracompact spaces, and preserves and reflects
both complete normality and perfect normality.

## Proof

The model is perfectly normal and paracompact, with a closed discrete set of apexes.
Apply the [separation and refinement arguments for port replacement](uniform-bridge-bouquet-separation.md). $\blacksquare$
