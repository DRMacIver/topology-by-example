---
name: 'σ-discrete bases in products'
kind: transfer
operator: product
rule: iff-all
property: sigma-discrete-base
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.SigmaDiscreteBase.prod
status: lean
lean: TopologyByExample.SigmaDiscreteBase.prod_iff
---
## Statement

A [product](../operators/product.md) of two spaces with
[σ-discrete bases](../properties/sigma-discrete-base.md) has a σ-discrete base.
If both factors are nonempty, the converse holds as well.

## Proof

For each pair of families, one from each base, take all
rectangles with sides from the two families. This gives countably
many families whose union is a base.
At a point $(x,y)$ take the product of neighbourhoods in the
two factors, each meeting at most one member of the chosen family.
A rectangle meeting this neighbourhood must have both sides
meeting the corresponding neighbourhoods. The same bound
therefore holds for the rectangles.

For the converse, fix a point in either factor. This embeds
the other factor as a [subspace](subspace-basis-multiplicity.md)
of the product. $\blacksquare$
