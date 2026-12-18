---
name: An infinite-order homeomorphism of a finite graph
kind: implication
hypotheses: [cw-complex, compact, dim-at-most-one, ~discrete]
conclusion: ~torsion-homeomorphism-group
status: lean
lean: TopologyByExample.FiniteGraphProfile.not_torsion
---
## Statement

A [nondiscrete](../properties/discrete.md) [compact](../properties/compact.md)
[CW-complex](../properties/cw-complex.md) of
[covering dimension at most one](../properties/dim-at-most-one.md)
admits a homeomorphism of [infinite order](../properties/torsion-homeomorphism-group.md).

## Proof

The space is a [finite graph](cw-compact-dim1-implies-finitely-many-orbits.md)
with at least one edge. Parametrise this edge by $[0,1]$ and fix both endpoints.
Map the midpoint to $1/4$ and interpolate linearly on each half. This gives an
increasing homeomorphism of the interval which descends to the graph by fixing
all the other edges and vertices. On $[0,1/2]$ it sends $t$ to $t/2$, so the
successive images of the midpoint are all distinct. $\blacksquare$
