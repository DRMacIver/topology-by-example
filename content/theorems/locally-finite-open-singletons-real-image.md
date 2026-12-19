---
name: Uncountable real images from locally finite open singletons
kind: general
concerns:
  properties: [t1]
status: lean
lean: TopologyByExample.DeletedSquare.uncountable_range_of_locally_finite
---
## Statement

A [$T_1$](../properties/t1.md) space with an uncountable locally
finite family of distinct open singletons admits a continuous
real function of uncountable range.

## Proof

The union of these singletons is closed. Around a point outside
it take a neighbourhood meeting only finitely many, then remove
those finitely many closed sets. Thus any function on the union
extends continuously by zero, since the union is discrete and
its complement open. Choose the values with uncountable range,
either by an injection of the union into the reals or by labelling
a subset bijectively by the reals and assigning zero elsewhere. $\blacksquare$
