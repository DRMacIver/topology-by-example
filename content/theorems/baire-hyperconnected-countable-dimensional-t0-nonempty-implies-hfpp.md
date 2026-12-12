---
name: A common fixed point in Baire hyperconnected countable-dimensional T₀ spaces
kind: implication
hypotheses: [baire, hyperconnected, countable-dimensional, t0]
conditions: [nonempty]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.homeomorphismFixedPoint_of_baire_preirreducible_t0_countableDimensional
---
## Statement

Every nonempty [Baire](../properties/baire.md)
[hyperconnected](../properties/hyperconnected.md)
[countable-dimensional](../properties/countable-dimensional.md)
[T₀](../properties/t0.md) space has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

There is a [dense singleton](baire-hyperconnected-countable-dimensional-dense-singleton.md).
Its point belongs to every nonempty open set. Two such points would be
topologically indistinguishable, so there is only one. Every
homeomorphism must fix it. $\blacksquare$
