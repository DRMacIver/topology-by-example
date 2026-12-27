---
name: 'σ-locally countable bases in products'
kind: transfer
operator: product
rule: iff-all
property: sigma-locally-countable-base
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.HasSigmaLocallyCountableBase.prod
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.prod_iff
---
## Statement

A [product](../operators/product.md) of two spaces with
[σ-locally countable bases](../properties/sigma-locally-countable-base.md) has a σ-locally countable base.
If both factors are nonempty, the converse holds as well.

## Proof

For each pair of families, one from each base, take all
rectangles with sides from the two families. This gives countably
many families whose union is a base.
At a point $(x,y)$ take the product of neighbourhoods in the
two factors, each meeting at most countably many members of the chosen family.
A rectangle meeting this neighbourhood must have both sides
meeting the corresponding neighbourhoods. The same bound
therefore holds for the rectangles.

For the converse, fix a point in either factor. This embeds
the other factor as a [subspace](subspace-basis-multiplicity.md)
of the product. $\blacksquare$
