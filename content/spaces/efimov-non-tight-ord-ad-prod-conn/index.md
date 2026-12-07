---
name: Disconnected non-zero-dimensional non-countably-tight Efimov compactum of supercontinuum
  weight under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdADProdConn.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdADProdConn.nontrivial
lean:
  type: TopologyByExample.EfimovNonTightOrdADProdConn.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 11 (van Mill)
forms:
  subject: the disconnected non-zero-dimensional non-countably-tight Efimov compactum
    of supercontinuum weight under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Form the product $\mathrm{AD}(X_{\mathrm{ord}}) \times Y$ of the Alexandroff duplicate of $X_{\mathrm{ord}}$ with the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md).

## Description

This space is [compact](../../properties/compact.md) and [Hausdorff](../../properties/t2.md), yet is [not connected](../../properties/connected.md), [not zero-dimensional](../../properties/zero-dimensional.md), has [weight greater than continuum](../../properties/weight-at-most-c.md), fails the [countable chain condition](../../properties/countable-chain-condition.md), is [not countably tight](../../properties/countable-tightness.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
