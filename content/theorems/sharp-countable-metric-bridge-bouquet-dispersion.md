---
name: Dispersion and category of sharp countable metric bridge bouquets
kind: transfer
operator: sharp-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.lindelof]
  - [~result.second-category]
status: lean
lean: TopologyByExample.SharpBouquet.frame_biconnected
lean_proof: "⟨fun _ ↦ TopologyByExample.SharpBouquet.frame_biconnected TopologyByExample.MetricBridge.cFrame false X, fun _ ↦ TopologyByExample.SharpBouquet.frame_countableDispersion TopologyByExample.MetricBridge.cFrame false X, TopologyByExample.MetricBridge.sharpPlain_notLindelof false X, not_not.mpr (TopologyByExample.SharpBouquet.meagre X (TopologyByExample.LiphamBouquet.port TopologyByExample.MetricBridge.cFrame) (TopologyByExample.SharpBouquet.secondPort TopologyByExample.MetricBridge.cFrame) false TopologyByExample.MetricBridge.meagre)⟩"
---
## Statement

For nonempty $X$, the [sharp countable metric bridge bouquet](../operators/sharp-countable-metric-bridge-bouquet.md) is meagre and fails to be
Lindelöf; for totally disconnected $X$ it is biconnected, and it has a countable dispersion set.

## Proof

Projection onto the model is continuous, open, and surjective onto a non-Lindelöf space, giving
non-Lindelöfness and meagreness in the undecorated case, while an open Baire subspace of the
attached fan witnesses second category in the decorated case. Every fibre of the projection is
either a singleton, a closed copy of $X$, or a discrete union of points in distinct open copies,
hence totally disconnected whenever $X$ is totally disconnected; combined with the large-apex
intersection property of the model, this yields biconnectedness and the stated dispersion behaviour.
$\blacksquare$
