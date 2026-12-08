---
name: Measure-carrying non-separable zero-dimensional Efimov product under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.MeasureFedorchukZdProd.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.MeasureFedorchukZdProd.nontrivial
lean:
  type: TopologyByExample.MeasureFedorchukZdProd.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch9MeasureFedorchuk
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 22
forms:
  subject: the measure-carrying non-separable zero-dimensional Efimov product under
    diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Inside $(2^\omega)^{\omega_1}$, interleave positive-measure two-valued splittings (on even stages, avoiding earlier base fibres and earlier odd split fibres) with Fedorchuk single-point Cantor splittings (on odd stages) while propagating a strictly positive finitely additive clopen probability content, yielding a zero-dimensional countably tight non-separable ccc Efimov compactum $Z$. The space is the product $Z \times F_\diamondsuit$ with [Fedorchuk’s compactum](../fedorchuk-compactum/index.md).

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), of [weight at most continuum](../../properties/weight-at-most-c.md), satisfies the [countable chain condition](../../properties/countable-chain-condition.md), and is [countably tight](../../properties/countable-tightness.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), is [not separable](../../properties/separable.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
