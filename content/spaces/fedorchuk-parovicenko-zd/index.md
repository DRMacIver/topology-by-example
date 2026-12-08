---
name: Separable non-hereditarily-separable countably tight Efimov compactum under
  diamond
construction: base
requires:
- diamond
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.FedorchukParovicenkoZd.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.FedorchukParovicenkoZd.nontrivial
lean:
  type: TopologyByExample.FedorchukParovicenkoZd.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorffBatch8EfimovDiversity2
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 11 (van Mill)
forms:
  subject: the separable non-hereditarily-separable countably tight Efimov compactum
    under diamond
---
## Definition

Assume [the diamond principle](../../axioms/diamond.md) and let $Y$ be the partial stalk duplicate of [Fedorchuk’s compactum](../fedorchuk-compactum/index.md) along a subset of cardinality $\aleph_1$. Using a splitting Parovičenko Boolean embedding of $\mathrm{Clopen}(Y)$ into $\mathcal{P}(\mathbb{N})/\mathrm{fin}$ (possible under CH because $Y$ has weight $\aleph_1$ and no $G_\delta$-points), form the zero-dimensional compactification $\mathbb{N} \cup Y$ in which every infinite subset of $\mathbb{N}$ is split by a clopen set.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [separable](../../properties/separable.md), of [weight at most continuum](../../properties/weight-at-most-c.md), and [countably tight](../../properties/countable-tightness.md), yet has [cardinality greater than continuum](../../properties/cardinality-at-most-c.md), is [not hereditarily separable](../../properties/hereditarily-separable.md), [not completely normal](../../properties/completely-normal.md), admits [no nontrivial convergent sequence](../../properties/has-nontrivial-convergent-sequence.md), and [does not contain $\beta\mathbb{N}$](../../properties/contains-beta-nat.md).
