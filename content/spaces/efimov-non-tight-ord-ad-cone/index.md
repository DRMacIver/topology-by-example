---
name: Connected non-countably-tight Efimov compactum of supercontinuum weight under
  diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdADCone.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.EfimovNonTightOrdADCone.nontrivial
lean:
  type: TopologyByExample.EfimovNonTightOrdADCone.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 11 (van Mill)
forms:
  subject: the connected non-countably-tight Efimov compactum of supercontinuum weight
    under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Form the pointed cone $(\mathrm{AD}(X_{\mathrm{ord}}) \times Y) / (\mathrm{AD}(X_{\mathrm{ord}}) \times \{y_0\})$ over the Alexandroff duplicate of $X_{\mathrm{ord}}$ using the [connected Fedorchuk compactum](../connected-fedorchuk-compactum/index.md) $Y$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), and [connected](../../properties/connected.md), yet has [weight greater than continuum](../../properties/weight-at-most-c.md), fails the [countable chain condition](../../properties/countable-chain-condition.md), is [not countably tight](../../properties/countable-tightness.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
