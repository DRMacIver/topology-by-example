---
name: Three closed points above a generic point
kind: general
concerns: {properties: [compact, t0, has-generic-point, dim-at-most-one, has-closed-point]}
status: lean
lean: TopologyByExample.ClosedTriple.of_dimension
---
## Statement

A compact [T₀ space](../properties/t0.md) with a
[generic point](../properties/has-generic-point.md) and
[dimension greater than one](../properties/dim-at-most-one.md)
has a [closed triple](closed-triple-embedding.md).

## Proof

Every point specialises to a closed point. Indeed, its closure
is a nonempty compact T₀ space, so contains a
[closed point](compact-t0-nonempty-implies-has-closed-point.md),
which is then closed in the whole space. If there were at most
two closed points, one member of any open cover through each
of them would cover the space. The resulting refinement would
have multiplicity at most two. Thus there are at least three,
and the generic point is a common generisation. $\blacksquare$
