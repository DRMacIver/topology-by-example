---
name: Paracompactness of ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
clauses:
  - [~arg1.t1, ~arg1.normal, ~arg1.paracompact, result.paracompact]
  - [~result.paracompact, arg1.paracompact]
  - [~arg1.t1, result.t1]
  - [~arg1.normal, result.normal]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.paracompactSpace
lean_proof: "⟨fun _ _ _ ↦ TopologyByExample.BiconnectedBridgeTree.paracompactSpace, fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.BiconnectedBridgeTree.not_paracompactSpace_of_not hn h, fun _ ↦ TopologyByExample.BiconnectedBridgeTree.t1Space, fun _ ↦ TopologyByExample.BiconnectedBridgeTree.normalSpace⟩"
---
## Statement

The [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) preserves $T_1$ and normality.
Over a normal $T_1$ space $X$, the tree is paracompact if and only if $X$ is.
For arbitrary $X$, paracompactness of the tree implies paracompactness of $X$.
