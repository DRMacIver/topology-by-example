---
name: Connectedness and category of thin rim products
kind: transfer
operator: thin-rim-product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.has-dispersion-point]
  - [~arg1.has-isolated-point, result.second-category]
status: lean
lean: TopologyByExample.ThinProduct.bic
lean_proof: "⟨fun _ ↦ letI := TopologyByExample.ThinProduct.nt TopologyByExample.ThinRim.carrier TopologyByExample.ThinRim.size; TopologyByExample.ThinProduct.bic TopologyByExample.ThinRim.carrier X, fun _ ↦ TopologyByExample.ThinProduct.disp TopologyByExample.ThinRim.carrier X, TopologyByExample.PortProduct.noPoint (TopologyByExample.ThinProduct.ports TopologyByExample.ThinRim.carrier) X TopologyByExample.ThinRim.noPoint, fun _ ↦ TopologyByExample.ThinProduct.second TopologyByExample.ThinRim.carrier X TopologyByExample.ThinRim.size TopologyByExample.ThinRim.second⟩"
---
## Statement

For nonempty $X$ the [thin rim product](../operators/thin-rim-product.md) has no dispersion point.
If $X$ is totally disconnected, the product is biconnected and has a
countable dispersion set. It is of second category whenever $X$ has an isolated point.

## Proof

The copies of the [tree](../spaces/thin-rim-tree/index.md) cover the space and
meet at every apex. Each is connected and has
[no dispersion point](../spaces/thin-rim-tree/has-dispersion-point.md), so the same
holds for their union. For totally disconnected $X$, every nontrivial
connected set projects to a nontrivial connected subset of the tree.
Such a subset contains an ultrafilter-large set of apexes, by the
[bridge argument](../spaces/bridge-tree-point/biconnected.md). Two such
images therefore share an apex, which has just one preimage. This proves
biconnectedness and shows that deleting the countably many apexes suffices.

The tree is [of second category](../spaces/thin-rim-tree/second-category.md).
Its closed discrete set of apexes is nowhere dense by connectedness.
An isolated label thus gives an open nonmeagre copy of the tree minus
its apexes. $\blacksquare$
