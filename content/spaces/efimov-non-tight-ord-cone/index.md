---
name: Connected non-countably-tight Efimov compactum of weight continuum under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdCone.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdCone.nontrivial
lean:
  type: TopologyByExample.EfimovNonTightOrdCone.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 11 (van Mill)
forms:
  subject: the connected non-countably-tight Efimov compactum of weight continuum
    under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Form the pointed cone $(X_{\mathrm{ord}} \times Y) / (X_{\mathrm{ord}} \times \{y_0\})$ over the $\omega_1$-resolution Efimov compactification $X_{\mathrm{ord}}$ using the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md) $Y$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), fails the [countable chain condition](../../properties/countable-chain-condition.md), is [not countably tight](../../properties/countable-tightness.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
