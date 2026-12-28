---
name: Finite and small complements on two parts
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteCosmall.Space
  module: TopologyByExample.Spaces.CofiniteCosmall
forms:
  subject: the space with finite and small complements on two parts
---
## Definition

Let $X$ be the disjoint union of $D=\mathbb N$ and
$Y=\mathcal P(\mathbb R)$. Besides the empty set, take as open
sets all $U$ for which $D\setminus U$ is finite and
$|Y\setminus U|\le\mathfrak c$. Both bounds are preserved by
finite unions of the exceptional sets, so finite intersections
of open sets are open. Arbitrary unions are open since every
superset of a nonempty open set is open.

## Description

Each nonempty open set meets both parts since $D$ is infinite
and $|Y|>\mathfrak c$. Every proper closed set is discrete.
The size of $Y$ ensures that the space is
[completely Baire](completely-baire.md), while the cofinite
topology on $D$ prevents it from being
[well-filtered](well-filtered.md). The space has
[a small diagonal](small-diagonal.md).
