---
name: 'A small countably compact subspace of Fedorchuk’s compactum'
construction: base
requires: [diamond]
lean:
  type: TopologyByExample.SmallFedorchuk.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorff.Bundle13
forms:
  subject: 'the small Fedorchuk subspace'
---
## Definition

Assume [diamond](../../axioms/diamond.md). Choose an infinite countably compact subspace of cardinality at most $\mathfrak c$ in [Fedorchuk’s compactum](../fedorchuk-compactum/index.md). To see that one exists, take a countably infinite subset of [Fedorchuk’s compactum](../fedorchuk-compactum/index.md) and a cluster point for every sequence in the compactum. Close the chosen subset under this operation of taking the designated cluster point. This gives a countably compact subspace. Its elements are evaluations of well-founded trees with leaves labelled by the countable starting set and countably many children at each internal node. Grafting the trees for a sequence below a fresh root produces its designated cluster point. Such trees can be coded on the countable set of finite sequences of natural numbers, so there are at most $\mathfrak c$ points.

## Description

The resulting space is both [countably compact](countably-compact.md) and [anticompact](anticompact.md). It inherits [countable tightness](countable-tightness.md).
