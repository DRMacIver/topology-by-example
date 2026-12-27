---
name: 'The almost P property in products'
kind: transfer
operator: product
rule: iff-all
property: almost-p-space
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.AlmostPSpace.prod
status: lean
lean: TopologyByExample.AlmostPSpace.prod_iff
---
## Statement

A [product](../operators/product.md) of two
[almost P-spaces](../properties/almost-p-space.md) is an almost P-space.
When both factors are nonempty the converse holds as well.

## Proof

Suppose both factors have the property. Let $(x,y)$ belong to a
$G_\delta$ set $\bigcap_n W_n$ with $W_n$ open. Choose open rectangles
$U_n\times V_n$ about $(x,y)$ inside $W_n$. Then $\bigcap_n U_n$ and
$\bigcap_n V_n$ each contain a nonempty open set. Their product contains
a nonempty open rectangle inside $\bigcap_n W_n$.

For the converse use the [continuous open projections](open-image-almost-p-space.md),
which are surjective when both factors are nonempty. $\blacksquare$
