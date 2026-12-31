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

This compact Hausdorff space is [Fréchet–Urysohn](frechet-urysohn.md)
and has [$\alpha_4$](alpha-4.md), but [fails $\alpha_3$](alpha-3.md).
The two selection properties differ only at $\infty$. The natural
numbers are dense, and at most the tips and $\infty$ remain after
removing isolated points. In that subspace each tip is isolated.
