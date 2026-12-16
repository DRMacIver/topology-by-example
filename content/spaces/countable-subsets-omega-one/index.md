---
name: Countable subsets of ω₁
aliases: []
construction: base
lean:
  type: TopologyByExample.CountableSubsetsOmegaOne
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle12
forms:
  subject: the space of countable subsets of ω₁
---
## Definition

The points are the countable subsets of the [first uncountable ordinal](../omega-one/index.md)
$\omega_1$. For a point $x$ and $\alpha < \omega_1$ let
$$N(x, \alpha) = \{y : y \cap [0, \alpha] = x \cap [0, \alpha]\}.$$
The sets $N(x, \alpha)$ form a base for the topology: two points are close when they agree on a
long initial segment of $\omega_1$.

## Description

Each $N(x, \alpha)$ is clopen, so the space is [zero-dimensional](zero-dimensional.md); it is
[T₁](t1.md), and [countably metacompact](countably-metacompact.md). Its
[product with ω₁](../countable-subsets-omega-one-times-omega-one/index.md) is not countably
metacompact.
