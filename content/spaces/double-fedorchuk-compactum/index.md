---
name: 'The Fedorchuk compactum with a point doubled'
construction: base
requires: [diamond]
lean:
  type: TopologyByExample.DoubleFedorchuk.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorff.Bundle13
forms:
  subject: 'the doubled Fedorchuk compactum'
---
## Definition

Assume [diamond](../../axioms/diamond.md). Choose a nonisolated point $p$ of the [Fedorchuk compactum](../fedorchuk-compactum/index.md). Take the quotient of the disjoint sum of two copies by identifying corresponding points other than $p$. Such a point exists since an infinite discrete space is not countably compact.

## Description

Each sheet embeds as an open subspace. The two copies of $p$ have no disjoint neighbourhoods since the intersection of two neighbourhoods of $p$ in the original space contains a point other than $p$.
