---
name: Connected separable non-hereditarily-separable countably tight Efimov compactum
  under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.FedorchukParovicenkoCone.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.FedorchukParovicenkoCone.nontrivial
lean:
  type: TopologyByExample.FedorchukParovicenkoCone.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 11 (van Mill)
forms:
  subject: the connected separable non-hereditarily-separable countably tight Efimov
    compactum under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md), let $K$ be the [separable non-hereditarily-separable countably tight Efimov compactum](../fedorchuk-parovicenko-zd/index.md), and let $Y$ be the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md) with basepoint $y_0 \in Y$. Form the pointed cone $(K \times Y) / (K \times \{y_0\})$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [separable](../../properties/separable.md), of [weight at most continuum](../../properties/weight-at-most-c.md), and [countably tight](../../properties/countable-tightness.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), is [not hereditarily separable](../../properties/hereditarily-separable.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
