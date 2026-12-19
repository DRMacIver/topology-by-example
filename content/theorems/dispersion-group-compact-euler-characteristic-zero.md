---
name: Vanishing Euler characteristic for compact Hausdorff groups with countable dispersion and infinite fundamental group
kind: implication
hypotheses: [t2, admits-topological-group-structure, has-countable-dispersion-set, ~finite-fundamental-group, compact]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.DispersionCosets.compact_euler
---
## Statement

A [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and an [infinite fundamental group at some point](../properties/finite-fundamental-group.md)
has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

The group is homeomorphic to a
[finite disjoint sum of circles](dispersion-group-compact-circles.md).
Each circle has [Euler characteristic zero](../spaces/circle/euler-characteristic-zero.md),
so the same holds for the [disjoint sum](sum-euler-characteristic-zero.md). $\blacksquare$
