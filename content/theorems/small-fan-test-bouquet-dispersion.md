---
name: Dispersion and category of small fan test bouquets
kind: transfer
operator: small-fan-test-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~result.lindelof]
  - [~result.second-category]
status: lean
lean: TopologyByExample.LiphamBouquet.bic
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.bic TopologyByExample.SmallFanTree.frame X, TopologyByExample.LiphamBouquet.not_lindelof TopologyByExample.SmallFanTree.frame X, not_not.mpr (TopologyByExample.PortBouquet.meagre X (TopologyByExample.LiphamBouquet.port TopologyByExample.SmallFanTree.frame) TopologyByExample.SmallFanTree.meagre)⟩"
---
## Statement

For nonempty $X$ the [small fan test bouquet](../operators/small-fan-test-bouquet.md) is meagre and fails to be Lindelöf.
For totally disconnected $X$ it is biconnected.

## Proof

Projection onto the model is continuous and onto, and the apexes
form an uncountable closed discrete set there.
Projection is open, since the image of an open set is the union of its
open traces on the copies. Thus [meagreness of the tree](../spaces/small-fan-test-tree/second-category.md)
passes to the bouquet.
In the small fan test tree, every nontrivial connected subset contains a
large set of apexes. With totally disconnected labels the
[shared apex argument](uniform-bridge-bouquet-dispersion.md) gives biconnectedness. $\blacksquare$
