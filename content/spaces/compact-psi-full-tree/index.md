---
name: One-point compactification of the Ψ-space of all binary branches
construction:
  operator: one-point-compactification
  args: [psi-full-tree]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint TopologyByExample.PsiPartitions.FullTree.Ground
  module: TopologyByExample.Spaces.CompactPsiFullTree
forms:
  subject: the compactified Ψ-space of all binary branches
---
## Definition

Take the [one-point compactification](../../operators/one-point-compactification.md)
of the [Ψ-space of all binary branches](../psi-full-tree/index.md).
At the added point $\infty$ use complements of compact closed subsets
of the Ψ-space as a neighbourhood base.

## Description

The space distinguishes [strong Fréchet selection](strongly-frechet-urysohn.md)
from [strict Fréchet selection](strictly-frechet-urysohn.md). At $\infty$,
decreasing sets admit a convergent selection, while the antichains of
strings above the nodes of the binary tree obstruct arbitrary selections.
