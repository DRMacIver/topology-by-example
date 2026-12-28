---
name: Compactified Ψ-space of branches with eventual selection
construction:
  operator: one-point-compactification
  args: [psi-selecting-branches]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint (TopologyByExample.PsiPartitions.branches TopologyByExample.PsiPartitions.selectingSet).Space
  module: TopologyByExample.Spaces.PsiBranchSelection
forms:
  subject: the compactified Ψ-space of branches with eventual selection
---
## Definition

Take the [one-point compactification](../../operators/one-point-compactification.md)
of the [Ψ-space of branches with eventual selection](../psi-selecting-branches/index.md).
At the added point $\infty$ use complements of compact closed subsets
of the Ψ-space as a neighbourhood base.

## Description

The space is [strictly Fréchet–Urysohn](strictly-frechet-urysohn.md).
Yet $\infty$ has no countable neighbourhood base. By the
[character criterion](../../theorems/one-point-compactification-countable-character.md)
such a base would make the original Ψ-space hemicompact. A countable
union of compact sets cannot cover its
[uncountable closed discrete set of tips](../../families/psi-spaces/values/not-countable-extent.md),
since each compact set meets the tips in only finitely many points.
