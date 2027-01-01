---
name: 'A locally compact Scott dcpo without a convergent strategy from a Luzin set'
kind: general
axioms: [exists-luzin-set]
status: lean
lean: TopologyByExample.QuasiTwins.counterexample
concerns:
  properties: [first-countable, locally-compact, scott, d-space, coherent, convergently-strongly-choquet]
---
## Statement

Assume the [existence of a Luzin set](../axioms/exists-luzin-set.md).
There is a [first-countable](../properties/first-countable.md),
[locally compact](../properties/locally-compact.md),
[coherent](../properties/coherent.md) Scott dcpo which is not
[convergently strongly Choquet](../properties/convergently-strongly-choquet.md).

## Proof

Take the [space of tagged products](../spaces/luzin-tagged-products/index.md).
The [choice of labels](luzin-thin-product-labels.md) gives
[first countability](../spaces/luzin-tagged-products/first-countable.md).
Its [compact neighbourhoods](../spaces/luzin-tagged-products/locally-compact.md)
come from bounding the parameter away from one.
[Greatest ultrafilter limits](../spaces/luzin-tagged-products/results/greatest-limit.md)
give [coherence](../spaces/luzin-tagged-products/coherent.md) and the
[$d$-space property](../spaces/luzin-tagged-products/d-space.md).
Unions of tails give the [Scott topology](../spaces/luzin-tagged-products/scott.md).
The [pairs of points at parameter zero](../spaces/luzin-tagged-products/convergently-strongly-choquet.md)
rule out a convergent strategy. $\blacksquare$
