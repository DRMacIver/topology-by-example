---
name: Moving a discrete initial segment with unbounded finite fibres
kind: general
concerns: {properties: [artinian, t0, finite, locally-finite, hereditarily-connected, discrete, has-isolated-point, homeomorphism-fixed-point-property, abelian-homeomorphism-group, torsion-homeomorphism-group]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.moving_growth
---
## Statement

Let $F$ be a finite discrete space with at least two points and
a fixed-point-free homeomorphism. Let $T$ be an infinite
[hereditarily connected](../properties/hereditarily-connected.md)
[Artinian](../properties/artinian.md) T₀ space. Form the
[ordered sum](artinian-infinite-chain-above-finite-space.md) $F+T$.

There is a non-T₀ Artinian space $Y$ with Kolmogorov quotient
homeomorphic to $F+T$ and with finite fibres attaining every
size from two onwards. The space $Y$ has cardinality $|T|$ and
is locally finite exactly when $T$ is. One may prescribe whether
$Y$ has isolated points. In either case its homeomorphism group
is nonabelian, contains an element of infinite order and contains
an element without fixed points.

## Proof

Over $F$ use singleton fibres to retain isolated points, or
doubletons to remove them. Over a sequence of distinct points
of $T$ take fibres of sizes $2,3,\ldots$, and doubletons over
all remaining points. Use the
[indiscrete topology on the fibres](indiscrete-fibres-prescribed-sizes.md).
The isolated points of the quotient are exactly the points of
$F$. The assertions on size and isolation follow from the
[cardinality](indiscrete-fibres-cardinality.md),
[local size](indiscrete-fibres-local-sizes.md) and
[endpoint](indiscrete-fibres-closed-isolated.md) tests.

Extend the given homeomorphism of $F$ by the identity on $T$.
It preserves fibre sizes and moves every singleton fibre, so
[there is a lift without fixed points](indiscrete-fibres-fixed-points.md).
Permutations of the three-point fibre need not commute. Cycling
the fibres of sizes $2,3,\ldots$ simultaneously gives a
homeomorphism of infinite order. $\blacksquare$
