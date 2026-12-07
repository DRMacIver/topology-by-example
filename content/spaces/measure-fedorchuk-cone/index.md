---
name: Connected measure-carrying non-separable Efimov compactum under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.MeasureFedorchukCone.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.MeasureFedorchukCone.nontrivial
lean:
  type: TopologyByExample.MeasureFedorchukCone.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch9MeasureFedorchuk
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 22
forms:
  subject: the connected measure-carrying non-separable Efimov compactum under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Form the pointed cone $(Z \times Y) / (Z \times \{y_0\})$, where $Z$ is the zero-dimensional measure-carrying non-separable Efimov compactum from the [measure-carrying Efimov product](../measure-fedorchuk-zd-prod/index.md) and $Y$ is the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md).

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), of [weight at most continuum](../../properties/weight-at-most-c.md), satisfies the [countable chain condition](../../properties/countable-chain-condition.md), and is [countably tight](../../properties/countable-tightness.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), is [not separable](../../properties/separable.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
