---
name: Port product of the Polish biconnected space
arity: 1
lean: TopologyByExample.LiphamPortProducts.Product true {arg1}
notation: 'P_{B}({arg1})'
phrase: the port product of the Polish biconnected space with {arg1}
---
## Definition

Under [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md)
let $M$ be the [Polish biconnected space](../spaces/polish-biconnected-vl/index.md),
and let $K$ be its countable closed discrete set of marks. The **port product** with
a space $X$ consists of $(M\setminus K)\times X$ together with one point for each
$k\in K$. Let $q$ map $M\times X$ to this set, taking $(k,x)$
to $k$ for each $k\in K$ and fixing the other pairs. A set is open exactly when
its preimage under $q$ is open.

If the induction principle fails, take $X$ itself.

## Notes

See the [properties of the port product](../theorems/polish-lipham-port-product-properties.md)
for nonempty compact totally disconnected $T_1$ Baire labels and the
[variant using rational sheets](sheet-lipham-port-product.md).
