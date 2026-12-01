---
name: Prescribing two plane points
status: lean
lean: TopologyByExample.PseudoArcConstruction.exists_continuum_with_endpoints
---
## Statement

For any distinct plane points $p,q$, there is a compact connected plane
set $K$ containing $p$ and $q$, covered by arbitrarily fine open chains,
in which intersecting subcontinua are nested. In particular, $K$ is a
nondegenerate chainable hereditarily indecomposable continuum.

## Proof

Identify the plane with $\mathbb C$. The affine map
$$z\longmapsto(q-p)z+p$$
is a Lipschitz homeomorphism taking $0$ to $p$ and $1$ to $q$.
Apply it to $P$. Its image is compact and connected and contains the two
prescribed points. Pulling subcontinua back by the inverse homeomorphism
preserves compactness, connectedness, intersection and inclusion, so their
nesting property is preserved. If $L>0$ is a Lipschitz constant for the
map, the image of a chain of mesh less than $\varepsilon/L$ has mesh less
than $\varepsilon$. The same map transports the constructed closure-refining
chain sequence. $\blacksquare$
