---
name: Product reflects sequentiality to nonempty factors
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.sequential, arg1.sequential]
  - [~result.sequential, arg2.sequential]
status: lean
lean: TopologyByExample.CompactHausdorff.product_sequential_left
lean_proof: "⟨fun _ ↦ TopologyByExample.CompactHausdorff.product_sequential_left (Y := Y), fun _ ↦ TopologyByExample.CompactHausdorff.product_sequential_right (X := X)⟩"
---
## Statement

If the [product](../operators/product.md) $X \times Y$ of nonempty spaces is [sequential](../properties/sequential.md), then both $X$ and $Y$ are sequential.

## Proof

The projections from $X \times Y$ onto $X$ and $Y$ are open continuous surjections, hence quotient maps, and quotients of sequential spaces are sequential. $\blacksquare$
