---
name: "Wedge of copies of the circle over Roy's lattice subspace"
construction:
  operator: wedge-of-copies
  args: [circle, roy-lattice-subspace]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nonempty Circle := (TopologyByExample.Circle.nonempty); have : Nontrivial Circle := (TopologyByExample.Circle.nontrivial); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nonempty Circle := (TopologyByExample.Circle.nonempty); have : Nontrivial Circle := (TopologyByExample.Circle.nontrivial); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies Circle TopologyByExample.RoyLattice.Point"
  module: TopologyByExample.Spaces.WedgeOfCopiesSpaces
forms:
  subject: "the wedge of copies of the circle over Roy's lattice subspace"
---
## Definition

Let $X$ be [the circle](../circle/index.md), and let $L$ be [Roy's lattice subspace](../roy-lattice-subspace/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [path connected](../../theorems/injectively-path-connected-implies-path-connected.md) but not [strongly connected](../../theorems/normal-strongly-connected-implies-ultraconnected.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), since both $X$ and $L$ have this property. It is not [semiregular](../../theorems/wedge-of-copies-semiregular.md), because $L$ [is not](../roy-lattice-subspace/semiregular.md). It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $L$ [is not](../../theorems/locally-connected-totally-disconnected-implies-discrete.md).

The wedge is [separable](../../theorems/wedge-of-copies-density.md), [first countable](../../theorems/wedge-of-copies-bases.md) and [second countable](../../theorems/wedge-of-copies-bases.md), since both $X$ and $L$ have these properties. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequentially-discrete-implies-totally-path-disconnected.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/countably-compact-implies-pseudocompact.md). It is [σ-compact](../../theorems/wedge-of-copies-compactness.md), since both $X$ and $L$ have this property. It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../../theorems/countable-t1-second-category-implies-isolated-point.md).
