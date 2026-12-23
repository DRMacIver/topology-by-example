---
name: "Wedge of copies of the gated continuum over the layered square sheet over the torus"
construction:
  operator: wedge-of-copies
  args: [gated-continuum, layered-square-sheet-torus]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.Gated.Space (TopologyByExample.Sheet (Circle × Circle) (unitInterval × unitInterval) true)"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the gated continuum over the layered square sheet over the torus"
---
## Definition

Let $X$ be [the gated continuum](../gated-continuum/index.md), and let $L$ be [the layered square sheet over the torus](../layered-square-sheet-torus/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../gated-continuum/connected.md) but not [strongly connected](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../../theorems/locally-compact-sigma-compact-connected-t2-countable-dispersion-implies-second-countable.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [locally connected](../../theorems/wedge-of-copies-locally-connected.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [semiregular](../../theorems/wedge-of-copies-semiregular.md), because $L$ [is not](../../theorems/layered-square-sheet-small-sets.md). It is not [locally path connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md).

The wedge is [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), since both $X$ and $L$ have this property. It is not [anticompact](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/anticompact-sigma-compact-implies-countable.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../theorems/layered-square-sheet-small-sets.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [countably tight](../../theorems/wedge-of-copies-tightness.md), because $X$ contains a [copy of $\beta\mathbb N$](../gated-continuum/contains-beta-nat.md) and hence [is not](../../theorems/contains-beta-nat-implies-not-countable-tightness.md). It satisfies the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $X$ is [separable](../gated-continuum/separable.md) and $L$ [satisfies the condition](../../theorems/layered-square-sheet-open-sets.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/countably-compact-implies-countably-paracompact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/sigma-compact-implies-lindelof.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../theorems/layered-square-sheet-coverings.md). It is not [metacompact](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../theorems/layered-square-sheet-coverings.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../../theorems/layered-square-sheet-category.md).
