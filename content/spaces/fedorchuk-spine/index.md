---
name: 'One-point compactification of a collapsed Fedorchuk spine'
construction: base
requires: [diamond]
lean:
  type: TopologyByExample.FedorchukSpine.Space required_pos_diamond
  module: TopologyByExample.Spaces.CompactHausdorff.Bundle12
forms:
  subject: 'the compactified Fedorchuk spine'
---
## Definition

Assume [diamond](../../axioms/diamond.md). Let $F$ be [Fedorchuk’s compactum](../fedorchuk-compactum/index.md), let $Y$ be the [punctured compactum](../punctured-fedorchuk/index.md), and let $p$ be the deleted point. Collapse $Y\times\{p\}$ in $Y\times F$ to a single point $a$, with the quotient topology. Take the [one-point compactification](../../operators/one-point-compactification.md) of this quotient $Q$.

## Description

The quotient $Q$ is Hausdorff. The height map to $F$ separates the collapsed point from every other point, and the complement of the collapsed point is an open subspace of the original product. But $a$ has no compact neighbourhood, so [infinity cannot be separated from it](t2.md).
