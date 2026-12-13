---
name: Products of locally pseudometrizable spaces
kind: transfer
operator: product
rule: iff-all
property: locally-pseudometrizable
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.LocallyPseudoMetrizableSpace.prod
status: lean
lean: TopologyByExample.LocallyPseudoMetrizableSpace.prod_iff
---
## Statement

The product of two locally pseudometrizable spaces is locally pseudometrizable.
If both factors are nonempty, the converse holds.

## Proof

Products of pseudometrizable neighbourhoods are neighbourhoods and
are [pseudometrizable](product-pseudometrizable.md).

Conversely, each factor embeds as a subspace by fixing a point in
the other. Intersecting pseudometrizable neighbourhoods with a subspace gives
pseudometrizable neighbourhoods there. $\blacksquare$
