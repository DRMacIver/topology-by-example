---
name: 'Countable tightness modification of Novák’s space'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: "(isEmpty_or_nonempty _).resolve_left fun _ ↦ TopologyByExample.TightNovak.not_finite inferInstance"}
lean:
  type: TopologyByExample.TightNovak.Space
  module: TopologyByExample.Spaces.TightNovak
forms:
  subject: 'the countable tightness modification of Novák’s space'
---
## Definition

On the underlying set of [Novák’s space](../novak-space/index.md), declare a set closed when it contains the original closure of each of its countable subsets.

## Description

The refinement preserves [countable compactness](countably-compact.md) and [anticompactness](anticompact.md), while [lowering the tightness](countable-tightness.md).
