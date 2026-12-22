---
name: Convergent sequences in ultrafilter bridge trees
kind: transfer
operator: biconnected-bridge-tree
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t1, ~result.sequential]
  - [~result.sequentially-discrete]
status: lean
lean: TopologyByExample.BiconnectedBridgeTree.not_sequentialSpace
lean_proof: "⟨fun _ ↦ TopologyByExample.BiconnectedBridgeTree.not_sequentialSpace, TopologyByExample.BiconnectedBridgeTree.not_sequentiallyDiscreteSpace⟩"
---
## Statement

The [ultrafilter bridge tree](../operators/biconnected-bridge-tree.md) over a nonempty space
contains a nontrivial convergent sequence. If the space is also $T_1$,
the tree fails to be sequential.
