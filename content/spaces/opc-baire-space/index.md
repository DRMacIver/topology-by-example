---
name: One-point compactification of the Baire space
construction:
  operator: one-point-compactification
  args: [baire-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint (ℕ → ℕ)
  module: TopologyByExample.Spaces.BaireSpace
forms:
  subject: the one-point compactification of the Baire space
---
## Definition

The [one-point compactification](../../operators/one-point-compactification.md) of the
[Baire space](../baire-space/index.md) $\mathbb{N}^{\mathbb{N}}$.

## Description

Although the Baire space is completely metrizable, it is not weakly locally compact, so its
one-point compactification is not Hausdorff and hence not completely metrizable.
