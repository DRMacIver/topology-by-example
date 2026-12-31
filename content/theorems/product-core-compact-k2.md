---
name: 'Compact generation of products with a core-compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.core-compact, ~arg1.k2-space, ~arg2.k2-space, result.k2-space]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.generated_core
lean_proof: >-
  fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.generated_core
---
## Statement

The [product](../operators/product.md) of two
[compactly generated](../properties/k2-space.md) spaces is
compactly generated if one factor is
[core-compact](../properties/core-compact.md).

## Proof

Let $X$ be the core-compact factor. Suppose $A\subseteq X\times Y$
has closed preimage under every continuous map from a compact
Hausdorff space. For each continuous map $g:K\to Y$ from such a
space, $X\times K$ is
[compactly generated](product-k2-space-locally-compact-t2.md).
Hence $(\operatorname{id}_X\times g)^{-1}(A)$ is closed, since it
passes every compact Hausdorff test by composition. Apply the
[one-coordinate test](core-compact-product-one-coordinate-test.md).
$\blacksquare$
