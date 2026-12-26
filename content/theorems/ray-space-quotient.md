---
name: When the ray projection is a quotient map
kind: general
concerns: {operators: [ray-resolution], properties: [alexandrov, t0]}
status: lean
lean: TopologyByExample.RaySpace.isQuotientMap_projection_iff
---
## Statement

Projection $\pi:R(X)\to X$ from the
[ray space](../operators/ray-resolution.md) is a quotient map if and
only if $X$ is [Alexandrov](../properties/alexandrov.md) and
[$T_0$](../properties/t0.md).

## Proof

Every point has a lift at height one. Each open set of $X$ contains
every label above each of its points, so its inverse image is open.
Conversely, if $\pi^{-1}(U)$ is open, a basic neighbourhood at
$(p,1)$ for $p\in U$ meets every higher ray. Thus $U$ is an upper
set for the order obtained by adjoining equality to strict
specialisation. The quotient topology consists of all such upper sets.

*An Alexandrov $T_0$ input gives a quotient map.* The intersection
of the open neighbourhoods of $p$ is open and, by $T_0$, consists
of $p$ and precisely the labels strictly above it. Every upper set
is a union of these sets and hence open in $X$.

*The quotient topology is Alexandrov and $T_0$.* Arbitrary
intersections of upper sets are upper sets. For two distinct labels,
at least one of their principal upper sets omits the other label,
by antisymmetry. $\blacksquare$
