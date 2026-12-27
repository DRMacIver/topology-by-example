---
name: "The $k_1$-Hausdorff property in products"
kind: transfer
operator: product
rule: iff-all
property: k1-hausdorff
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CompactTests.KOneHausdorff.prod
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.prod_iff
---
## Statement

The [product](../operators/product.md) of two
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) spaces is $k_1$-Hausdorff.
If the product is nonempty the converse also holds.

## Proof

The forward implication holds for [arbitrary products](arbitrary-product-k1-hausdorff.md).
Conversely, when both spaces are nonempty each embeds as a
[subspace](subspace-k1-hausdorff.md) of the product by fixing one coordinate. $\blacksquare$
