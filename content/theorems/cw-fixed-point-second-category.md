---
name: A CW-complex with the fixed-point property is of second category
kind: implication
hypotheses: [cw-complex, fixed-point-property]
conclusion: second-category
status: lean
lean: TopologyByExample.CWComplexes.cw_fixedPointProperty_secondCategory
---
## Statement

Every [CW-complex](../properties/cw-complex.md) with the
[fixed-point property](../properties/fixed-point-property.md)
is of [second category](../properties/second-category.md).

## Proof

The identity has a fixed point, so the space is nonempty. It is
[Baire](cw-fixed-point-baire.md), hence cannot be meagre in itself.
$\blacksquare$
