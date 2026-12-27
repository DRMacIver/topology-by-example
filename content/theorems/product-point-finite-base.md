---
name: 'Point-finite bases in products'
kind: transfer
operator: product
rule: iff-all
property: point-finite-base
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.HasPointFiniteBase.prod
status: lean
lean: TopologyByExample.HasPointFiniteBase.prod_iff
---
## Statement

A [product](../operators/product.md) of two spaces with
[point-finite bases](../properties/point-finite-base.md) has a point-finite base.
If both factors are nonempty, the converse holds as well.

## Proof

Take all rectangles with sides in the chosen bases.
A rectangle contains $(x,y)$ exactly when its sides contain
$x$ and $y$ respectively. Each coordinate gives only finitely many
choices in its base, and pairing the choices preserves
this bound.

For the converse, fix a point in either factor. This embeds
the other factor as a [subspace](subspace-basis-multiplicity.md)
of the product. $\blacksquare$
