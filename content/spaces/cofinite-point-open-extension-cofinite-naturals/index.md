---
name: Cofinite-point extension of the open extension of the cofinite naturals
construction:
  operator: cofinite-point
  args: [open-extension-cofinite-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofinitePoint (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
  module: TopologyByExample.Spaces.General.Bundle32
forms:
  subject: the cofinite-point extension of the open extension of the cofinite naturals
---
## Definition

Start with the [open extension](../open-extension-cofinite-naturals/index.md)
$D\cup\{q\}$ of the cofinite naturals $D$. Adjoin $p$ by
[cofinite-point extension](../../operators/cofinite-point.md).
The open sets are the empty set, the cofinite subsets of $D\cup\{p\}$,
the set $D\cup\{q\}$, and the whole space.

## Description

There are two path components. The open subspace $D\cup\{q\}$
[contracts to $q$](../../theorems/open-extension-contractible.md),
while $\{p\}$ is a [nonopen path component](open-path-components.md).
