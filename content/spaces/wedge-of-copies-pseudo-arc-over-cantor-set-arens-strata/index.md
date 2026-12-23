---
name: "Wedge of copies of the pseudo-arc over the Cantor set refined along a map to an Arens–Fort index space"
construction:
  operator: wedge-of-copies
  args: [pseudo-arc, cantor-set-arens-strata]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.PseudoArcConstruction.Space TopologyByExample.ArensCantor.Space"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the pseudo-arc over the Cantor set refined along a map to an Arens–Fort index space"
---
## Definition

Let $X$ be [the pseudo-arc](../pseudo-arc/index.md), and let $L$ be [the Cantor set refined along a map to an Arens–Fort index space](../cantor-set-arens-strata/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../pseudo-arc/connected.md) but not [strongly connected](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../pseudo-arc/has-countable-dispersion-set.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../pseudo-arc/locally-connected.md).

The wedge is [separable](../../theorems/wedge-of-copies-density.md), since both $X$ and $L$ have this property. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequential-sequentially-discrete-implies-discrete.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [sequential](../../theorems/wedge-of-copies-tightness.md), because $L$ [is not](../cantor-set-arens-strata/sequential.md). It is [countably tight](../../theorems/wedge-of-copies-tightness.md), because $L$ [is](../../theorems/hereditarily-separable-implies-countable-tightness.md) and $X$ is even [first countable](../../theorems/metrizable-implies-first-countable.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/metacompact-countably-compact-implies-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../cantor-set-arens-strata/sigma-compact.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../cantor-set-arens-strata/second-category.md).
