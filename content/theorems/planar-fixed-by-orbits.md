---
name: 'A connected neighbourhood basis somewhere on each orbit forces a fixed point'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, locally-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_orbits
references:
- {source: blokh-fokkink-mayer-oversteegen-tymchatyn-plane-continua, locator: "Section 1.0.2, pp. 1–2", note: "history of the problem; attributes the locally connected case to Borsuk"}
---
## Statement

Let $K$ be a nonempty plane
[continuum](../properties/continuum-space.md) with
[connected](../properties/connected.md) complement.
A continuous map $f:K\to K$ has a fixed point if every forward
orbit visits a point with arbitrarily small connected neighbourhoods
in $K$. In particular this holds when $K$ is
[locally connected](../properties/locally-connected.md).

## Proof

Otherwise the [minimal invariant set](planar-minimal-bad-set.md)
contains a point whose entire forward orbit stays in that set.
At each point of the orbit a relative ball of a fixed positive
radius contains no connected neighbourhood. $\blacksquare$
