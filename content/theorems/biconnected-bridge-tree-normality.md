---
name: Complete and perfect normality of ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
clauses:
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.completely-normal, arg1.completely-normal]
  - [~arg1.perfectly-normal, result.perfectly-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.completelyNormalSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.BiconnectedBridgeTree.completelyNormalSpace, fun _ ↦ TopologyByExample.BiconnectedBridgeTree.isClosedEmbedding_base.isInducing.completelyNormalSpace, fun _ ↦ by have : NormalSpace (TopologyByExample.BiconnectedBridgeTree X) := TopologyByExample.BiconnectedBridgeTree.normalSpace; exact ⟨fun {_} hs ↦ TopologyByExample.BiconnectedBridgeTree.closed_gdelta hs⟩, fun _ ↦ TopologyByExample.BiconnectedBridgeTree.isClosedEmbedding_base.isInducing.perfectlyNormalSpace⟩"
---
## Statement

The [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) over $X$ is completely normal
if and only if $X$ is completely normal. The same equivalence holds for
perfect normality.
