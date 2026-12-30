---
name: 'An invariant locally connected subcontinuum forces a fixed point'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, locally-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_locally_connected_invariant
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$ be continuous.

Suppose $S\subseteq K$ is a nonempty
[locally connected](../properties/locally-connected.md)
subcontinuum with $f(S)\subseteq S$. Then $f$ has a fixed point.
The complement of $S$ may be disconnected.

## Proof

If there is no fixed point, the
[displacement data](planar-displacement-scale.md) on $K$
[restrict to $S$](planar-invariant-displacement.md). Hence there
are [successive detours](planar-escaping-detours.md) relative to $S$.
The [limiting orbit argument](planar-minimal-bad-set.md) gives
a point of $S$ with a relative ball containing no connected
neighbourhood of that point in $S$. This contradicts local
connectedness of $S$. $\blacksquare$
