---
name: "Wedge of copies of Roy's lattice space over the real projective plane"
construction:
  operator: wedge-of-copies
  args: [roy-lattice-space, real-projective-plane]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have := TopologyByExample.RealProjectivePlane.nonempty; exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have := TopologyByExample.RealProjectivePlane.nonempty; exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: TopologyByExample.WedgeOfCopies TopologyByExample.RoyLattice.Space TopologyByExample.RealProjectivePlane
  module: TopologyByExample.Spaces.WedgeRoyLattice
forms:
  subject: "the wedge of copies of Roy's lattice space over the real projective plane"
---
## Definition

Take $X$ to be [Roy's lattice space](../roy-lattice-space/index.md) and $L$ to be [the real projective plane](../real-projective-plane/index.md). Form the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$. All copies share a vertex, whose basic neighbourhoods use the same neighbourhood of the base point in every copy.

## Description

The space $X$ is [totally path disconnected](../../theorems/countable-t1-implies-totally-path-disconnected.md), being [countable](../roy-lattice-space/countable.md) and [Urysohn](../roy-lattice-space/urysohn.md). The wedge has [torsion in its integral homology](../../theorems/wedge-of-copies-homotopy.md). The first homology group of the [projective plane](../real-projective-plane/torsion-free-homology.md) injects into that of the wedge through any nonvertex fibre.
