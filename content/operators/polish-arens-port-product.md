---
name: Port product over the Arens square blow-up of the Polish biconnected space
arity: 1
lean: TopologyByExample.LiphamPortProducts.ArensProduct true {arg1}
notation: 'P_{B,A}({arg1})'
phrase: the port product over the Arens square blow-up of the Polish biconnected space with {arg1}
---
## Definition

Assume [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md).
Take the [Polish biconnected space](../spaces/polish-biconnected-vl/index.md) and
replace one point outside its marks by the [Arens square](../spaces/arens-square/index.md)
using the [cone blow-up](baire-lipham-cone.md). Use as marks of the resulting
space the unique points over the original marks. Form the
[port product](polish-lipham-port-product.md) of this space with $X$.

If the induction principle fails, take $X$ itself.
