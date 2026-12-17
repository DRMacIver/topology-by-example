---
name: Separation and covering properties of uniform metric bridge bouquets
kind: transfer
operator: uniform-metric-bridge-bouquet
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
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.t1 TopologyByExample.MetricBridge.uFrame X, fun _ ↦ TopologyByExample.LiphamBouquet.normal TopologyByExample.MetricBridge.uFrame X, fun _ _ ↦ TopologyByExample.LiphamBouquet.para TopologyByExample.MetricBridge.uFrame X, (TopologyByExample.LiphamBouquet.complete TopologyByExample.MetricBridge.uFrame X).mp, (TopologyByExample.LiphamBouquet.complete TopologyByExample.MetricBridge.uFrame X).mpr, (TopologyByExample.LiphamBouquet.perfect TopologyByExample.MetricBridge.uFrame X).mp, (TopologyByExample.LiphamBouquet.perfect TopologyByExample.MetricBridge.uFrame X).mpr⟩"
---
## Statement

The [uniform metric bridge bouquet](../operators/uniform-metric-bridge-bouquet.md) preserves $T_1$ and normality,
takes normal paracompact spaces to paracompact spaces, and preserves and reflects
both complete normality and perfect normality.

## Proof

The model is perfectly normal and paracompact, with a closed discrete set of apexes.
Apply the [separation and refinement arguments for port replacement](uniform-bridge-bouquet-separation.md). $\blacksquare$
