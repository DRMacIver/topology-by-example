---
name: 'Countable power of the grid with height bounds'
construction:
  operator: countable-power
  args: [height-bound-grid]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: 'ℕ → TopologyByExample.Alpha.Transversal.Paths.Heights'
  module: TopologyByExample.Spaces.TransversalPaths
forms:
  subject: 'the countable power of the grid with height bounds'
---
## Definition

Let $Y$ be the [grid with height bounds](../height-bound-grid/index.md).
Take $Y^{\mathbb N}$ with the [product topology](../../operators/countable-power.md).

## Description

This is the first infinite power. The
[full dichotomy persists](full-transversal-dichotomy.md).
The [partial dichotomy fails](partial-transversal-dichotomy.md),
although it holds in [all finite powers](../../theorems/transversal-path-finite.md).
