---
name: Fedorchuk cone over the measure algebra on $2^{\mathfrak{c}}$
construction: base
requires: [diamond]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.nontrivial
lean:
  type: TopologyByExample.FedorchukConeMeasureAlgebraTwoToC.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch7Track1
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman) and Chapter 19
  - source: fremlin-1992-finite-length
    locator: Chapter 32 (measure algebras)
forms:
  subject: the Fedorchuk cone over the measure algebra on $2^{\mathfrak{c}}$
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md), let $X$ be the [Stone space of the product measure algebra on $\{0, 1\}^{2^{\mathfrak{c}}}$](../measure-algebra-two-to-c/index.md), let $Y$ be the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md), and fix a point $y_0 \in Y$. The **Fedorchuk cone over the measure algebra on $2^{\mathfrak{c}}$** is the quotient $(X \times Y) / (X \times \{y_0\})$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), satisfies the [countable chain condition](../../properties/countable-chain-condition.md), and [contains a copy of $\beta\mathbb{N}$](../../properties/contains-beta-nat.md), yet is [not separable](../../properties/separable.md), fails [weight at most continuum](../../properties/weight-at-most-c.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and is [not an F-space](../../properties/f-space.md).
