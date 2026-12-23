---
name: "Wedge of copies of the Roy lattice tree over the small layered space of coded points"
construction:
  operator: wedge-of-copies
  args: [roy-ladder, layered-coded-points-small]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.RoyLadder (TopologyByExample.CodedPoints ℝ true)"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the Roy lattice tree over the small layered space of coded points"
---
## Definition

Let $X$ be [the tree of copies of Roy's lattice](../roy-ladder/index.md), and let $L$ be [the layered space of coded points for a set of cardinality at most $\mathfrak c$](../layered-coded-points-small/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. The point $x_0$ is the one whose complement in $X$ is totally disconnected. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../../theorems/connected-countable-implies-strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is not [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is not](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md). Although $X$ has a [dispersion point](../roy-ladder/has-dispersion-point.md), the wedge is [not biconnected](../../theorems/wedge-of-copies-dispersion.md), since $L$ is not [totally disconnected](../../theorems/connected-totally-disconnected-implies-subsingleton.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/dispersion-point-locally-connected-implies-path-connected.md).

The wedge is [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md) and [anticompact](../../theorems/wedge-of-copies-sequentially-discrete.md), since both $X$ and $L$ have these properties. It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../families/layered-coded-points/values/separable.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [countably tight](../../theorems/wedge-of-copies-tightness.md), because $L$ [is not](../../families/layered-coded-points/values/countable-tightness.md). It satisfies the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $X$ is [separable](../../theorems/countable-implies-separable.md) and $L$ [satisfies the condition](../../families/layered-coded-points/values/countable-chain-condition.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/lindelof-countably-compact-implies-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/sigma-compact-t2-implies-metacompact.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../theorems/lindelof-countably-metacompact-implies-metacompact.md). It is not [metacompact](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../families/layered-coded-points/values/metacompact.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../theorems/countable-t1-second-category-implies-isolated-point.md).
