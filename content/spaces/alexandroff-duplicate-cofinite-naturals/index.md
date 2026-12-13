---
name: Alexandroff duplicate of the cofinite topology on $\mathbb{N}$
construction:
  operator: alexandroff-duplicate
  args: [cofinite-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nontrivial}
lean:
  type: TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)
  module: TopologyByExample.Operators.CoreDuplicateTransfers
forms:
  subject: the Alexandroff duplicate of the cofinite topology on $\mathbb{N}$
---
## Definition

The **Alexandroff duplicate of the cofinite topology on $\mathbb{N}$** is the
[Alexandroff duplicate](../../operators/alexandroff-duplicate.md) $D(X)$ of
[the cofinite topology on $\mathbb{N}$](../cofinite-naturals/index.md).

## Description

Although [the cofinite topology on $\mathbb{N}$](../cofinite-naturals/index.md) is
coherent and extremally disconnected, its Alexandroff duplicate is neither
[coherent](../../theorems/alexandroff-duplicate-coherent-implies-unique-sequential-limits.md)
nor [extremally disconnected](extremally-disconnected.md).
