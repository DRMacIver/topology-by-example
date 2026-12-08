---
name: Zero-dimensional non-countably-tight Efimov compactum of supercontinuum weight
  under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdADProdZd.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdADProdZd.nontrivial
lean:
  type: TopologyByExample.EfimovNonTightOrdADProdZd.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 11 (van Mill)
forms:
  subject: the zero-dimensional non-countably-tight Efimov compactum of supercontinuum
    weight under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Form the product $\mathrm{AD}(X_{\mathrm{ord}}) \times F_\diamondsuit$ of the Alexandroff duplicate of the $\omega_1$-resolution Efimov compactification $X_{\mathrm{ord}}$ with [Fedorchuk’s compactum](../fedorchuk-compactum/index.md).

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), and [zero-dimensional](../../properties/zero-dimensional.md), yet has [weight greater than continuum](../../properties/weight-at-most-c.md), fails the [countable chain condition](../../properties/countable-chain-condition.md), is [not countably tight](../../properties/countable-tightness.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
