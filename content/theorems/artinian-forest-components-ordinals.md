---
name: Ordinal components in an extremally disconnected Artinian space
kind: general
concerns: {properties: [artinian, t0, completely-normal, extremally-disconnected, hereditarily-connected]}
status: lean
lean: TopologyByExample.ArtinianSpace.component_ordinal
---
## Statement

In an [extremally disconnected](../properties/extremally-disconnected.md)
and [completely normal](../properties/completely-normal.md)
[Artinian](../properties/artinian.md) T₀ space, each connected
component is homeomorphic to an ordinal with the lower set topology.

## Proof

The space is Alexandrov, so components are open. The closure
of any nonempty relatively open set in a component is clopen in
that component and hence fills it. Thus each component is a closed
irreducible set and has a generic point by
[quasi-sobriety](artinian-implies-quasi-sober.md).
Its points are all specialisations of that point and hence
[pairwise comparable](completely-normal-comparable-specialisations.md).

Open sets in the component are therefore linearly ordered by
inclusion. This gives hereditary connectedness. The component
is Artinian and T₀, hence scattered, so the
[well-order description](hereditarily-connected-scattered-well-order.md)
applies. $\blacksquare$
