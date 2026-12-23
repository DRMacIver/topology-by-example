---
name: "Wedge of copies of the pseudo-arc over a totally separated layered space"
construction:
  operator: wedge-of-copies
  args: [pseudo-arc, layered-separated-separable-rooted-trees]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.PseudoArcConstruction.Space (TopologyByExample.Layered (TopologyByExample.LayerBases.SmallBase.layer TopologyByExample.LayerBases.CantorAbsolute (TopologyByExample.Hanging TopologyByExample.Fork TopologyByExample.BinaryTree)))"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the pseudo-arc over a totally separated layered space"
---
## Definition

Let $X$ be [the pseudo-arc](../pseudo-arc/index.md), and let $L$ be [the layered topology over a separable totally separated space of cardinality $\mathfrak c$, for a separative order that has a least element and no maximal one](../layered-separated-separable-rooted-trees/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../pseudo-arc/connected.md) but not [strongly connected](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../pseudo-arc/has-countable-dispersion-set.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../pseudo-arc/locally-connected.md).

The wedge is [separable](../../theorems/wedge-of-copies-density.md), since both $X$ and $L$ have this property. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequential-sequentially-discrete-implies-discrete.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [countably tight](../../theorems/wedge-of-copies-tightness.md), because $L$ [is not](../../families/layered-topologies/values/countable-tightness.md).

The wedge is [countably compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is](../../families/layered-topologies/values/countably-compact.md) and $X$ is [compact](../pseudo-arc/compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/sigma-compact-implies-lindelof.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../families/layered-topologies/values/lindelof.md). It is not [metacompact](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../families/layered-topologies/values/metacompact.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../../families/layered-topologies/values/meagre.md).
