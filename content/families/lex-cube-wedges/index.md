---
name: Compact wedges of lexicographic Hilbert cubes
aliases: []
parameters: a set $I$
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
lean:
  binders: "(I : Type)"
  space: "TopologyByExample.ExceptionWedge.Space I false TopologyByExample.LexCubeWedge.origin"
  module: TopologyByExample.Spaces.LexCubeWedge
forms:
  subject: a compact wedge of lexicographic Hilbert cubes
---
## Definition

For each $i\in I$ take a copy of the
[lexicographic Hilbert cube](../../spaces/lexicographic-hilbert-cube/index.md).
Identify their minima to form a common point $p$. Call the copies the
arms. The common point is present even if $I$ is empty.
A set is open when its trace in each arm is open and, if it contains
$p$, it contains all but finitely many arms in their entirety.

## Description

No matter how many arms there are, the wedge is
[compact](values/compact.md) and [Fréchet–Urysohn](values/frechet-urysohn.md).
With uncountably many arms it [fails first countability](values/first-countable.md)
at the common point.
