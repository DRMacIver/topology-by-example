---
name: Dispersion and category of fan test bouquets
kind: transfer
operator: fan-test-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~result.lindelof]
  - [~result.second-category]
status: lean
lean: TopologyByExample.LiphamBouquet.bic
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.bic TopologyByExample.LiphamBouquet.tests X, TopologyByExample.LiphamBouquet.not_lindelof TopologyByExample.LiphamBouquet.tests X, not_not.mpr (TopologyByExample.PortBouquet.meagre X (TopologyByExample.LiphamBouquet.port TopologyByExample.LiphamBouquet.tests) TopologyByExample.FanTests.Tree.meagre)⟩"
---
## Statement

For nonempty $X$ the [fan test bouquet](../operators/fan-test-bouquet.md) is meagre and fails to be Lindelöf.
For totally disconnected $X$ it is biconnected.

## Proof

Projection onto the model is continuous and onto, and the apexes
form an uncountable closed discrete set there.
Projection is open, since the image of an open set is the union of its
open traces on the copies. Thus [meagreness of the tree](../spaces/fan-test-tree/second-category.md)
passes to the bouquet.
In the fan test tree, every nontrivial connected subset contains a
large set of apexes. With totally disconnected labels the
[shared apex argument](uniform-bridge-bouquet-dispersion.md) gives biconnectedness. $\blacksquare$
