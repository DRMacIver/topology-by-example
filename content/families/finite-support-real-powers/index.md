---
name: Finite-support real powers
aliases: []
parameters: a set $I$
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
lean:
  binders: "(I : Type)"
  space: "↥(TopologyByExample.FiniteRealPower I)"
  module: TopologyByExample.Spaces.FiniteRealPower
forms:
  subject: a finite-support real power
---
## Definition

For a set $I$, let $E(I)$ consist of the functions $x:I\to\mathbb R$
whose support $\{i:x(i)\ne 0\}$ is finite. Give $E(I)$ the subspace topology
from the product $\mathbb R^I$. Basic neighbourhoods restrict finitely many
coordinates to open intervals.

## Description

These spaces are [σ-compact](values/sigma-compact.md) and
[Fréchet–Urysohn](values/frechet-urysohn.md) for every index set.
For uncountable $I$ they satisfy the
[countable chain condition](values/countable-chain-condition.md)
but are [nonseparable](values/separable.md).
