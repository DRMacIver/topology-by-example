---
name: Wedges of rationally tilted sheets
aliases: []
parameters: an index set $I$ and a choice of finite or countable exceptions
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: cofinite, statement: 'exceptions are finite', lean: 'c = false'}
  - {id: cocountable, statement: 'exceptions are countable', lean: 'c = true'}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
lean:
  binders: "(I : Type) (c : Bool)"
  space: "TopologyByExample.SheetWedge.Wedge I c"
  module: TopologyByExample.Spaces.SheetWedge
forms:
  subject: a wedge of rationally tilted sheets
---
## Definition

Take copies of the [union of rationally tilted sheets](../../spaces/rationally-tilted-sheets/index.md)
$X$ and identify the copies of a fixed dispersion point to a single
point $p$. Require open sets to have open trace in each arm.

Index the arms by $I$. An open set containing $p$ must contain
all arms in full apart from finitely many in the cofinite version
or countably many in the cocountable version.

## Description

The wedge is [meagre](values/second-category.md) in both cases.
With finite exceptions it is [Fréchet–Urysohn](values/frechet-urysohn.md).
With countable exceptions and uncountably many arms it
[fails countable tightness](values/countable-tightness.md).
