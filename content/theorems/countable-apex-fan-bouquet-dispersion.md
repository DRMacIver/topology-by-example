---
name: Dispersion and category of countable-apex fan bouquets
kind: transfer
operator: countable-apex-fan-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.lindelof]
  - [~result.second-category]
status: lean
lean: TopologyByExample.LiphamBouquet.bic
lean_proof: "⟨fun _ ↦ TopologyByExample.LiphamBouquet.bic TopologyByExample.CountableFanTree.frame X, fun _ ↦ TopologyByExample.LiphamBouquet.countableDispersion TopologyByExample.CountableFanTree.frame X, TopologyByExample.CountableFanTree.plainNotLindelof X, not_not.mpr (TopologyByExample.PortBouquet.meagre X (TopologyByExample.LiphamBouquet.port TopologyByExample.CountableFanTree.frame) TopologyByExample.CountableFanTree.meagre)⟩"
---
## Statement

For nonempty $X$ the [countable-apex fan bouquet](../operators/countable-apex-fan-bouquet.md) is meagre and fails to be Lindelöf.
For totally disconnected $X$ it is biconnected and has a countable dispersion set.

## Proof

Projection onto the model gives a continuous surjection onto the
[non-Lindelöf tree](../spaces/countable-apex-fan-tree/lindelof.md).
Projection is open, since the image of an open set is the union of its
open traces on the copies. Thus [meagreness of the tree](../spaces/countable-apex-fan-tree/second-category.md)
passes to the bouquet.
In the countable-apex fan tree, every nontrivial connected subset contains a
large set of apexes. With totally disconnected labels the
[shared apex argument](uniform-bridge-bouquet-dispersion.md) gives biconnectedness.
Moreover, the projection has totally disconnected fibres and every
nontrivial connected image meets a shared apex. Each such apex has a
singleton fibre. Removing these countably many points therefore disperses
the bouquet. $\blacksquare$
