---
name: Separable zero-dimensional non-countably-tight Efimov compactum under diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.EfimovNonTightSepZd.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.EfimovNonTightSepZd.nontrivial
lean:
  type: TopologyByExample.EfimovNonTightSepZd.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 11 (van Mill)
forms:
  subject: the separable zero-dimensional non-countably-tight Efimov compactum under
    diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md). Apply the splitting Parovičenko compactification construction $\mathbb{N} \cup X_{\mathrm{ord}}$ to the $\omega_1$-resolution Efimov compactification $X_{\mathrm{ord}}$ (which has weight $\aleph_1$ and no $G_\delta$-points).

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [separable](../../properties/separable.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), is [not countably tight](../../properties/countable-tightness.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
