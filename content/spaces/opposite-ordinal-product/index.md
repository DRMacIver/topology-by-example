---
name: Product of two ordinals with opposite ray topologies
construction:
  operator: product
  args: [left-ray-omega-one, upper-set-supercontinuum-ordinal]
lean:
  type: TopologyByExample.LeftRay × TopologyByExample.UpperSetSupercontinuumOrdinal.Space
  module: TopologyByExample.Spaces.OppositeOrdinalProduct
forms:
  subject: the product of two ordinals with opposite ray topologies
---
## Definition

Give $\omega_1$ the [lower-set topology](../left-ray-omega-one/index.md)
and the initial ordinal of cardinality $\mathfrak c^+$ the
[upper-set topology](../upper-set-supercontinuum-ordinal/index.md).
Take their product in that order.

## Description

The two factors can be recovered from the order of specialisation, and the
product is [rigid](rigid.md).
