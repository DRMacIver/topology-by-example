---
value: true
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.baire
---
## Proof

Every open petal is an open subspace of the [Baire fan](../knaster-kuratowski-fan/baire.md),
so it is Baire. The union of the open petals is dense. Indeed, a nonempty open
set missing them all would contain the apex or a foot. Its trace in the
corresponding fan would be a nonempty subset of the two distinguished
points, open in the fan by the ball and collar conditions. This is impossible
since a finite set there is closed and the [fan is connected](../knaster-kuratowski-fan/connected.md).

A countable intersection of dense open sets is dense in each open petal by
restriction and hence dense in the whole bouquet. $\blacksquare$
