---
name: The Noetherian space of partial selectors with finite deletions
construction:
  operator: cofinite-refinement
  args: [selector-topology]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SelectorTopology.refined_nontrivial}
lean:
  type: TopologyByExample.CofiniteRefinement TopologyByExample.SelectorTopology.Point
  module: TopologyByExample.Spaces.SelectorDense
forms:
  subject: the Noetherian space of partial selectors with finite deletions
---
## Definition

Take the [cofinite refinement](../../operators/cofinite-refinement.md)
of the [Noetherian space of partial selectors](../selector-topology/index.md).
Basic open sets are obtained from its open sets by removing finitely
many points.

## Description

The refinement is [T₁](../../theorems/cofinite-refinement-t1.md).
It stays [countable](../../theorems/cofinite-refinement-countable.md)
and [Noetherian](../../theorems/cofinite-refinement-noetherian.md).
Since the original space is
[hyperconnected](../selector-topology/hyperconnected.md) and
[ω-resolvable](../selector-topology/omega-resolvable.md), the
refinement is [hyperconnected](../../theorems/cofinite-refinement-omega-resolvable-hyperconnected.md)
and [ω-resolvable](../../theorems/cofinite-refinement-omega-resolvable.md)
as well. The original [failure of $\alpha_4$](../selector-topology/alpha-4.md)
[persists](../../theorems/cofinite-refinement-alpha-properties.md).
