---
name: Cantor cube of weight $2^{\mathfrak{c}}$
aliases: [Supercontinuum Cantor cube]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CantorCubeTwoToC.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.CantorCubeTwoToC.nontrivial
lean:
  type: TopologyByExample.CantorCubeTwoToC.Space
  module: TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
forms:
  subject: the Cantor cube of weight $2^{\mathfrak{c}}$
---
## Definition

Let $I = \mathcal{P}(\mathbb{R})$ be the power set of the real numbers, a set of cardinality $2^{\mathfrak{c}}$. The **Cantor cube of weight $2^{\mathfrak{c}}$** is the product space $\{0, 1\}^{I}$, where $\{0, 1\}$ carries the discrete topology and the product carries the Tychonoff product topology.

## Description

As a product of two-point discrete spaces, the Cantor cube $\{0, 1\}^{I}$ is a [dyadic](dyadic.md), [zero-dimensional](zero-dimensional.md) compact Hausdorff space. Its weight exceeds $\mathfrak{c}$, so it does [not have weight at most continuum](weight-at-most-c.md) and is therefore not separable. It [contains a copy of $\beta\mathbb{N}$](contains-beta-nat.md) as a closed subspace.
