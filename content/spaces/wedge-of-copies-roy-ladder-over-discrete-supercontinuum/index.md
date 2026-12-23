---
name: "Wedge of copies of the Roy lattice tree over the discrete double power set of the reals"
construction:
  operator: wedge-of-copies
  args: [roy-ladder, discrete-supercontinuum]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.RoyLadder TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the Roy lattice tree over the discrete double power set of the reals"
---
## Definition

Let $X$ be [the tree of copies of Roy's lattice](../roy-ladder/index.md), and let $L$ be [the discrete double power set of the reals](../discrete-supercontinuum/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. The point $x_0$ is the one whose complement in $X$ is totally disconnected. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../../theorems/connected-countable-implies-strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is not [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is not](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md). Since $X$ has a [dispersion point](../roy-ladder/has-dispersion-point.md) and $L$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the wedge has a [dispersion point](../../theorems/wedge-of-copies-dispersion.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/dispersion-point-locally-connected-implies-path-connected.md).

The wedge is [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md) and [anticompact](../../theorems/wedge-of-copies-sequentially-discrete.md), since both $X$ and $L$ have these properties. It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [sequential](../../theorems/wedge-of-copies-tightness.md), because $X$ [is not](../../theorems/sequential-sequentially-discrete-implies-discrete.md). It is [countably tight](../../theorems/wedge-of-copies-tightness.md), because $X$ [is](../../theorems/hereditarily-separable-implies-countable-tightness.md) and $L$ is even [first countable](../../theorems/metrizable-implies-first-countable.md). The wedge does not satisfy the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $L$ [does not satisfy it](../../theorems/countable-chain-condition-discrete-implies-countable.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/lindelof-countably-compact-implies-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/sigma-compact-implies-lindelof.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../theorems/lindelof-metrizable-implies-separable.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../theorems/countable-t1-second-category-implies-isolated-point.md). It has [more than $2^{\mathfrak c}$ points](../../theorems/wedge-of-copies-cardinality.md), because [$L$ has](../discrete-supercontinuum/cardinality-at-most-2-to-c.md).
