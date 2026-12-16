---
name: Spaces with Euler characteristic zero have finitely many path components
kind: general
concerns:
  properties: [euler-characteristic-zero, path-connected, open-components]
status: lean
lean: TopologyByExample.EulerComponents.finite_components
---
## Statement

A space with [Euler characteristic zero](../properties/euler-characteristic-zero.md)
has only finitely many path components.

## Proof

By hypothesis $H_0(X;\mathbb Q)$ is finite-dimensional.
Its basis indexed by the path components of $X$ must be finite.
$\blacksquare$
