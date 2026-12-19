---
name: Convergent bouquet of cubes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CubeBouquet
  module: TopologyByExample.Spaces.CubeBouquet
forms:
  subject: the convergent bouquet of cubes
---
## Definition

Index the coordinates of $[0,1]^{\mathbb{N} \times \mathbb{N}}$ by pairs $(m, j)$, and give it the product
topology. For each $m$, the **$m$-th cube** $C_m$ is the set of points whose coordinates vanish outside
$\{(m, j) : j < m\}$; it is a copy of $[0,1]^m$. The convergent bouquet of cubes is the union
$$
X = \bigcup_{m \in \mathbb{N}} C_m
$$
with the subspace topology. Any two of the cubes meet only at the origin $0$, and every neighbourhood
of $0$ contains all but finitely many of the cubes, since a basic neighbourhood restricts only
finitely many coordinates.

## Description

This space is [compact](compact.md) and [metrizable](metrizable.md). It is
[contractible](contractible.md) and [locally connected](locally-connected.md), has the
[fixed-point property](fixed-point-property.md), and the origin is a [cut point](has-cut-point.md).
It contains a cube of every dimension, so it is [not finite-dimensional](finite-dimensional.md), but
it is a countable union of cubes and therefore [countable-dimensional](countable-dimensional.md).
It is [not rigid](rigid.md).
