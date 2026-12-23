---
name: "Wedge of copies of the pairs of an ultrafilter tree over the uncountable discrete space"
construction:
  operator: wedge-of-copies
  args: [paired-ultrafilter-tree, discrete-reals]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.PairedTree.Space (WithDiscreteTopology ℝ)"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the pairs of an ultrafilter tree over the uncountable discrete space"
---
## Definition

Let $X$ be [the space of pairs of an ultrafilter tree](../paired-ultrafilter-tree/index.md), and let $L$ be [the uncountable discrete space](../discrete-reals/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../paired-ultrafilter-tree/strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is not [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is not](../../theorems/totally-path-disconnected-path-connected-implies-subsingleton.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md).

The wedge is [semiregular](../../theorems/wedge-of-copies-semiregular.md), [locally connected](../../theorems/wedge-of-copies-locally-connected.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [Urysohn](../../theorems/wedge-of-copies-separation.md), because $X$ [is not](../paired-ultrafilter-tree/urysohn.md). It is not [locally path connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md).

The wedge is [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md) and [anticompact](../../theorems/wedge-of-copies-sequentially-discrete.md), since both $X$ and $L$ have these properties. It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../theorems/separable-implies-countable-chain-condition.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [sequential](../../theorems/wedge-of-copies-tightness.md), because $X$ [is not](../../theorems/sequential-sequentially-discrete-implies-discrete.md). It is [countably tight](../../theorems/wedge-of-copies-tightness.md), because $X$ [is](../../theorems/hereditarily-separable-implies-countable-tightness.md) and $L$ is even [first countable](../../theorems/metrizable-implies-first-countable.md). The wedge does not satisfy the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $L$ [does not satisfy it](../../theorems/countable-chain-condition-discrete-implies-countable.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/lindelof-countably-compact-implies-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/sigma-compact-implies-lindelof.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../theorems/lindelof-metrizable-implies-separable.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../theorems/countable-t1-second-category-implies-isolated-point.md).
