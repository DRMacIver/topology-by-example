---
name: Covering properties and category of ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
clauses:
  - [~result.countable-chain-condition]
  - [~result.lindelof]
  - [~result.second-category]
  - [~result.pseudocompact]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.not_countableChainCondition
lean_proof: "⟨TopologyByExample.BiconnectedBridgeTree.not_countableChainCondition, TopologyByExample.BiconnectedBridgeTree.not_lindelofSpace, TopologyByExample.BiconnectedBridgeTree.not_secondCategory, TopologyByExample.BiconnectedBridgeTree.not_pseudocompactSpace⟩"
---
## Statement

The [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) is meagre in itself,
fails the countable chain condition and is neither Lindelöf nor pseudocompact.
