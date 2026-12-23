---
name: "Wedge of copies of the Roy lattice tree over the measure absolute times the rationals"
construction:
  operator: wedge-of-copies
  args: [roy-ladder, iliadis-measure-rationals]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.RoyLadder TopologyByExample.IliadisSpaces.IliadisMeasureRationals"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the Roy lattice tree over the measure absolute times the rationals"
---
## Definition

Let $X$ be [the tree of copies of Roy's lattice](../roy-ladder/index.md), and let $L$ be [the Iliadis absolute of the Lebesgue measure algebra Stone space times the rationals](../iliadis-measure-rationals/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. The point $x_0$ is the one whose complement in $X$ is totally disconnected. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../../theorems/connected-countable-implies-strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is not [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is not](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md). Since $X$ has a [dispersion point](../roy-ladder/has-dispersion-point.md) and $L$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the wedge has a [dispersion point](../../theorems/wedge-of-copies-dispersion.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/dispersion-point-locally-connected-implies-path-connected.md).

The wedge is [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), since both $X$ and $L$ have this property. It is not [anticompact](../../theorems/wedge-of-copies-sequentially-discrete.md), because $L$ [is not](../../theorems/anticompact-sigma-compact-implies-countable.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../iliadis-measure-rationals/separable.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [countably tight](../../theorems/wedge-of-copies-tightness.md), because $L$ contains a [copy of $\beta\mathbb N$](../iliadis-measure-rationals/contains-beta-nat.md) and hence [is not](../../theorems/contains-beta-nat-implies-not-countable-tightness.md). It satisfies the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $X$ is [separable](../../theorems/countable-implies-separable.md) and $L$ [satisfies the condition](../iliadis-measure-rationals/countable-chain-condition.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/lindelof-countably-compact-implies-compact.md). It is [σ-compact](../../theorems/wedge-of-copies-compactness.md), since both $X$ and $L$ have this property. It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../theorems/countable-t1-second-category-implies-isolated-point.md).
