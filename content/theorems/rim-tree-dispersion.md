---
name: Dispersion and category of rim trees
kind: transfer
operator: rim-tree
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.has-dispersion-point]
  - [result.second-category]
  - [~arg1.t1, ~result.sequential]
  - [~arg1.t1, ~result.sequentially-discrete]
status: lean
lean: TopologyByExample.RimTree.bic
lean_proof: "⟨fun _ ↦ TopologyByExample.RimTree.bic, fun _ ↦ TopologyByExample.RimTree.cds, TopologyByExample.RimTree.noPoint, TopologyByExample.RimTree.second, fun _ ↦ TopologyByExample.RimTree.notSeq, fun _ ↦ TopologyByExample.RimTree.notSD⟩"
---
## Statement

The [rim tree](../operators/rim-tree.md) is of second category and has
no dispersion point. For totally disconnected $X$ it is biconnected
and has a countable dispersion set. For $T_1$ input it is neither
sequential nor sequentially discrete.

## Proof

Call the union of the apexes, $X$, the rim and all their descendants
the core. It is connected by the [bridge argument](../spaces/bridge-tree-point/biconnected.md).
Indeed it contains every child of each of its vertices, so a clopen
neighbourhood of any vertex contains an ultrafilter-large set of apexes.
This still works after removing a point and all its ancestors, since
the surviving vertices retain all their children and only finitely
many apexes can have been lost. The remaining connected subspace contains
infinitely many apexes. Thus no point disperses the tree.

A clopen subset missing the core must be empty. Its trace on the
punctured fan misses the rim, so it misses each leg over an endpoint
by the [quasi-component property](../spaces/punctured-knaster-kuratowski-fan/results/quasi-components.md).
These legs are dense. This proves connectedness. For totally disconnected
$X$, the full tree over $X\sqcup Z$ is
[biconnected with a countable dispersion set](biconnected-bridge-tree-dispersion.md).
Biconnectedness passes to connected subspaces and intersecting the
dispersion set with the subspace gives the required countable set.

The core is closed in the full tree. Its trace on the initial space
is closed and each bridge has inverse image either the whole bridge
or a closed subset of the distinguished ports. Its complement in the
rim tree is therefore an open copy of $Z\setminus E$. In the product
coordinates of the punctured fan this contains the product of the
non-endpoints of the Cantor set with the irrational heights. This product
is dense and completely metrizable, so the open copy is of second category.

For $T_1$ input the entire bridge at any point of the rim is a closed
copy of the bridge. It contains a convergent sequence with distinct
terms, but [fails sequentiality](biconnected-bridge-tree-sequences.md).
$\blacksquare$
