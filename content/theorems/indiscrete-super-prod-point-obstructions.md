---
name: Points of the double-power-continuum indiscrete product
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [~result.has-isolated-point]
  - [~result.has-closed-point]
  - [~result.homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.IndiscreteProd.point_obstructions
---
## Statement

The [double-power-continuum indiscrete product](../operators/indiscrete-super-prod.md) $X\times I_{2^{2^{\mathfrak c}}}$
has no [isolated point](../properties/has-isolated-point.md) or
[closed point](../properties/has-closed-point.md). It fails the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

All points above a given $x\in X$ belong to the same open sets and
the same closed sets. Since each such fibre has at least two points,
no singleton is open or closed. Take a
[fixed-point-free permutation](discrete-hfpp-implies-subsingleton.md)
of the second factor. Acting by this permutation in every fibre gives
a fixed-point-free homeomorphism, since every open set is preserved.
$\blacksquare$
