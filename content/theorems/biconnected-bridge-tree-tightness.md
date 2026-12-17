---
name: Countable tightness of ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.countablyTightSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.BiconnectedBridgeTree.countablyTightSpace, fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.BiconnectedBridgeTree.not_countablyTightSpace_of_not hn h⟩"
---
## Statement

The [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) over $X$ has countable tightness
if and only if $X$ has countable tightness.
