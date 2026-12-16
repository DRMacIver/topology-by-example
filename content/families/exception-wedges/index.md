---
name: Wedges with finite or countable exceptions
aliases: []
parameters: a set $I$, a pointed space $X$ from the two choices below and a choice of finite or countable exceptions
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: sequences, statement: '$X$ is the space of finitely supported real sequences', lean: 'b = false'}
  - {id: bernstein, statement: '$X$ is Bernstein’s connected set', lean: 'b = true'}
  - {id: cofinite, statement: 'exceptions are finite', lean: 'c = false'}
  - {id: cocountable, statement: 'exceptions are countable', lean: 'c = true'}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
lean:
  binders: "(I : Type) (b : Bool) (c : Bool)"
  space: "TopologyByExample.ExceptionWedge.Space I c (TopologyByExample.ExceptionWedge.origin b)"
  module: TopologyByExample.Spaces.ExceptionWedge
forms:
  subject: a wedge with finite or countable exceptions
---
## Definition

Choose $X$ to be the space of
[finitely supported real sequences](../../spaces/finite-support-sequences/index.md)
with the zero sequence as base point, or
[Bernstein’s connected set](../../spaces/bernstein-connected-set/index.md)
with a fixed base point. Take a point $p$ and attach one copy $X_i$ of $X$
for each $i\in I$ by identifying its base point with $p$.

An open set must have open trace on every arm $X_i$. If it contains $p$,
it must contain every arm in full except for finitely many in the **cofinite**
version or at most countably many in the **cocountable** version.
For finite intersections take the union of the exceptional sets.
For a union containing $p$, one member containing $p$ supplies enough whole arms.

## Description

With uncountably many arms these wedges are [connected](values/connected.md),
[meagre](values/second-category.md) and [completely normal](values/completely-normal.md).
The closed singleton $\{p\}$ [is not a $G_\delta$](values/perfectly-normal.md).
Finite exceptions allow a [sequence](values/frechet-urysohn.md) to approach
$p$ along distinct arms. Allowing countably many exceptions
[destroys countable tightness](values/countable-tightness.md).
