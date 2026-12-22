---
name: Dispersion and category of decorated sharp countable metric bridge bouquets
kind: transfer
operator: decorated-sharp-countable-metric-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.lindelof]
  - [result.second-category]
status: lean
lean: TopologyByExample.SharpBouquet.frame_biconnected
lean_proof: "⟨fun _ ↦ TopologyByExample.SharpBouquet.frame_biconnected (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow) false X, fun _ ↦ TopologyByExample.SharpBouquet.frame_countableDispersion (TopologyByExample.FanDecoration.frame TopologyByExample.MetricBridge.cRow) false X, TopologyByExample.MetricBridge.sharpExtra_notLindelof false X, TopologyByExample.SharpBouquet.frame_second_decorated TopologyByExample.MetricBridge.cFrame false X TopologyByExample.MetricBridge.cRow⟩"
---
## Statement

For nonempty $X$, the [decorated sharp countable metric bridge bouquet](../operators/decorated-sharp-countable-metric-bridge-bouquet.md) is of second category and fails to be
Lindelöf; for totally disconnected $X$ it is biconnected, and it has a countable dispersion set.

## Proof

Projection onto the model is continuous, open, and surjective onto a non-Lindelöf space, giving
non-Lindelöfness and meagreness in the undecorated case, while an open Baire subspace of the
attached fan witnesses second category in the decorated case. Every fibre of the projection is
either a singleton, a closed copy of $X$, or a discrete union of points in distinct open copies,
hence totally disconnected whenever $X$ is totally disconnected; combined with the large-apex
intersection property of the model, this yields biconnectedness and the stated dispersion behaviour.
$\blacksquare$
