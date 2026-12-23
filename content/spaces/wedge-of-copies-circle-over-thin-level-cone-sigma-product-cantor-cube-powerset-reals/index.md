---
name: "Wedge of copies of the circle over the thin level cone over the $\\sigma$-product of the Cantor cube $2^{\\mathcal{P}(\\mathbb{R})}$"
construction:
  operator: wedge-of-copies
  args: [circle, thin-level-cone-sigma-product-cantor-cube-powerset-reals]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nonempty Circle := (TopologyByExample.Circle.nonempty); have : Nontrivial Circle := (TopologyByExample.Circle.nontrivial); have : Nontrivial (TopologyByExample.LevelCone TopologyByExample.ThinLevels TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) := (by have : Nonempty (TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) := (⟨⟨fun _ ↦ false, by change {i : Set ℝ | false = true}.Finite; simp⟩⟩); infer_instance); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nonempty Circle := (TopologyByExample.Circle.nonempty); have : Nontrivial Circle := (TopologyByExample.Circle.nontrivial); have : Nontrivial (TopologyByExample.LevelCone TopologyByExample.ThinLevels TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) := (by have : Nonempty (TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals) := (⟨⟨fun _ ↦ false, by change {i : Set ℝ | false = true}.Finite; simp⟩⟩); infer_instance); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies Circle (TopologyByExample.LevelCone TopologyByExample.ThinLevels TopologyByExample.OpenProblemFrontierSpaces.SigmaProductCantorCubePowersetReals)"
  module: TopologyByExample.Spaces.WedgeOfCopiesSpaces
forms:
  subject: "the wedge of copies of the circle over the thin level cone over the $\\sigma$-product of the Cantor cube $2^{\\mathcal{P}(\\mathbb{R})}$"
---
## Definition

Let $X$ be [the circle](../circle/index.md), and let $L$ be [the thin level cone over the $\sigma$-product of the Cantor cube $2^{\mathcal{P}(\mathbb{R})}$](../thin-level-cone-sigma-product-cantor-cube-powerset-reals/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [path connected](../../theorems/injectively-path-connected-implies-path-connected.md) but not [strongly connected](../../theorems/normal-strongly-connected-implies-ultraconnected.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md) and [semiregular](../../theorems/wedge-of-copies-semiregular.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $L$ [is not](../../theorems/thin-level-cone-local-connectedness.md).

The wedge is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequentially-discrete-implies-totally-path-disconnected.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../theorems/thin-level-cone-density.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../../theorems/thin-level-cone-bases.md). It is [countably tight](../../theorems/wedge-of-copies-tightness.md), because $L$ [is](../../theorems/thin-level-cone-bases.md) and $X$ is even [first countable](../../theorems/metrizable-implies-first-countable.md). It satisfies the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $X$ is [separable](../../theorems/second-countable-implies-separable.md) and $L$ [satisfies the condition](../../theorems/thin-level-cone-density.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/thin-level-cone-compactness.md). It is [σ-compact](../../theorems/wedge-of-copies-compactness.md), since both $X$ and $L$ have this property. It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../../theorems/thin-level-cone-category.md).
