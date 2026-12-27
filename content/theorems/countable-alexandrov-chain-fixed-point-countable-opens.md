---
name: "The topology of a countable Alexandrov chain with the fixed-point property"
kind: implication
hypotheses: [countable, hereditarily-connected, t0, alexandrov, fixed-point-property]
conclusion: countably-many-open-sets
status: lean
lean: TopologyByExample.Cardinals.countablyManyOpenSets_of_fixedPoint
---
## Statement

A [countable](../properties/countable.md),
[hereditarily connected](../properties/hereditarily-connected.md), [$T_0$](../properties/t0.md),
[Alexandrov](../properties/alexandrov.md) space with the
[fixed-point property](../properties/fixed-point-property.md)
has [countably many open sets](../properties/countably-many-open-sets.md).

## Proof

In the [specialization order](alexandrov-chain-linear-order.md) an open set
$U$ is an upper set and its complement $C$ is a lower set. Suppose $U$ has
no least element and $C$ has no greatest element. The
[construction of a monotone map moving every point up](alexandrov-chain-fixed-point-property-implies-has-generic-point.md)
applies to $C$ and to the reverse order on $U$. Together these maps give
a monotone self-map of the chain without a fixed point. This contradicts
the hypothesis, since every monotone self-map is continuous.

Thus $U$ consists of all points at or above its least element, or of all
points strictly above the greatest element of $C$. These two choices of
ray at each point give at most countably many open sets. $\blacksquare$
