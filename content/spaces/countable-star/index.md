---
name: Countable star
aliases: [countable CW-star, countable wedge of unit intervals]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWStar.nonempty}
lean:
  type: "TopologyByExample.CountableStar"
  module: TopologyByExample.Spaces.CWComplexes.Bundle03
forms:
  subject: the countable star
---
## Definition

The **countable star** is the wedge $\bigvee_{n \in \mathbb{N}} [0, 1]$ of countably many copies of the unit interval joined at $0$, equipped with the weak (inductive-limit) topology in which a set is open if and only if its preimage along each spoke inclusion $[0, 1] \hookrightarrow X$ is open.

## Description

The countable star is a $1$-dimensional [CW-complex](cw-complex.md) with [covering dimension at most one](dim-at-most-one.md) and [separable](separable.md) via rational points on the countably many spokes. Radial contraction along every spoke simultaneously shows that it is [contractible](contractible.md) and [admits an H-space structure](h-space.md), while a spoke-retraction intermediate-value argument gives the [fixed-point property](fixed-point-property.md).

Every compact subset meets only finitely many open spokes, so the central vertex has no compact neighbourhood and the space is [not locally compact](locally-compact.md). Any autohomeomorphism fixes the central vertex and permutes the spokes bijectively, leaving three orbits (the centre, the tips, and the open spoke interiors) and hence [finitely many orbits](finitely-many-orbits.md). Locking finitely many spokes in the compact-open topology reduces composition and inversion on any compact set to a compact finite sub-star, so the autohomeomorphism group is a [compact-open topological homeomorphism group](compact-open-homeo-group.md).
