---
name: Dispersion and category of decorated countable-apex fan bouquets
kind: transfer
operator: decorated-countable-apex-fan-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.lindelof]
  - [result.second-category]
status: lean
lean: TopologyByExample.LiphamBouquet.bic
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.bic (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X, fun _ ↦ TopologyByExample.LiphamBouquet.countableDispersion (TopologyByExample.FanDecoration.frame TopologyByExample.CountableFanTree.row) X, TopologyByExample.CountableFanTree.extraNotLindelof X, TopologyByExample.FanDecoration.second TopologyByExample.CountableFanTree.row X⟩"
---
## Statement

For nonempty $X$ the [decorated countable-apex fan bouquet](../operators/decorated-countable-apex-fan-bouquet.md) is of second category and fails to be Lindelöf.
For totally disconnected $X$ it is biconnected and has a countable dispersion set.

## Proof

Projection onto the model gives a continuous surjection onto the
[non-Lindelöf tree](../spaces/countable-apex-fan-tree/lindelof.md),
after folding back the added fan.
The [added fan](decorated-bridge-bouquet-category.md) gives a nonempty
open Baire subspace and folding it back
[preserves the large intersection property](decorated-bridge-bouquet-dispersion.md).
In the countable-apex fan tree, every nontrivial connected subset contains a
large set of apexes. With totally disconnected labels the
[shared apex argument](uniform-bridge-bouquet-dispersion.md) gives biconnectedness.
Moreover, the projection has totally disconnected fibres and every
nontrivial connected image meets a shared apex. Each such apex has a
singleton fibre. Removing these countably many points therefore disperses
the bouquet. $\blacksquare$
