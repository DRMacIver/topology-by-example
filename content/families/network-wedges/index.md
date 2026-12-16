---
name: Wedges of sine continuum networks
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
  space: "TopologyByExample.ExceptionWedge.Space I c TopologyByExample.NetworkWedge.origin"
  module: TopologyByExample.Spaces.NetworkWedge
forms:
  subject: a wedge of sine continuum networks
---
## Definition

Fix a point in the [sine continuum network](../../spaces/sine-continuum-network/index.md).
Take one copy of the network for each $i\in I$ and identify the chosen
points to form a common point $p$. Call the copies the arms.
A set is open if its trace on each arm is open and, whenever the set
contains $p$, it contains every arm outside an exceptional family.
The exceptional family must be finite in the **cofinite** version
and may be countable in the **cocountable** version.

## Description

Each arm has a countable dispersion set. With uncountably many arms
[no countable set disperses the wedge](values/has-countable-dispersion-set.md).
Both topologies give a [locally connected](values/locally-connected.md)
space in which [every path is constant](values/totally-path-disconnected.md).
The cofinite topology gives a [Fréchet–Urysohn space](values/frechet-urysohn.md).
Allowing countably many exceptions makes
[countable tightness fail](values/countable-tightness.md) when $I$ is uncountable.
