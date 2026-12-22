---
name: Private sequence extension of the rationals
construction:
  operator: finite-leaf-extension
  args: [rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteLeafExtension ℚ
  module: TopologyByExample.Theorems.CompactLeaves
forms:
  subject: the private sequence extension of the rationals
---
## Definition

Take the [private sequence extension](../../operators/finite-leaf-extension.md)
$L(\mathbb Q)$ of the [rationals](../rationals/index.md). Each rational
$q$ has a sequence of isolated points $d(q,n)$ over it. Let $\pi$ send
$d(q,n)$ to $q$ and fix the rationals. A basic neighbourhood of $q$ is
$\pi^{-1}(U)$ with finitely many isolated points deleted, where $U$ is
an open neighbourhood of $q$ in $\mathbb Q$.

## Description

The space is [Hausdorff](../../theorems/finite-leaf-extension-t2.md).
The isolated points give a [regular open basis](../../theorems/finite-leaf-extension-basis.md)
and also yield regular open neighbourhoods at infinity in the
[one-point compactification](../compact-leaves/semiregular.md).
