---
name: 'Point-countable bases in products'
kind: transfer
operator: product
rule: iff-all
property: point-countable-base
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.HasPointCountableBase.prod
status: lean
lean: TopologyByExample.HasPointCountableBase.prod_iff
---
## Statement

A [product](../operators/product.md) of two spaces with
[point-countable bases](../properties/point-countable-base.md) has a point-countable base.
If both factors are nonempty, the converse holds as well.

## Proof

Take all rectangles with sides in the chosen bases.
A rectangle contains $(x,y)$ exactly when its sides contain
$x$ and $y$ respectively. Each coordinate gives at most countably many
choices in its base, and pairing the choices preserves
this bound.

For the converse, fix a point in either factor. This embeds
the other factor as a [subspace](subspace-basis-multiplicity.md)
of the product. $\blacksquare$
