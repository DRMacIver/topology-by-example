---
name: One-point compactification of the Ψ-space of one label
construction:
  operator: one-point-compactification
  args: [psi-slice]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint TopologyByExample.Alpha.Slice.Ground
  module: TopologyByExample.Spaces.CompactPsiSliceFacts
forms:
  subject: the compactified Ψ-space of the zero-labelled family
---
## Definition

Take the [one-point compactification](../../operators/one-point-compactification.md)
of the [Ψ-space of the zero-labelled family](../psi-slice/index.md).
Its added point $\infty$ has a neighbourhood base of complements of
compact sets in the Ψ-space. Write $\mathcal A,\mathcal B$ for the
families of labels $0,1$ in the same labelling.

## Description

The Ψ-space is [Hausdorff](../../families/psi-spaces/values/t2.md)
with a [base of compact open sets](../../families/psi-spaces/values/compact-open-basis.md).
Its [compactification](../../theorems/one-point-compactification-compact.md)
is therefore [Hausdorff](../../theorems/one-point-compactification-t2.md).
It is [Fréchet–Urysohn](frechet-urysohn.md)
and has [$\alpha_4$](alpha-4.md), but [fails $\alpha_3$](alpha-3.md).
The two selection properties differ
[only at $\infty$](../../theorems/compact-psi-alpha-correspondence.md).

The natural numbers are dense. Each
[basic neighbourhood of a tip](../../families/psi-spaces/index.md)
contains infinitely many natural numbers, and the members of
$\mathcal B$ [converge to $\infty$](alpha-3.md). Removing the
isolated natural numbers leaves the tips and $\infty$. In that
subspace each tip is isolated by its basic neighbourhoods.
