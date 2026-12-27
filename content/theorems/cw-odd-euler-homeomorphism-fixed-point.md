---
name: Fixed points for self-homotopy equivalences of certain compact CW complexes
kind: general
concerns:
  properties: [cw-complex, compact, euler-characteristic-zero, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.CWComplexes.fixedPoint_of_odd_euler
---
## Statement

Let $X$ be a compact [CW complex](../properties/cw-complex.md)
with odd Euler characteristic and all rational Betti numbers at most one.
Every continuous self-map of $X$ with a homotopy left inverse has
a fixed point. In particular $X$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Compact CW complexes have
[finitely generated total homology](cw-compact-implies-finitely-generated-homology.md). The
[Lefschetz number](lefschetz-number-parity.md) of such a map is odd,
so it is nonzero. The Lefschetz fixed-point theorem gives a fixed point.
For a homeomorphism the inverse supplies the required left inverse.
$\blacksquare$
