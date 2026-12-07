---
name: Fedorchuk cone over $\beta\mathbb{N}$
construction: base
requires: [diamond]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.FedorchukConeBetaNat.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.FedorchukConeBetaNat.nontrivial
lean:
  type: TopologyByExample.FedorchukConeBetaNat.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch7Track1
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 7 (Roitman) and Chapter 19
forms:
  subject: the Fedorchuk cone over $\beta\mathbb{N}$
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md), let $Y$ be the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md), and fix a point $y_0 \in Y$. The **Fedorchuk cone over $\beta\mathbb{N}$** is the quotient space $(\beta\mathbb{N} \times Y) / (\beta\mathbb{N} \times \{y_0\})$ obtained by collapsing the closed fibre $\beta\mathbb{N} \times \{y_0\}$ to a single apex point.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [separable](../../properties/separable.md), of [weight at most continuum](../../properties/weight-at-most-c.md), satisfies the [countable chain condition](../../properties/countable-chain-condition.md), and [contains a copy of $\beta\mathbb{N}$](../../properties/contains-beta-nat.md), yet admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md) and is [not an F-space](../../properties/f-space.md).
