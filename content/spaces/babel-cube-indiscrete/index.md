---
name: Product of the Babel cube and the indiscrete continuum
aliases:
- product of all finite spaces
construction:
  operator: product
  args: [babel-cube, countable-power-indiscrete-pair]
lean:
  type: "TopologyByExample.BabelCube × (ℕ → WithTopology Bool ⊤)"
  module: TopologyByExample.Spaces.SetTheoretic.Bundle11
forms:
  subject: the product of the Babel cube and the indiscrete continuum
---
## Definition

Give the Cartesian product of the [Babel cube](../babel-cube/index.md) $\mathcal{B}$ and the
[countable power of the two-point indiscrete space](../countable-power-indiscrete-pair/index.md)
$I = \{0, 1\}^{\mathbb{N}}$ the product topology. The space $I$ is the set of all sequences of
$0$s and $1$s with the indiscrete topology, so it has $\mathfrak{c}$ points and its only open sets
are $\emptyset$ and $I$.

## Description

The space is
[homeomorphic to the product of one copy of every nonempty finite space](results/all-finite-spaces.md),
T₀ or not. Its open sets are the sets $U \times I$ with $U$ open in $\mathcal{B}$, so it is the
Babel cube with each point replaced by $\mathfrak{c}$ points that no open set distinguishes.
