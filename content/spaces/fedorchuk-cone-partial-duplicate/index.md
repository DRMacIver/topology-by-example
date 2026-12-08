---
name: Fedorchuk cone over the partial duplicate of Fedorchuk’s compactum
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.FedorchukConePartialDuplicate.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.FedorchukConePartialDuplicate.nontrivial
lean:
  type: TopologyByExample.FedorchukConePartialDuplicate.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 19
forms:
  subject: the Fedorchuk cone over the partial duplicate of Fedorchuk’s compactum
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md), let $X$ be the [partial Alexandroff duplicate of Fedorchuk’s compactum](../fedorchuk-partial-duplicate/index.md), and let $Y$ be the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md) with basepoint $y_0 \in Y$. The **Fedorchuk cone over $X$** is the quotient $(X \times Y) / (X \times \{y_0\})$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), of [weight at most continuum](../../properties/weight-at-most-c.md), and [countably tight](../../properties/countable-tightness.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), fails the [countable chain condition](../../properties/countable-chain-condition.md), is [not completely normal](../../properties/completely-normal.md), and admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md).
