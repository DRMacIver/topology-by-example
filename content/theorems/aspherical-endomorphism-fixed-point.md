---
name: A fixed point criterion from endomorphisms of the fundamental group
kind: general
concerns:
  properties: [cw-complex, compact, path-connected, aspherical, euler-characteristic-zero, fixed-point-property]
status: lean
lean: TopologyByExample.CWComplexes.TrivialOrInner.fixedPoint
---
## Statement

Let $X$ be a path connected compact aspherical CW-complex of
nonzero Euler characteristic. If every endomorphism of $\pi_1(X)$
is trivial or inner, then $X$ has the
[fixed point property](../properties/fixed-point-property.md).

## Proof

Every continuous self-map of $X$ is
[homotopic to a constant or to the identity](aspherical-self-maps.md).
A constant map acts by zero on positive-degree homology and by the
identity in degree zero, so its Lefschetz number is $1$. The identity
has Lefschetz number $\chi(X)$. By homotopy invariance the given
self-map has nonzero Lefschetz number in both cases. The Lefschetz
fixed point theorem for compact CW-complexes now gives a fixed point.
$\blacksquare$
