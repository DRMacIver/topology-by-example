---
name: Dispersion and category of decorated small fan test bouquets
kind: transfer
operator: decorated-small-fan-test-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~result.lindelof]
  - [result.second-category]
status: lean
lean: TopologyByExample.LiphamBouquet.bic
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.bic (TopologyByExample.FanDecoration.frame TopologyByExample.SmallFanTree.row) X, TopologyByExample.LiphamBouquet.not_lindelof (TopologyByExample.FanDecoration.frame TopologyByExample.SmallFanTree.row) X, TopologyByExample.FanDecoration.second TopologyByExample.SmallFanTree.row X⟩"
---
## Statement

For nonempty $X$ the [decorated small fan test bouquet](../operators/decorated-small-fan-test-bouquet.md) is of second category and fails to be Lindelöf.
For totally disconnected $X$ it is biconnected.

## Proof

Projection onto the model is continuous and onto, and the apexes
form an uncountable closed discrete set there.
The [added fan](decorated-bridge-bouquet-category.md) gives a nonempty
open Baire subspace and folding it back
[preserves the large intersection property](decorated-bridge-bouquet-dispersion.md).
In the small fan test tree, every nontrivial connected subset contains a
large set of apexes. With totally disconnected labels the
[shared apex argument](uniform-bridge-bouquet-dispersion.md) gives biconnectedness. $\blacksquare$
