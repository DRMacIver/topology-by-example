---
name: "Wedge of copies of the tree of copies of Roy's lattice over the layered topology over a separable totally separated space of cardinality $\\mathfrak c$, for a separative order with infinitely many minimal elements below a maximal one"
construction:
  operator: wedge-of-copies
  args: [roy-ladder, layered-separated-separable-canopy]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.RoyLadder (TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Canopy Unit)))"
  module: TopologyByExample.Spaces.WedgeOfCopiesSpaces
forms:
  subject: "the wedge of copies of the tree of copies of Roy's lattice over the layered topology over a separable totally separated space of cardinality $\\mathfrak c$, for a separative order with infinitely many minimal elements below a maximal one"
---
## Definition

Let $X$ be [the tree of copies of Roy's lattice](../roy-ladder/index.md), and let $L$ be [the layered topology over a separable totally separated space of cardinality $\mathfrak c$, for a separative order with infinitely many minimal elements below a maximal one](../layered-separated-separable-canopy/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. The point $x_0$ is the one whose complement in $X$ is totally disconnected. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../../theorems/connected-countable-implies-strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is not [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is not](../../theorems/hausdorff-path-connected-implies-injectively-path-connected.md). Since $X$ has a [dispersion point](../roy-ladder/has-dispersion-point.md) and $L$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the wedge has a [dispersion point](../../theorems/wedge-of-copies-dispersion.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md).

The wedge is [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), [anticompact](../../theorems/wedge-of-copies-sequentially-discrete.md) and [separable](../../theorems/wedge-of-copies-density.md), since both $X$ and $L$ have these properties. It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-hemicompact-implies-weakly-locally-compact.md). It is not even [countably tight](../../theorems/wedge-of-copies-tightness.md), because $L$ [is not](../../families/layered-topologies/values/countable-tightness.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/lindelof-countably-compact-implies-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/sigma-compact-implies-lindelof.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../families/layered-topologies/values/lindelof.md). It is not [countably metacompact](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../families/layered-topologies/values/countably-metacompact.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../theorems/countable-t1-second-category-implies-isolated-point.md).
