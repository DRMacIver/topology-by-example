---
name: One-point compactification of the private sequence extension of the rationals
construction:
  operator: one-point-compactification
  args: [finite-leaf-extension-rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint (TopologyByExample.FiniteLeafExtension ℚ)
  module: TopologyByExample.Theorems.CompactLeaves
forms:
  subject: the one-point compactification of the private sequence extension of the rationals
---
## Definition

Let $Y$ be the [private sequence extension of the rationals](../finite-leaf-extension-rationals/index.md).
Form its [one-point compactification](../../operators/one-point-compactification.md)
$Y^*=Y\cup\{\infty\}$. The open sets of $Y$ remain open, and the
neighbourhoods of $\infty$ have a basis of complements of closed compact
subsets of $Y$.

## Description

This [compact](../../theorems/one-point-compactification-compact.md)
space is [semiregular](semiregular.md). It contains the original
rationals as a subspace without isolated points, so it is
[not scattered](../../theorems/one-point-compactification-scattered.md).
