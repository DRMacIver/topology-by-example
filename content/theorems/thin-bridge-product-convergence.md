---
name: Convergence properties of thin bridge products
kind: transfer
operator: thin-bridge-product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t1, ~result.sequential]
  - [~arg1.t1, ~result.sequentially-discrete]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.compact, ~arg1.t2, ~arg1.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.ThinProduct.tight
lean_proof: "⟨fun _ ↦ (TopologyByExample.ThinProduct.limits TopologyByExample.ThinBridgeTree.carrier X TopologyByExample.ThinBridgeTree.notSeq TopologyByExample.ThinBridgeTree.notSD).1, fun _ ↦ (TopologyByExample.ThinProduct.limits TopologyByExample.ThinBridgeTree.carrier X TopologyByExample.ThinBridgeTree.notSeq TopologyByExample.ThinBridgeTree.notSD).2, (TopologyByExample.ThinProduct.reflect TopologyByExample.ThinBridgeTree.carrier X TopologyByExample.ThinBridgeTree.size).2, fun _ _ _ ↦ TopologyByExample.ThinProduct.tight TopologyByExample.ThinBridgeTree.carrier X⟩"
---
## Statement

For nonempty $T_1$ spaces $X$ the [thin bridge product](../operators/thin-bridge-product.md) is neither sequential nor
sequentially discrete. For any nonempty $X$ it reflects countable
tightness, and for compact Hausdorff $X$ it also preserves it.

## Proof

A closed label gives a closed copy of the tree, which is
[nonsequential](../spaces/thin-bridge-tree/sequential.md) but admits a
[nontrivial convergent sequence](../spaces/thin-bridge-tree/sequentially-discrete.md).
An ordinary fibre contains a copy of $X$. The tree has
[countable tightness](../spaces/thin-bridge-tree/countable-tightness.md), which
is preserved by taking products with compact Hausdorff spaces of
countable tightness and by continuous closed surjections. $\blacksquare$
