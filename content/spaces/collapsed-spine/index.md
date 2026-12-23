---
name: 'One-point compactification of a collapsed ultrafilter spine'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CollapsedSpine.Compactification
  module: TopologyByExample.Spaces.CollapsedSpine
forms:
  subject: 'the compactified ultrafilter spine'
---
## Definition

Let $Y$ be the [weak P-point deletion](../weak-p-point-deletion/index.md), let $F=\beta\mathbb N$ be the [Stone–Čech compactification of the naturals](../stone-cech-naturals/index.md), and take a free ultrafilter $p\in F$. Collapse $Y\times\{p\}$ in $Y\times F$ to a single point $a$, with the quotient topology. Take the [one-point compactification](../../operators/one-point-compactification.md) of this quotient $Q$.

## Description

The quotient $Q$ is Hausdorff. The height map to $F$ separates the collapsed point from every other point, and the complement of the collapsed point is an open subspace of the original product. But $a$ has no compact neighbourhood, so [infinity cannot be separated from it](t2.md).
