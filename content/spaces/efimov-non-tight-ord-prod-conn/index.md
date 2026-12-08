---
name: Disconnected non-zero-dimensional non-countably-tight Efimov compactum of weight
  continuum under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdProdConn.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdProdConn.nontrivial
lean:
  type: TopologyByExample.EfimovNonTightOrdProdConn.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 11 (van Mill)
forms:
  subject: the disconnected non-zero-dimensional non-countably-tight Efimov compactum
    of weight continuum under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Form the product $X_{\mathrm{ord}} \times Y$, where $X_{\mathrm{ord}}$ is the $\omega_1$-resolution one-point compactification from the [zero-dimensional non-countably-tight Efimov compactum](../efimov-non-tight-ord-prod-zd/index.md) and $Y$ is the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md).

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not connected](../../properties/connected.md), [not zero-dimensional](../../properties/zero-dimensional.md), has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), fails the [countable chain condition](../../properties/countable-chain-condition.md), is [not countably tight](../../properties/countable-tightness.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
