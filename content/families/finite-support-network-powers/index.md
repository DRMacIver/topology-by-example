---
name: Finite-support network powers
aliases: []
parameters: a set $I$
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
lean:
  binders: "(I : Type)"
  space: "↥(TopologyByExample.FiniteNetworkPower I)"
  module: TopologyByExample.Spaces.FiniteNetworkPower
forms:
  subject: a finite-support network power
---
## Definition

Fix a point $o$ in the [sine continuum network](../../spaces/sine-continuum-network/index.md)
$B$. Inside $B^I$ take the subspace of functions $x$ for which
$\{i\in I:x(i)\ne o\}$ is finite. Write $\mathbf o$ for the constant
function with value $o$.

## Description

The powers are [locally connected](values/locally-connected.md) and
[totally path disconnected](values/totally-path-disconnected.md).
They are [σ-compact](values/sigma-compact.md) even for uncountable
index sets, when they also satisfy the
[countable chain condition](values/countable-chain-condition.md)
and [fail to be separable](values/separable.md).
