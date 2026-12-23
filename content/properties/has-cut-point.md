---
name: Has a cut point
aliases: []
role: secondary
cross_ids:
  pi-base: P000204
lean: TopologyByExample.HasCutPoint X
lean_invariant: TopologyByExample.Homeomorph.hasCutPoint_iff
forms:
  noun: a cut point
  predicate: has a cut point
  negation: has no cut point
  plural: have a cut point
  plural_negation: have no cut point
---
## Definition

A point $p$ of a space $X$ is a **cut point** if $X$ is
[connected](connected.md) and $X \setminus \{p\}$ is disconnected in the
subspace topology. A space **has a cut point** if it contains such a point.

## Motivation

Cut points distinguish connected spaces in an elementary way, because a homeomorphism carries cut points to cut points. The [unit interval](../spaces/unit-interval/index.md) has cut points, while the [circle](../spaces/circle/index.md) and the [sphere](../spaces/sphere/index.md) have none, so the interval is not homeomorphic to either. No [compact homogeneous](../theorems/compact-homogeneous-implies-no-cut-point.md) space has a cut point. In a [cut-point space](../theorems/cut-point-space-implies-has-cut-point.md) every point is one.
