---
name: "Wedge of copies of the countable power of the space of dyadic step functions with values in Roy's lattice without its lowest line over the discrete double power set of the reals"
construction:
  operator: wedge-of-copies
  args: [countable-power-dyadic-steps-roy-lattice-upper, discrete-supercontinuum]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nontrivial (ℕ → TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper) := (by have : Nontrivial (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper) := (by by_contra h; have := not_nontrivial_iff_subsingleton.1 h; exact TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace (X := TopologyByExample.RoyLattice.Upper) inferInstance); infer_instance); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nontrivial (ℕ → TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper) := (by have : Nontrivial (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper) := (by by_contra h; have := not_nontrivial_iff_subsingleton.1 h; exact TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace (X := TopologyByExample.RoyLattice.Upper) inferInstance); infer_instance); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies (ℕ → TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper) TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum"
  module: TopologyByExample.Spaces.WedgeOfCopiesSpaces
forms:
  subject: "the wedge of copies of the countable power of the space of dyadic step functions with values in Roy's lattice without its lowest line over the discrete double power set of the reals"
---
## Definition

Let $X$ be [the countable power of the space of dyadic step functions with values in Roy's lattice without its lowest line](../countable-power-dyadic-steps-roy-lattice-upper/index.md), and let $L$ be [the discrete double power set of the reals](../discrete-supercontinuum/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../../theorems/countable-power-strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is not [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is not](../../theorems/countable-power-path-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/countable-power-has-dispersion-point.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../../theorems/countable-power-not-cds-of-not-td.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md), [locally connected](../../theorems/wedge-of-copies-locally-connected.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally path connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/countable-power-locally-path-connected.md).

The wedge is [first countable](../../theorems/wedge-of-copies-bases.md), since both $X$ and $L$ have this property. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequentially-discrete-implies-not-has-nontrivial-convergent-sequence.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../theorems/separable-implies-countable-chain-condition.md). It is not [second countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../../theorems/scattered-second-countable-implies-countable.md). The wedge does not satisfy the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $L$ [does not satisfy it](../../theorems/countable-chain-condition-discrete-implies-countable.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/countable-power-countably-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/countable-power-sigma-compact.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../theorems/lindelof-implies-countable-extent.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../theorems/countable-power-second-category.md). It has [more than $2^{\mathfrak c}$ points](../../theorems/wedge-of-copies-cardinality.md), because [$L$ has](../discrete-supercontinuum/cardinality-at-most-2-to-c.md).
