---
name: Countable dispersion sets in finite graphs
kind: implication
hypotheses: [cw-complex, compact, dim-at-most-one]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.FiniteGraphProfile.dispersion
---
## Statement

Every [compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md)
of [covering dimension at most one](../properties/dim-at-most-one.md) has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Represent the space as a [finite graph](cw-compact-dim1-implies-finitely-many-orbits.md).
Delete the vertices and a countable dense subset of each open edge. The deleted
set is countable. In the complement of the vertices, each open edge is both
open and closed, so a nonempty connected set missing the deleted points lies
in a single open edge. In interval coordinates it contains every point between
any two of its points. Two distinct points would therefore force it to meet
the deleted dense set. $\blacksquare$
