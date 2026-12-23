---
name: "Wedge of copies of the pairs of points of the plane over the $\\ell^1$ space on $\\mathcal{P}(\\mathcal{P}(\\mathbb{R}))$"
construction:
  operator: wedge-of-copies
  args: [paired-euclidean-plane, l1-supercontinuum]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nonempty TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := (⟨0⟩); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nonempty TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum := (⟨0⟩); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.PairedEuclideanPlane.Pairs TopologyByExample.SizeThreeGapResolutions.L1SuperContinuum"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the pairs of points of the plane over the $\\ell^1$ space on $\\mathcal{P}(\\mathcal{P}(\\mathbb{R}))$"
---
## Definition

Let $X$ be [the space of pairs of points of the plane](../paired-euclidean-plane/index.md), and let $L$ be [the $\ell^1$ space on $\mathcal{P}(\mathcal{P}(\mathbb{R}))$](../l1-supercontinuum/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../paired-euclidean-plane/strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is](../paired-euclidean-plane/path-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-countable-dispersion-set.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../paired-euclidean-plane/has-countable-dispersion-set.md).

The wedge is [semiregular](../../theorems/wedge-of-copies-semiregular.md), [locally connected](../../theorems/wedge-of-copies-locally-connected.md) and [locally path connected](../../theorems/wedge-of-copies-locally-connected.md), since both $X$ and $L$ have these properties. It is not [Urysohn](../../theorems/wedge-of-copies-separation.md), because $X$ [is not](../paired-euclidean-plane/urysohn.md).

The wedge is [first countable](../../theorems/wedge-of-copies-bases.md), since both $X$ and $L$ have this property. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequentially-discrete-implies-totally-path-disconnected.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md). It is not [second countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../../theorems/second-countable-implies-lindelof.md). The wedge does not satisfy the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $L$ [does not satisfy it](../../theorems/paracompact-countable-chain-condition-implies-lindelof.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/lindelof-countably-compact-implies-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../paired-euclidean-plane/sigma-compact.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../theorems/lindelof-metrizable-implies-separable.md). It is not [countably metacompact](../../theorems/wedge-of-copies-coverings.md), because $X$ [is not](../paired-euclidean-plane/countably-metacompact.md). It is of the [second category](../../theorems/wedge-of-copies-category.md), because both [$X$](../paired-euclidean-plane/second-category.md) and [$L$](../../theorems/baire-nonempty-implies-second-category.md) are and $X$ is [second countable](../paired-euclidean-plane/second-countable.md). It has [more than $2^{\mathfrak c}$ points](../../theorems/wedge-of-copies-cardinality.md), because [$L$ has](../l1-supercontinuum/cardinality-at-most-2-to-c.md).
