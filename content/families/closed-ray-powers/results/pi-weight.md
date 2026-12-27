---
name: 'Countable π-weight in a power of closed rays'
order: 9
status: lean
lean: TopologyByExample.RayPowers.pi_weight_iff
---
## Statement

The power $X$ has [countable $\pi$-weight](../../../properties/countable-pi-weight.md)
if and only if $I$ is countable and $A$ has a countable cofinal subset.

## Proof

*Constructing a $\pi$-base.* Take a [countable dense set](separable.md)
and at each of its points a [countable base](first.md) of open
neighbourhoods. Their union refines every nonempty open set from within.

*Consequences of a countable $\pi$-base.* It works as a local
$\pi$-base at each point, so $I$ is countable by the
[$\pi$-character criterion](pi-character.md). One point from each
member gives a countable dense set. Apply the [separability criterion](separable.md). $\blacksquare$
