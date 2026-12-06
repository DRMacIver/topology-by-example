---
name: Cantor cube of weight $\mathfrak{c}$
aliases: [Continuum Cantor cube]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CantorCubeContinuum.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.CantorCubeContinuum.nontrivial
lean:
  type: TopologyByExample.CantorCubeContinuum.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
forms:
  subject: the Cantor cube of weight $\mathfrak{c}$
---
## Definition

The **Cantor cube of weight $\mathfrak{c}$** is the product space $\{0, 1\}^{\mathbb{R}}$, where $\{0, 1\}$ carries the discrete topology and the product carries the Tychonoff product topology.

## Description

As a product of two-point discrete spaces indexed by a set of size $\mathfrak{c}$, the cube $\{0, 1\}^{\mathbb{R}}$ is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [dyadic](../../properties/dyadic.md), [separable](../../properties/separable.md), and of [weight at most continuum](../../properties/weight-at-most-c.md). It [contains a copy of $\beta\mathbb{N}$](../../properties/contains-beta-nat.md) and has cardinality $2^{\mathfrak{c}}$.
