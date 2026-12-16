---
name: Cantor cube of weight $\aleph_1$
aliases: [Omega-one Cantor cube]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CantorCubeOmegaOne.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.CantorCubeOmegaOne.nontrivial
lean:
  type: TopologyByExample.CantorCubeOmegaOne.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch4Independence
forms:
  subject: the Cantor cube of weight $\aleph_1$
---
## Definition

The **Cantor cube of weight $\aleph_1$** is the product space $\{0, 1\}^{\omega_1}$, where $\{0, 1\}$ carries the discrete topology and the product carries the Tychonoff product topology.

## Description

In ZFC, $\{0, 1\}^{\omega_1}$ is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [dyadic](../../properties/dyadic.md), [separable](../../properties/separable.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), with nontrivial convergent sequences and without metrizability. Its cardinality is $2^{\aleph_1}$ (which is at most $\mathfrak{c}$ if and only if $2^{\aleph_1} = \mathfrak{c}$), it contains no copy of $\beta\mathbb{N}$ whenever $\neg\mathrm{CH}$, and it is [sequentially compact](../../properties/sequentially-compact.md) if and only if $\mathfrak{s} > \aleph_1$.
