---
name: 'Doubled cocountable topology on $\omega_1$'
aliases: ['double pointed cocountable topology of cardinality $\aleph_1$']
construction:
  operator: product
  args: [cocountable-aleph-one, indiscrete-pair]
lean:
  type: TopologyByExample.CocountableTopology TopologyByExample.OmegaOne × WithTopology Bool ⊤
  module: TopologyByExample.Theorems.CocountableOrdinals
forms:
  subject: 'the doubled cocountable topology on $\omega_1$'
---
## Definition

Take the [product](../../operators/product.md) of the
[cocountable topology on $\omega_1$](../cocountable-aleph-one/index.md)
with the [indiscrete pair](../indiscrete-pair/index.md).
The nonempty open sets contain both copies of each ordinal except
for a countable set of ordinals whose two copies they omit.

## Description

Doubling makes the two copies of each point topologically indistinguishable.
The [well-ordered neighbourhood bases](../cocountable-aleph-one/well-based.md)
[pull back](../../theorems/product-indiscrete-well-based.md)
along the projection.
