---
name: Dispersion and category of countable metric bridge bouquets
kind: transfer
operator: countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.lindelof]
  - [~result.second-category]
status: lean
lean: TopologyByExample.LiphamBouquet.bic
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.bic TopologyByExample.MetricBridge.cFrame X, fun _ ↦ TopologyByExample.LiphamBouquet.countableDispersion TopologyByExample.MetricBridge.cFrame X, TopologyByExample.MetricBridge.plainNotLindelof X, not_not.mpr (TopologyByExample.PortBouquet.meagre X (TopologyByExample.LiphamBouquet.port TopologyByExample.MetricBridge.cFrame) TopologyByExample.MetricBridge.meagre)⟩"
---
## Statement

For nonempty $X$ the [countable metric bridge bouquet](../operators/countable-metric-bridge-bouquet.md) is meagre
and fails to be Lindelöf; for totally disconnected $X$ it is biconnected, and it has a countable dispersion set.

## Proof

Projection onto the model is open and surjective onto a non-Lindelöf tree,
which controls Lindelöfness and category (together with the open Baire subspace
of the added fan in the decorated case). Because every nontrivial connected subset
of the model meets a large set of apexes and projection has totally disconnected
fibres, the bouquet is biconnected and inherits the dispersion behaviour of the model. $\blacksquare$
