---
name: Port product over the Arens square blow-up of the rational sheets
arity: 1
lean: TopologyByExample.LiphamPortProducts.ArensProduct false {arg1}
notation: 'P_{S,A}({arg1})'
phrase: the port product over the Arens square blow-up of the rational sheets with {arg1}
---
## Definition

Assume [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md).
Take the [rational sheets](../spaces/rational-sheet-lipham-space/index.md),
with the common points of the sheets as marks. Replace one point outside the marks
by the [Arens square](../spaces/arens-square/index.md) using the
[cone blow-up](nonbaire-lipham-cone.md). Use as marks of the resulting
space the unique points over the original marks. Form the
[port product](polish-lipham-port-product.md) of this space with $X$.

If the induction principle fails, take $X$ itself.
