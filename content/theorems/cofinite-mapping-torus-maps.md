---
name: 'Continuous maps on a cofinite mapping torus'
kind: general
concerns:
  properties: [strongly-connected, t2, has-cofinite-topology]
status: lean
lean: TopologyByExample.CofiniteTorus.continuous_iff
---
## Statement

In the [cofinite mapping torus](cofinite-mapping-torus.md)
$T(g,C)$, the continuous maps to a Hausdorff space $Y$ are
exactly the maps
$$
q(x,t)\longmapsto f(x),
$$
where $f:X\to Y$ is continuous and $f\circ g=f$. In particular,
all such maps are constant if the closures of the forward orbits
of $g$ have a point in common.

## Proof

Every vertical section is hyperconnected, so each map is constant
on it. Reading it on the vertices gives the continuous map $f$,
and the identifications force invariance. Conversely, invariance
allows $f$ composed with the projection to descend to the quotient.

A continuous invariant map to a Hausdorff space is constant on
each forward orbit closure. A point in all these closures forces
the constants to agree. $\blacksquare$
