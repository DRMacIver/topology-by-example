---
name: "Wedge of copies of the pairs of points of the plane over the $\\sigma$-product of the Cantor cube $2^{\\mathcal P(\\mathbb R)}$"
construction:
  operator: wedge-of-copies
  args: [paired-euclidean-plane, sigma-product-cantor-cube-powerset-reals]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nonempty TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals := (⟨⟨fun _ ↦ false, by change {i : Set ℝ | false = true}.Finite; simp⟩⟩); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nonempty TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals := (⟨⟨fun _ ↦ false, by change {i : Set ℝ | false = true}.Finite; simp⟩⟩); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.PairedEuclideanPlane.Pairs TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the pairs of points of the plane over the $\\sigma$-product of the Cantor cube $2^{\\mathcal P(\\mathbb R)}$"
---
## Definition

Let $X$ be [the space of pairs of points of the plane](../paired-euclidean-plane/index.md), and let $L$ be [the $\sigma$-product of the Cantor cube $2^{\mathcal{P}(\mathbb{R})}$](../sigma-product-cantor-cube-powerset-reals/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../paired-euclidean-plane/strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is](../paired-euclidean-plane/path-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-countable-dispersion-set.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../paired-euclidean-plane/has-countable-dispersion-set.md).

The wedge is [semiregular](../../theorems/wedge-of-copies-semiregular.md), since both $X$ and $L$ have this property. It is not [Urysohn](../../theorems/wedge-of-copies-separation.md), because $X$ [is not](../paired-euclidean-plane/urysohn.md). It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $L$ [is not](../../theorems/locally-connected-totally-disconnected-implies-discrete.md).

The wedge is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequentially-discrete-implies-totally-path-disconnected.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../theorems/separable-regular-implies-weight-at-most-c.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../../theorems/first-countable-lindelof-cardinality.md). It is a [Fréchet–Urysohn space](../../theorems/wedge-of-copies-frechet-urysohn.md), because $L$ [is one](../sigma-product-cantor-cube-powerset-reals/frechet-urysohn.md) with [countable strong fan tightness](../sigma-product-cantor-cube-powerset-reals/countable-strong-fan-tightness.md) and $X$ is even [first countable](../../theorems/second-countable-implies-first-countable.md). It satisfies the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $X$ is [separable](../../theorems/second-countable-implies-separable.md) and $L$ [satisfies the condition](../sigma-product-cantor-cube-powerset-reals/countable-chain-condition.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/lindelof-countably-compact-implies-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../paired-euclidean-plane/sigma-compact.md). It is not [countably metacompact](../../theorems/wedge-of-copies-coverings.md), because $X$ [is not](../paired-euclidean-plane/countably-metacompact.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../sigma-product-cantor-cube-powerset-reals/second-category.md).
