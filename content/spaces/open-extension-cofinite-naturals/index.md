---
name: Open extension of the cofinite naturals
construction:
  operator: open-extension
  args: [cofinite-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenExtension (CofiniteTopology ℕ)
  module: TopologyByExample.Spaces.General.Bundle32
forms:
  subject: the open extension of the cofinite naturals
---
## Definition

Adjoin a point $q$ to the [cofinite naturals](../cofinite-naturals/index.md)
$D$ by [open extension](../../operators/open-extension.md).
The open sets are the empty set, the cofinite subsets of $D$, and
the whole space $D\cup\{q\}$.

## Description

The only neighbourhood of $q$ is the whole space. The space
[contracts to $q$](../../theorems/open-extension-contractible.md).
