---
name: Rational bouquets
aliases: []
parameters: a set $I$ and a choice of finite or countable exceptions
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: cofinite, statement: 'exceptions are finite', lean: 'c = false'}
  - {id: cocountable, statement: 'exceptions are countable', lean: 'c = true'}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
lean:
  binders: "(I : Type) (c : Bool)"
  space: "TopologyByExample.RationalBouquet.Space I c"
  module: TopologyByExample.Spaces.RationalBouquet
forms:
  subject: a rational bouquet
---
## Definition

Take the disjoint union of copies $L_i$ of the
[rational line](../../spaces/rationals/index.md), one for each $i\in I$,
and add a point $\infty$. A set is open if it has open trace on each $L_i$
and, whenever it contains $\infty$, contains all of $L_i$ for all but
finitely many $i$ in the **cofinite** version or all but countably many
$i$ in the **cocountable** version. Finite intersections preserve the
condition at $\infty$ by taking the union of the exceptional index sets.
Arbitrary unions preserve it because any one open set containing $\infty$
already supplies the required lines.

## Description

Both versions are [completely normal](values/completely-normal.md) and
[Lindelöf](values/lindelof.md). For uncountable $I$ they are
[meagre](values/second-category.md) and
[fail perfect normality](values/perfectly-normal.md).
The cofinite version is [Fréchet–Urysohn](values/frechet-urysohn.md)
and [σ-compact](values/sigma-compact.md). With countable exceptions and
uncountably many lines, even [countable tightness](values/countable-tightness.md)
fails and [no countable compact cover exists](values/not-sigma-compact.md).
