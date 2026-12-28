---
name: "Wedge of copies of Roy's lattice space over the Hawaiian earring"
construction:
  operator: wedge-of-copies
  args: [roy-lattice-space, hawaiian-earring]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial}
lean:
  type: TopologyByExample.WedgeOfCopies TopologyByExample.RoyLattice.Space TopologyByExample.HawaiianEarring
  module: TopologyByExample.Spaces.WedgeRoyLattice
forms:
  subject: "the wedge of copies of Roy's lattice space over the Hawaiian earring"
---
## Definition

Take $X$ to be [Roy's lattice space](../roy-lattice-space/index.md) and $L$ to be [the Hawaiian earring](../hawaiian-earring/index.md). Form the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$. All copies share a vertex, whose basic neighbourhoods use the same neighbourhood of the base point in every copy.

## Description

The space $X$ is [totally path disconnected](../../theorems/countable-t1-implies-totally-path-disconnected.md), being [countable](../roy-lattice-space/countable.md) and [Urysohn](../roy-lattice-space/urysohn.md). The wedge is [not semilocally simply connected](../../theorems/wedge-of-copies-homotopy.md). Each nonvertex fibre is an entire path component homeomorphic to the [Hawaiian earring](../hawaiian-earring/semilocally-simply-connected.md).
