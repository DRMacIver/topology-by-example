---
name: Tychonoff cube of weight $\aleph_1$
aliases: [Omega-one Tychonoff cube]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.TychonoffCubeOmegaOne.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.TychonoffCubeOmegaOne.nontrivial
lean:
  type: TopologyByExample.TychonoffCubeOmegaOne.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch4Independence
forms:
  subject: the Tychonoff cube of weight $\aleph_1$
---
## Definition

The **Tychonoff cube of weight $\aleph_1$** is the product space $[0, 1]^{\omega_1}$ equipped with the Tychonoff product topology.

## Description

In ZFC, $[0, 1]^{\omega_1}$ is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [dyadic](../../properties/dyadic.md), [separable](../../properties/separable.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), without metrizability. Its cardinality is $\mathfrak{c}^{\aleph_1} = 2^{\aleph_1}$, it avoids $\beta\mathbb{N}$ under $\neg\mathrm{CH}$, and it is [sequentially compact](../../properties/sequentially-compact.md) if and only if $\mathfrak{s} > \aleph_1$.
