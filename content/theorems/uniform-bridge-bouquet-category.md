---
name: Category and convergence properties of uniform bridge bouquets
kind: transfer
operator: uniform-bridge-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~result.second-category]
  - [~result.lindelof]
  - [~result.countable-tightness]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.LiphamBouquet.notTight
lean_proof: "⟨not_not.mpr (TopologyByExample.PortBouquet.meagre X (TopologyByExample.LiphamBouquet.port TopologyByExample.LiphamBouquet.uniform) TopologyByExample.UniformBridgeTree.meagre), TopologyByExample.LiphamBouquet.not_lindelof TopologyByExample.LiphamBouquet.uniform X, TopologyByExample.LiphamBouquet.notTight X, TopologyByExample.PortBouquet.notSD X (TopologyByExample.LiphamBouquet.port TopologyByExample.LiphamBouquet.uniform) TopologyByExample.UniformBridgeTree.not_sequentiallyDiscreteSpace⟩"
---
## Statement

For nonempty $X$ the [uniform bridge bouquet](../operators/uniform-bridge-bouquet.md)
is meagre, is not Lindelöf, fails countable tightness and admits a
convergent sequence that is not eventually constant.

## Proof

Projection is open, since the image of an open set is the union of its
open traces on the trees. Hence the inverse image of the
[meagre tree](../spaces/uniform-bridge-tree/second-category.md) is meagre.
The projection is continuous and onto, and the tree contains an uncountable
closed discrete set of apexes. Thus the bouquet cannot be Lindelöf.
A single embedded copy witnesses both the
[failure of countable tightness](../spaces/uniform-bridge-tree/countable-tightness.md)
and the [convergent sequence](../spaces/uniform-bridge-tree/sequentially-discrete.md). $\blacksquare$
