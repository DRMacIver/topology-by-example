---
name: 'A lower bound on the local π-character of a weak product'
kind: general
concerns: {properties: [countable-pi-character, t1]}
status: lean
lean: TopologyByExample.WeakProduct.not_countable_pi_character
---
## Statement

A [weak product](weak-products-normality.md) of uncountably
many [$T_1$](../properties/t1.md) spaces with at least two points each cannot have
[countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

Consider a countable family of nonempty open sets. Inside each choose
a nonempty basic cylinder. Pick a coordinate $i$ tested by none of
these cylinders, and a value $a\ne b_i$ in that factor. Each cylinder
still contains a point if we prescribe $a$ there, since changing one
coordinate preserves membership in the weak product. Thus the open
neighbourhood $\{x:x_i\ne a\}$ of the centre contains no member of
the family. $\blacksquare$
