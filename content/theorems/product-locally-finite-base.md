---
name: 'Locally finite bases in products'
kind: transfer
operator: product
rule: iff-all
property: locally-finite-base
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.HasLocallyFiniteBase.prod
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.prod_iff
---
## Statement

A [product](../operators/product.md) of two spaces with
[locally finite bases](../properties/locally-finite-base.md) has a locally finite base.
If both factors are nonempty, the converse holds as well.

## Proof

Take all rectangles with sides in the chosen bases.
At a point $(x,y)$ take the product of neighbourhoods in the
two factors, each meeting only finitely many members of its base.
A rectangle meeting this neighbourhood must have both sides
meeting the corresponding neighbourhoods. The same bound
therefore holds for the rectangles.

For the converse, fix a point in either factor. This embeds
the other factor as a [subspace](subspace-basis-multiplicity.md)
of the product. $\blacksquare$
