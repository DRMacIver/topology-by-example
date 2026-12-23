---
name: "Wedge of copies of the arcless resolution of Pol's compactum over Roy's lattice subspace"
construction:
  operator: wedge-of-copies
  args: [arcless-pol-compactum, roy-lattice-subspace]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nonempty TopologyByExample.ArclessPol.Space := (@Nontrivial.to_nonempty _ TopologyByExample.ArclessPol.nontrivial); have : Nontrivial TopologyByExample.ArclessPol.Space := (TopologyByExample.ArclessPol.nontrivial); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nonempty TopologyByExample.ArclessPol.Space := (@Nontrivial.to_nonempty _ TopologyByExample.ArclessPol.nontrivial); have : Nontrivial TopologyByExample.ArclessPol.Space := (TopologyByExample.ArclessPol.nontrivial); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.ArclessPol.Space TopologyByExample.RoyLattice.Point"
  module: TopologyByExample.Spaces.WedgeOfCopiesSpaces
forms:
  subject: "the wedge of copies of the arcless resolution of Pol's compactum over Roy's lattice subspace"
---
## Definition

Let $X$ be [the arcless resolution of Pol's compactum](../arcless-pol-compactum/index.md), and let $L$ be [Roy's lattice subspace](../roy-lattice-subspace/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../arcless-pol-compactum/connected.md) but not [strongly connected](../../theorems/strongly-connected-completely-regular-implies-indiscrete.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../../theorems/sigma-compact-regular-t1-cds-implies-dim-at-most-one.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [semiregular](../../theorems/wedge-of-copies-semiregular.md), because $L$ [is not](../roy-lattice-subspace/semiregular.md). It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete.md).

The wedge is [separable](../../theorems/wedge-of-copies-density.md), [first countable](../../theorems/wedge-of-copies-bases.md) and [second countable](../../theorems/wedge-of-copies-bases.md), since both $X$ and $L$ have these properties. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequentially-discrete-frechet-urysohn-implies-discrete.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/countably-compact-implies-pseudocompact.md). It is [σ-compact](../../theorems/wedge-of-copies-compactness.md), since both $X$ and $L$ have this property. It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../../theorems/countable-t1-second-category-implies-isolated-point.md).
