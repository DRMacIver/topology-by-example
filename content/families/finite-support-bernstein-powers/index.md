---
name: Finite-support Bernstein powers
aliases: []
parameters: a set $I$
conditions:
  - {id: uncountable, statement: '$I$ is uncountable', lean: Uncountable I}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
  - {id: large, statement: '$|I|>2^{\mathfrak c}$', lean: '2 ^ Cardinal.continuum < Cardinal.mk I'}
lean:
  binders: "(I : Type)"
  space: "↥(TopologyByExample.FiniteBernsteinPower I)"
  module: TopologyByExample.Spaces.FiniteBernsteinPower
forms:
  subject: a finite-support Bernstein power
---
## Definition

Fix a point $o$ in [Bernstein’s connected set](../../spaces/bernstein-connected-set/index.md)
$B$. For a set $I$, take the subspace of $B^I$ consisting of the functions
$x$ whose support $\{i\in I:x(i)\ne o\}$ is finite. Write $\mathbf o$ for
the constant function with value $o$.

## Description

Any two points lie in a [connected finite subproduct](values/connected.md).
Yet [every path is constant](values/totally-path-disconnected.md).
These spaces are [Lindelöf](values/lindelof.md),
[locally connected](values/locally-connected.md) and
[Fréchet–Urysohn](values/frechet-urysohn.md). For uncountable $I$
they are [nonseparable](values/separable.md) despite satisfying the
[countable chain condition](values/countable-chain-condition.md).
