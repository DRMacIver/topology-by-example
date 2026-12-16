---
name: Dispersion and category of decorated uniform metric bridge bouquets
kind: transfer
operator: decorated-uniform-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~result.has-countable-dispersion-set]
  - [~result.lindelof]
  - [result.second-category]
status: lean
lean: TopologyByExample.LiphamBouquet.bic
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.bic (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.uRow) X, TopologyByExample.MetricBridge.uniformExtraNoCountable X, TopologyByExample.MetricBridge.extraNotLindelof X, TopologyByExample.FanDecoration.second TopologyByExample.MetricBridge.uRow X⟩"
---
## Statement

For nonempty $X$ the [decorated uniform metric bridge bouquet](../operators/decorated-uniform-metric-bridge-bouquet.md) is of second category
and fails to be Lindelöf; for totally disconnected $X$ it is biconnected, and it has no countable dispersion set.

## Proof

Projection onto the model is open and surjective onto a non-Lindelöf tree,
which controls Lindelöfness and category (together with the open Baire subspace
of the added fan in the decorated case). Because every nontrivial connected subset
of the model meets a large set of apexes and projection has totally disconnected
fibres, the bouquet is biconnected and inherits the dispersion behaviour of the model. $\blacksquare$
