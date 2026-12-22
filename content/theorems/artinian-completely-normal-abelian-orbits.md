---
name: Indistinguishable orbit points in completely normal Artinian spaces
kind: general
concerns:
  properties: [artinian, completely-normal, abelian-homeomorphism-group, has-isolated-point]
status: lean
lean: TopologyByExample.ArtinianSpace.orbit_inseparable
---
## Statement

In a [completely normal](../properties/completely-normal.md)
[Artinian](../properties/artinian.md) space without isolated points
and with [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
any two points in the same orbit are topologically indistinguishable.

## Proof

Fix a point $x$ and a homeomorphism $f$. The space is
[Alexandrov](artinian-implies-alexandrov.md). Inside the least open
neighbourhood of $x$ take a minimal nonempty open set $U$.
It contains distinct points $u,v$ by the absence of isolated points.
They are indistinguishable by minimality. Their transposition is a
homeomorphism commuting with $f$, so $f$ preserves the pair.

Both $u$ and $f(u)$ specialise to $x$, and $f(u)$ specialises to
$f(x)$ as well. By complete normality the points in the
[closure of a singleton are comparable](alexandrov-completely-normal-point-closures.md)
under specialisation. Thus $x$ and $f(x)$ are comparable, and
[comparable points in one orbit](artinian-comparable-orbit-points.md)
are indistinguishable. $\blacksquare$
