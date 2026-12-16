---
name: Dispersion sets in ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
clauses:
  - [~arg1.totally-disconnected, result.biconnected]
  - [~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~result.has-dispersion-point]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.biconnectedSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.BiconnectedBridgeTree.biconnectedSpace, fun _ ↦ TopologyByExample.BiconnectedBridgeTree.hasCountableDispersionSet, TopologyByExample.BiconnectedBridgeTree.not_hasDispersionPoint⟩"
---
## Statement

The [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) has no dispersion point.
Over a totally disconnected space it is biconnected, and the set of apices
is a countable dispersion set.
