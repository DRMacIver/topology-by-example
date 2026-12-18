---
name: Layered wedges of rationally tilted sheets
aliases: []
parameters: a set $I$
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
lean:
  binders: "(I : Type)"
  space: "TopologyByExample.SheetWedge.Layered I"
  module: TopologyByExample.Spaces.SheetWedge
forms:
  subject: a layered wedge of rationally tilted sheets
---

## Definition

Take copies of the [union of rationally tilted sheets](../../spaces/rationally-tilted-sheets/index.md)
$X$ and identify the copies of a fixed dispersion point to a single
point $p$. Require open sets to have open trace in each arm.

Index the arms by $I\times\mathbb N$. An open set containing $p$
must contain every arm in all sufficiently high layers $I\times\{n\}$
apart from at most countably many exceptional arms.

## Description

The wedge is [perfectly normal](values/perfectly-normal.md).
For uncountable $I$ it [fails countable tightness](values/countable-tightness.md).
