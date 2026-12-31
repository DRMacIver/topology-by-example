---
name: 'The product of a core-compact $k_1$-space and a $k_2$-space is a $k_1$-space'
kind: transfer
operator: product
clauses:
  - [~arg1.core-compact, ~arg1.k1-space, ~arg2.k2-space, result.k1-space]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.coherent_core
lean_proof: >-
  fun _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.coherent_core
---
## Statement

The [product](../operators/product.md) of a
[core-compact](../properties/core-compact.md)
[$k_1$-space](../properties/k1-space.md) with a
[$k_2$-space](../properties/k2-space.md) is a $k_1$-space.

## Proof

Call the factors $X,Y$ in that order.
Let $A\subseteq X\times Y$ have closed trace on every compact subspace.
For any continuous $g:K\to Y$ from a compact Hausdorff space,
$X\times K$ is a [$k_1$-space](product-locally-compact-k1-space.md).
On each compact subset of $X\times K$ the image under
$\operatorname{id}_X\times g$ is compact, so the preimage of $A$
has closed trace there. Thus the preimage is closed in $X\times K$.
The [one-coordinate test](core-compact-product-one-coordinate-test.md)
gives closedness of $A$. $\blacksquare$
