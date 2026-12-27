---
name: Closed extension of a Menger set of reals of size $\mathfrak d$
construction:
  operator: closed-extension
  args: [menger-non-sigma-compact-real-set-size-d]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ClosedExtension TopologyByExample.SatSEMengerSet.MengerSetSpace
  module: TopologyByExample.Theorems.MengerHomotopy
forms:
  subject: the closed extension of a Menger set of reals of size $\mathfrak d$
---
## Definition

Adjoin a generic point to a
[non-$\sigma$-compact Menger set of reals of size $\mathfrak d$](../menger-non-sigma-compact-real-set-size-d/index.md)
to form its [closed extension](../../operators/closed-extension.md).

## Description

The extension is [contractible](../../theorems/closed-extension-contractible.md)
and [Menger](../../theorems/closed-extension-menger.md). It is
[strategically Menger exactly when the original space is](../../theorems/closed-extension-strategically-menger.md).
A [metrizable strategically Menger space is $\sigma$-compact](../../theorems/metrizable-strategically-menger-implies-sigma-compact.md),
so neither space is strategically Menger.
