---
name: Pseudocompact extension of the Higman ray
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PseudoRay.Points
  module: TopologyByExample.Spaces.PseudoRay
forms:
  subject: the pseudocompact extension of the Higman ray
---
## Definition

Let $Y$ be the [Higman ray](../higman-ray/index.md) and let $o$ be the
point where the first complex is attached at zero. Adjoin a disjoint set
$D$ indexed by the real numbers. A subset $U$ of $X=Y\cup D$ is open if

1. $U\cap Y$ is open in $Y$,
2. if $o\in U$ then $D\subseteq U$, and
3. if $U$ meets $Y$ then $D\setminus U$ is countable.

## Description

The [isolated points](has-isolated-point.md) in $D$ form a dense set.
Every continuous real function is [constant](strongly-connected.md),
so $X$ is pseudocompact. Yet the extension preserves the
[acyclicity](acyclic.md) of the ray and its
[infinitely generated fundamental group](finitely-generated-fundamental-group.md).
