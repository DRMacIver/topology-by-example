---
name: Sequential compactness reflected by products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
clauses:
- - ~result.sequentially-compact
  - arg1.sequentially-compact
- - ~result.sequentially-compact
  - arg2.sequentially-compact
status: lean
lean: TopologyByExample.Factors.Product.seq
lean_proof: ⟨fun _ ↦ (TopologyByExample.Factors.Product.seq (X := X) (Y := Y)).1, fun _ ↦ (TopologyByExample.Factors.Product.seq
  (X := X) (Y := Y)).2⟩
---
## Statement

Suppose $X$ and $Y$ are nonempty. If the [product](../operators/product.md) $X\times Y$ is [sequentially compact](../properties/sequentially-compact.md), then both $X$ and $Y$ are sequentially compact.

## Proof

Lift a sequence in either factor to the product by keeping the other coordinate constant. Project a convergent subsequence back onto the original factor. $\blacksquare$
