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
