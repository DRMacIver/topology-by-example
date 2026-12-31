---
name: 'Sequentiality from compact generation in a product'
kind: transfer
operator: product
clauses:
  - [~arg1.sequential, ~arg1.weak-hausdorff, ~arg2.sequential, ~result.k2-space, result.sequential]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.sequential_generated
lean_proof: >-
  fun _ _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.sequential_generated
---
## Statement

If a [product](../operators/product.md) of two
[sequential](../properties/sequential.md) spaces is
[compactly generated](../properties/k2-space.md), then it is
sequential provided one factor is
[weak Hausdorff](../properties/weak-hausdorff.md).

## Proof

Let $X$ be weak Hausdorff and $Y$ be the other factor.
For any continuous $f:K\to X\times Y$ from a compact Hausdorff space,
the first projection of its image is a closed
[compact Hausdorff subspace](weak-hausdorff-compact-hausdorff-image.md)
$S$ of $X$. Thus $S$ is sequential, so $S\times Y$ is
[sequential](product-sequential-regular-countably-compact.md).
If $A$ is sequentially closed in $X\times Y$, its trace on
$S\times Y$ is closed. Therefore $f^{-1}(A)$ is closed in $K$.
By compact generation $A$ is closed. $\blacksquare$
