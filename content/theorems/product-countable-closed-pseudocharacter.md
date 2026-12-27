---
name: "Countable closed pseudocharacter in binary products"
kind: transfer
operator: product
rule: iff-all
property: countable-closed-pseudocharacter
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CountableClosedPseudocharacter.prod
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.prod_iff
---
## Statement

For nonempty spaces $X,Y$, their [product](../operators/product.md) has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md) if and only if both factors do.

## Proof

Apply the [countable product theorem](countable-products-countable-closed-pseudocharacter.md) to two factors.
Each factor embeds by fixing a point of the other. Use
[inheritance under continuous injections](continuous-injections-countable-closed-pseudocharacter.md). $\blacksquare$
