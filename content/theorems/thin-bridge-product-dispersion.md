---
name: Connectedness and category of thin bridge products
kind: transfer
operator: thin-bridge-product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.has-dispersion-point]
  - [~result.second-category]
status: lean
lean: TopologyByExample.ThinProduct.bic
lean_proof: "⟨fun _ ↦ letI := TopologyByExample.ThinProduct.nt TopologyByExample.ThinBridgeTree.carrier TopologyByExample.ThinBridgeTree.size; TopologyByExample.ThinProduct.bic TopologyByExample.ThinBridgeTree.carrier X, fun _ ↦ TopologyByExample.ThinProduct.disp TopologyByExample.ThinBridgeTree.carrier X, TopologyByExample.PortProduct.noPoint (TopologyByExample.ThinProduct.ports TopologyByExample.ThinBridgeTree.carrier) X TopologyByExample.ThinBridgeTree.noPoint, not_not.mpr (TopologyByExample.PortProduct.meagre (TopologyByExample.ThinProduct.ports TopologyByExample.ThinBridgeTree.carrier) X TopologyByExample.ThinBridgeTree.meagre)⟩"
---
## Statement

For nonempty $X$ the [thin bridge product](../operators/thin-bridge-product.md) has no dispersion point.
If $X$ is totally disconnected, the product is biconnected and has a
countable dispersion set. It is meagre.

## Proof

The copies of the [tree](../spaces/thin-bridge-tree/index.md) cover the space and
meet at every apex. Each is connected and has
[no dispersion point](../spaces/thin-bridge-tree/has-dispersion-point.md), so the same
holds for their union. For totally disconnected $X$, every nontrivial
connected set projects to a nontrivial connected subset of the tree.
Such a subset contains an ultrafilter-large set of apexes, by the
[bridge argument](../spaces/bridge-tree-point/biconnected.md). Two such
images therefore share an apex, which has just one preimage. This proves
biconnectedness and shows that deleting the countably many apexes suffices.

Projection onto the [meagre tree](../spaces/thin-bridge-tree/second-category.md)
is continuous and open, since the image of an open set is the union of
its open traces on the copies. Hence the product is meagre. $\blacksquare$
