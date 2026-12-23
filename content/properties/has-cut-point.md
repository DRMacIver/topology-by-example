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

Cut points are a basic topological invariant used to distinguish [connected](connected.md) spaces that look similar locally, such as the real line or an interval (which have cut points) from the circle or higher-dimensional spheres (which do not). They play a central role in continuum theory and the study of dendrites and trees, where the structure of cut points and non-cut points determines much of the global geometry. Having a cut point is weakened from [having a dispersion point](has-dispersion-point.md) and from being a [cut-point space](cut-point-space.md), in which every point is a cut point.
