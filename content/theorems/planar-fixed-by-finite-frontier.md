---
name: 'Finite frontier length gives the fixed-point property for nonseparating plane continua'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.property_of_frontier_length
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
whose complement is [connected](../properties/connected.md).
If the frontier $\partial K$ has finite one-dimensional Hausdorff
measure, then $K$ has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

For a singleton the assertion is immediate. Otherwise choose
distinct points $p,q\in K$. At every width $0<\delta\le |p-q|/2$
the [frontier length estimate](planar-frontier-area.md) bounds
the area of the open $\delta$-neighbourhood outside $K$ by
$9\pi\mathcal H^1(\partial K)\delta$. Apply the
[linear area criterion](planar-fixed-by-linear-area.md).
$\blacksquare$
