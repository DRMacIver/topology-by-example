---
name: 'Compact complements on the punctured Fedorchuk compactum'
construction: base
requires: [diamond]
lean:
  type: TopologyByExample.PuncturedFedorchuk.CoSpace required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorff.Bundle07
forms:
  subject: 'the compact-complement space of the punctured Fedorchuk compactum'
---
## Definition

Assume [diamond](../../axioms/diamond.md). Let $Y$ be the [punctured Fedorchuk compactum](../punctured-fedorchuk/index.md). On its underlying set take as open sets the empty set and all complements of compact subsets of $Y$. Write $Z$ for this space.

## Description

The [compact subsets](coherent.md) of $Z$ are precisely the closed subsets of $Y$. Some are [not closed](kc-space.md) in $Z$, though [sequences have exactly the same limits](sequentially-discrete.md) in both topologies.
