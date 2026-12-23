---
name: "Wedge of copies of the interval refined by deleting sets with countable closure over the countably infinite discrete space"
construction:
  operator: wedge-of-copies
  args: [countable-closure-interval, discrete-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.CountableClosureInterval.Space ℕ"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the interval refined by deleting sets with countable closure over the countably infinite discrete space"
---
## Definition

Let $X$ be [the interval refined by deleting sets with countable closure](../countable-closure-interval/index.md), and let $L$ be [the countably infinite discrete space](../discrete-naturals/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../countable-closure-interval/connected.md) but not [strongly connected](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [semiregular](../../theorems/wedge-of-copies-semiregular.md), because $X$ [is not](../countable-closure-interval/semiregular.md). It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../countable-closure-interval/locally-connected.md).

The wedge is [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), [anticompact](../../theorems/wedge-of-copies-sequentially-discrete.md) and [separable](../../theorems/wedge-of-copies-density.md), since both $X$ and $L$ have these properties. It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [sequential](../../theorems/wedge-of-copies-tightness.md), because $X$ [is not](../../theorems/sequential-sequentially-discrete-implies-discrete.md). It is [countably tight](../../theorems/wedge-of-copies-tightness.md), because $X$ [is](../countable-closure-interval/countable-tightness.md) and $L$ is even [first countable](../../theorems/metrizable-implies-first-countable.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/lindelof-countably-compact-implies-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/anticompact-sigma-compact-implies-countable.md). It is of the [second category](../../theorems/wedge-of-copies-category.md), because both [$X$](../../theorems/baire-nonempty-implies-second-category.md) and [$L$](../../theorems/baire-nonempty-implies-second-category.md) are and $L$ is [second countable](../../theorems/countable-first-countable-implies-second-countable.md).
