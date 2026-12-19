---
name: CW structures on compact Hausdorff groups with countable dispersion and infinite fundamental group
kind: implication
hypotheses: [t2, admits-topological-group-structure, has-countable-dispersion-set, ~finite-fundamental-group, compact]
conclusion: cw-complex
status: lean
lean: TopologyByExample.DispersionCosets.compact_cw
---
## Statement

A [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and an [infinite fundamental group at some point](../properties/finite-fundamental-group.md)
is a [CW-complex](../properties/cw-complex.md).

## Proof

The group is homeomorphic to a
[finite disjoint sum of circles](dispersion-group-compact-circles.md).
Give [each circle](../spaces/circle/cw-complex.md) one $0$-cell and one $1$-cell.
These cells give a [CW structure on the sum](sum-cw-complex.md). $\blacksquare$
