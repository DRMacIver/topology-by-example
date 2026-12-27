---
name: "Anti-Urysohn products"
kind: transfer
operator: product
rule: iff-all
property: anti-urysohn
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.AntiUrysohnSpace.prod
status: lean
lean: TopologyByExample.AntiUrysohnSpace.prod_iff
---
## Statement

For nonempty spaces $X,Y$, the [product](../operators/product.md)
$X\times Y$ is [anti-Urysohn](../properties/anti-urysohn.md) if and only if both factors are.

## Proof

Use [preservation by products](products-anti-urysohn.md). Conversely,
the projections are [continuous surjections](continuous-image-anti-urysohn.md). $\blacksquare$
