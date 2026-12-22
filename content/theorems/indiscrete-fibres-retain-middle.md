---
name: Retaining just one nonisolated point
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-isolated-point, has-closed-point,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.middle_tests
---
## Statement

Let $p:Y\to X$ exhibit $Y$ as a space with
[indiscrete fibres](indiscrete-fibres-prescribed-sizes.md) over an
infinite connected [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space $X$. Give a point $u$ that is
neither isolated nor closed a singleton fibre. Optionally give all
isolated points singleton fibres as well. Require every remaining
fibre to contain at least two points.

Then $Y$ has no closed points, and has an isolated point exactly when
the isolated points were retained. Every homeomorphism of $Y$ has a
fixed point and all [point stabilizers](../properties/nontrivial-point-stabilizers.md)
are nontrivial.

## Proof

Every nonempty open set of $X$ contains an open singleton, since
a minimal nonempty open set is indiscrete and T₀. No singleton is
clopen by connectedness. The [endpoint tests](indiscrete-fibres-closed-isolated.md)
therefore give the assertions on isolated and closed points.

A homeomorphism of $Y$ induces a
[homeomorphism preserving fibre sizes](indiscrete-fibres-fixed-points.md).
It fixes $u$ as the only nonisolated point with a singleton fibre,
so the point above $u$ is fixed. Only
[finitely many points are isolated](infinite-marked-indiscrete-fibres.md),
leaving infinitely many nonsingleton fibres. A transposition on
one of these fixes any given point outside it. $\blacksquare$
