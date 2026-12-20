---
name: Port product of the rational sheets
arity: 1
lean: TopologyByExample.LiphamPortProducts.Product false {arg1}
notation: 'P_{S}({arg1})'
phrase: the port product of the rational sheets with {arg1}
---
## Definition

Under [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md)
let $M$ be the [rational sheets over the Polish biconnected space](../spaces/rational-sheet-lipham-space/index.md).
Use as marks the common points of the sheets over the marks of the Polish space.
The **port product** with a space $X$ is formed [as for the Polish space](polish-lipham-port-product.md),
collapsing each fibre of $M\times X$ over a mark to one point and keeping every other pair distinct.

If the induction principle fails, take $X$ itself.

## Notes

For nonempty compact totally disconnected $T_1$ Baire labels the
[port product fails to be Baire](../theorems/sheet-lipham-port-product-properties.md).
