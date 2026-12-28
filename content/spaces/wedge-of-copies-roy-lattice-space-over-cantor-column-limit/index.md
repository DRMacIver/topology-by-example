---
name: "Wedge of copies of Roy's lattice space over the Cantor levels with the column refinement at the limit"
construction:
  operator: wedge-of-copies
  args: [roy-lattice-space, cantor-column-limit]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial}
lean:
  type: TopologyByExample.WedgeOfCopies TopologyByExample.RoyLattice.Space TopologyByExample.ColumnLimit.Space
  module: TopologyByExample.Spaces.WedgeRoyLattice
forms:
  subject: "the wedge of copies of Roy's lattice space over the Cantor levels with the column refinement at the limit"
---
## Definition

Take $X$ to be [Roy's lattice space](../roy-lattice-space/index.md) and $L$ to be [the Cantor levels with the column refinement at the limit](../cantor-column-limit/index.md). Form the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$. All copies share a vertex, whose basic neighbourhoods use the same neighbourhood of the base point in every copy.

## Description

The wedge [fails countable tightness](../../theorems/wedge-of-copies-tightness.md), since the nonvertex fibres [fail countable tightness](../cantor-column-limit/countable-tightness.md).
