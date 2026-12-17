---
name: Layered wedges
aliases: []
parameters: a set $I$, a pointed space $X$ from the two choices below
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: sequences, statement: '$X$ is the space of finitely supported real sequences', lean: 'b = false'}
  - {id: bernstein, statement: '$X$ is Bernstein’s connected set', lean: 'b = true'}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
lean:
  binders: "(I : Type) (b : Bool)"
  space: "TopologyByExample.LayeredWedge.Wedge I (TopologyByExample.ExceptionWedge.origin b)"
  module: TopologyByExample.Spaces.LayeredWedge
forms:
  subject: a layered wedge
---

## Definition

Choose $X$ to be the space of
[finitely supported real sequences](../../spaces/finite-support-sequences/index.md)
pointed at zero or [Bernstein’s connected set](../../spaces/bernstein-connected-set/index.md)
with a fixed base point. Take copies of $X$ indexed by $I\times\mathbb N$,
identifying all base points to a single point $p$. The copies indexed
by $I\times\{n\}$ form layer $n$.

An open set has open trace on each copy. If it contains $p$, there must
also be an $N$ such that it contains every copy in layers $n\ge N$
in full, with at most countably many exceptional copies in those layers.

## Description

Moving the cutoff $N$ allows one to express $\{p\}$ as a countable
intersection of open sets, a step in proving
[perfect normality](values/perfectly-normal.md). The countable
exceptions make it possible to avoid any countable part of a set
accumulating at $p$ along distinct arms. For uncountable $I$ the
space [fails countable tightness](values/countable-tightness.md).
