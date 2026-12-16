---
name: Convergence properties of thin rim products
kind: transfer
operator: thin-rim-product
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t1, ~result.sequential]
  - [~arg1.t1, ~result.sequentially-discrete]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.compact, ~arg1.t2, ~arg1.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.ThinProduct.tight
lean_proof: "⟨fun _ ↦ (TopologyByExample.ThinProduct.limits TopologyByExample.ThinRim.carrier X TopologyByExample.ThinRim.notSeq TopologyByExample.ThinRim.notSD).1, fun _ ↦ (TopologyByExample.ThinProduct.limits TopologyByExample.ThinRim.carrier X TopologyByExample.ThinRim.notSeq TopologyByExample.ThinRim.notSD).2, (TopologyByExample.ThinProduct.reflect TopologyByExample.ThinRim.carrier X TopologyByExample.ThinRim.size).2, fun _ _ _ ↦ TopologyByExample.ThinProduct.tight TopologyByExample.ThinRim.carrier X⟩"
---
## Statement

For nonempty $T_1$ spaces $X$ the [thin rim product](../operators/thin-rim-product.md) is neither sequential nor
sequentially discrete. For any nonempty $X$ it reflects countable
tightness, and for compact Hausdorff $X$ it also preserves it.

## Proof

A closed label gives a closed copy of the tree, which is
[nonsequential](../spaces/thin-rim-tree/sequential.md) but admits a
[nontrivial convergent sequence](../spaces/thin-rim-tree/sequentially-discrete.md).
An ordinary fibre contains a copy of $X$. The tree has
[countable tightness](../spaces/thin-rim-tree/countable-tightness.md), which
is preserved by taking products with compact Hausdorff spaces of
countable tightness and by continuous closed surjections. $\blacksquare$
