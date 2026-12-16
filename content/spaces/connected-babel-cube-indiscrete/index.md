---
name: Product of the connected Babel cube and the indiscrete continuum
aliases:
- product of all connected finite spaces
construction:
  operator: product
  args: [connected-babel-cube, countable-power-indiscrete-pair]
lean:
  type: "TopologyByExample.ConnectedBabelCube × (ℕ → WithTopology Bool ⊤)"
  module: TopologyByExample.Spaces.SetTheoretic.Bundle11
forms:
  subject: the product of the connected Babel cube and the indiscrete continuum
---
## Definition

Give the Cartesian product of the [connected Babel cube](../connected-babel-cube/index.md)
$\mathcal{C}$ and the
[countable power of the two-point indiscrete space](../countable-power-indiscrete-pair/index.md)
$I = \{0, 1\}^{\mathbb{N}}$ the product topology. The space $I$ is the set of all sequences of
$0$s and $1$s with the indiscrete topology, so it has $\mathfrak{c}$ points and its only open sets
are $\emptyset$ and $I$.

## Description

The space is
[homeomorphic to the product of one copy of every nonempty connected finite space](results/all-connected-finite-spaces.md),
T₀ or not. Its open sets are the sets $U \times I$ with $U$ open in $\mathcal{C}$, so it is the
connected Babel cube with each point replaced by $\mathfrak{c}$ points that no open set
distinguishes.
