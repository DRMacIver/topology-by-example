---
name: "Wedge of copies of Roy's lattice space over the left-ray refinement of a set of reals"
construction:
  operator: wedge-of-copies
  args: [roy-lattice-space, coded-left-ray-omega-one]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial}
lean:
  type: TopologyByExample.WedgeOfCopies TopologyByExample.RoyLattice.Space TopologyByExample.CodedLeftRay.Space
  module: TopologyByExample.Spaces.WedgeRoyLattice
forms:
  subject: "the wedge of copies of Roy's lattice space over the left-ray refinement of a set of reals"
---
## Definition

Take $X$ to be [Roy's lattice space](../roy-lattice-space/index.md) and $L$ to be [the left-ray refinement of a set of reals](../coded-left-ray-omega-one/index.md). Form the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$. All copies share a vertex, whose basic neighbourhoods use the same neighbourhood of the base point in every copy.

## Description

The wedge has [cardinality $\aleph_1$](../../theorems/wedge-of-copies-exact-cardinalities.md), since $X$ is [countable](../roy-lattice-space/countable.md) and $L$ has [cardinality $\aleph_1$](../coded-left-ray-omega-one/cardinality-aleph-one.md).

The space $L$ is [locally countable](../coded-left-ray-omega-one/locally-countable.md), hence [cannot be Lindelöf](../../theorems/locally-countable-lindelof-implies-countable.md). It is [hereditarily separable](../coded-left-ray-omega-one/hereditarily-separable.md), hence has [countable spread](../../theorems/hereditarily-separable-implies-countable-spread.md). A σ-locally finite network on $L$ would therefore give a [countable network](../../theorems/countable-spread-sigma-locally-finite-network-implies-countable-network.md) and make it [Lindelöf](../../theorems/countable-network-implies-hereditarily-lindelof.md). The [D-space property](../../theorems/hereditarily-separable-van-douwen-d-space-implies-lindelof.md) would also make it Lindelöf.

Since a nonvertex fibre is a closed copy of $L$, the wedge has neither a [σ-locally finite network](../../theorems/wedge-of-copies-sigma-locally-finite-network.md) nor the [D-space property](../../theorems/wedge-of-copies-van-douwen-d-space.md).
