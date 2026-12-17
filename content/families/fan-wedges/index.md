---
name: Wedges of Knaster–Kuratowski fans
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
  space: "TopologyByExample.FanWedge.Wedge I c"
  module: TopologyByExample.Spaces.FanWedge
forms:
  subject: a wedge of Knaster–Kuratowski fans
---
## Definition

Take a common point $p$ and, for each $i∈I$, attach a copy of the
[Knaster–Kuratowski fan](../../spaces/knaster-kuratowski-fan/index.md)
by identifying its apex with $p$. A set is open if its trace on each
fan is open and, whenever it contains $p$, it contains every fan in
full with the following exceptions. In the **cofinite wedge** there
may be finitely many exceptions. In the **cocountable wedge** there
may be countably many.

## Description

The common apex is a [dispersion point](values/has-dispersion-point.md)
and each punctured fan is an open Baire subspace, giving
[second category](values/second-category.md). The cofinite wedge is
[Fréchet–Urysohn](values/frechet-urysohn.md). With uncountably many
fans, the cocountable wedge [fails countable tightness](values/countable-tightness.md)
and neither wedge is [first countable](values/first-countable.md).
