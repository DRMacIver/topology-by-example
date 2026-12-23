---
name: Has a generic point
role: secondary
cross_ids:
  pi-base: P000201
lean: TopologyByExample.HasGenericPoint X
lean_invariant: TopologyByExample.Homeomorph.hasGenericPoint_iff
definition_note:
  note: >-
    The formal definition requires a point that specialises to every point, or
    equivalently a dense singleton.
  lean: [TopologyByExample.HasGenericPoint.iff_dense]
forms:
  noun: a generic point
  predicate: has a generic point
  negation: has no generic point
  plural: have a generic point
  plural_negation: have no generic point
---
## Definition

A *generic point* of a space $X$ is a point $p$ such that $\{p\}$ is dense
in $X$. Thus $X$ **has a generic point** if some point belongs to every
nonempty open set.

## Motivation

Generic points are central to algebraic geometry and spectral topology, where an irreducible closed subset of a Zariski spectrum corresponds to a prime ideal that serves as its unique generic point. Any space with a generic point is [hyperconnected](hyperconnected.md) and [separable](separable.md), and in a [$T_0$](t0.md) space a generic point is unique if it exists. Conversely, [sober](sober.md) spaces are characterised by the requirement that every irreducible closed subset has a unique generic point.
