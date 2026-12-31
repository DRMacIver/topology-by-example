---
name: Giant Cantor cube
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.GiantCantorCube.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.GiantCantorCube.nontrivial
lean:
  type: TopologyByExample.GiantCantorCube.Space
  module: TopologyByExample.Spaces.FrontierSpaces
forms:
  subject: the giant Cantor cube
---
## Definition

Let $I = \mathcal{P}(\mathcal{P}(\mathbb{R}))$, a set of cardinality $2^{2^{\mathfrak{c}}} > 2^{\mathfrak{c}}$. The **giant Cantor cube** is the product space $\{0, 1\}^{I}$, where $\{0, 1\}$ has the discrete topology and the product carries the Tychonoff product topology.

## Description

This is a [compact](compact.md), [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md) space that [admits a topological group structure](admits-topological-group-structure.md), is [bihomogeneous](bihomogeneous.md), and satisfies the [countable chain condition](countable-chain-condition.md). It does not have [density at most continuum](density-at-most-c.md), [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md), [countable tightness](countable-tightness.md), or the [sequential](sequential.md) property.
