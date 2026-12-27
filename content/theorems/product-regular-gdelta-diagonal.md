---
name: "A regular Gδ-diagonal in binary products"
kind: transfer
operator: product
rule: iff-all
property: regular-gdelta-diagonal
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.RegularGDeltaDiagonal.prod
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.prod_iff
---
## Statement

For nonempty spaces $X,Y$, their [product](../operators/product.md) has [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md) if and only if both factors do.

## Proof

Apply the [countable product theorem](countable-products-regular-gdelta-diagonal.md) to two factors.
Each factor embeds by fixing a point of the other. Use
[inheritance under continuous injections](continuous-injections-regular-gdelta-diagonal.md). $\blacksquare$
