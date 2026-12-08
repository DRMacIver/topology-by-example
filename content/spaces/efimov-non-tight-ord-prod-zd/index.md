---
name: Zero-dimensional non-countably-tight Efimov compactum of weight continuum under
  diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdProdZd.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdProdZd.nontrivial
lean:
  type: TopologyByExample.EfimovNonTightOrdProdZd.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 11 (van Mill)
forms:
  subject: the zero-dimensional non-countably-tight Efimov compactum of weight continuum
    under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Construct an $\omega_1$-chain of compact clopen zero-dimensional Efimov spaces $L_\alpha$ by adjoining copies of [Fedorchuk’s compactum](../fedorchuk-compactum/index.md) at successor stages and resolving a splitting Parovičenko compactification of $\mathbb{N}$ at countable limit stages; let $X_{\mathrm{ord}}$ be the one-point compactification of $\bigcup_{\alpha < \omega_1} L_\alpha$, and form the product $X_{\mathrm{ord}} \times F_\diamondsuit$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), fails the [countable chain condition](../../properties/countable-chain-condition.md), is [not countably tight](../../properties/countable-tightness.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
