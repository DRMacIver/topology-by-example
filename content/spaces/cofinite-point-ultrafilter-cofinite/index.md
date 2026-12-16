---
name: Cofinite-point extension of the cofinite space with isolated points along an ultrafilter
construction:
  operator: cofinite-point
  args: [ultrafilter-cofinite]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofinitePoint TopologyByExample.UltrafilterCofinite
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle08
forms:
  subject: the cofinite-point extension of the cofinite space with isolated points along an ultrafilter
---
## Definition

Adjoin a point $p$ to the
[cofinite space with isolated points along an ultrafilter](../ultrafilter-cofinite/index.md)
by the [cofinite-point extension](../../operators/cofinite-point.md).
The original space is open. Since it is [T₁](../ultrafilter-cofinite/t1.md),
the open neighbourhoods of $p$ are exactly the cofinite sets containing $p$.

## Description

The extension is [compact](../../theorems/cofinite-point-compact.md)
and remains [coherent](coherent.md) and
[Baire](../../theorems/cofinite-point-baire.md). The original cofinite
copy still witnesses [failure of well-filteredness](well-filtered.md).
