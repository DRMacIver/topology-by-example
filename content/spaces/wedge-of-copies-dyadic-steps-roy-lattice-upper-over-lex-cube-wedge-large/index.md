---
name: "Wedge of copies of the space of dyadic step functions with values in Roy's lattice without its lowest line over the lexicographic Hilbert cube wedge with more than $2^{\\mathfrak c}$ arms"
construction:
  operator: wedge-of-copies
  args: [dyadic-steps-roy-lattice-upper, lex-cube-wedge-large]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nontrivial (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper) := (by nontrivial_of_literal (TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace (X := TopologyByExample.RoyLattice.Upper))); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nontrivial (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper) := (by nontrivial_of_literal (TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace (X := TopologyByExample.RoyLattice.Upper))); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper) (TopologyByExample.ExceptionWedge.Space (Set (Set ℝ)) false TopologyByExample.LexCubeWedge.origin)"
  module: TopologyByExample.Spaces.WedgeOfCopiesSpaces
forms:
  subject: "the wedge of copies of the space of dyadic step functions with values in Roy's lattice without its lowest line over the lexicographic Hilbert cube wedge with more than $2^{\\mathfrak c}$ arms"
---
## Definition

Let $X$ be [the space of dyadic step functions with values in Roy's lattice without its lowest line](../dyadic-steps-roy-lattice-upper/index.md), and let $L$ be [the lexicographic Hilbert cube wedge with more than $2^{\mathfrak c}$ arms](../lex-cube-wedge-large/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../../theorems/dyadic-step-functions-strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is not [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is not](../../theorems/path-connected-implies-open-path-components.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md), [locally connected](../../theorems/wedge-of-copies-locally-connected.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally path connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md).

The wedge is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/dyadic-step-functions-not-sequentially-discrete.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../theorems/separable-implies-countable-chain-condition.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../../families/lex-cube-wedges/values/first-countable.md). It is [countably tight](../../theorems/wedge-of-copies-tightness.md), because $L$ [is](../../theorems/sequential-implies-countable-tightness.md) and $X$ is even [first countable](../../theorems/dyadic-step-functions-first-countable.md). The wedge does not satisfy the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $L$ [does not satisfy it](../../families/lex-cube-wedges/values/countable-chain-condition.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/first-countable-t2-countably-compact-implies-regular.md). It is [σ-compact](../../theorems/wedge-of-copies-compactness.md), since both $X$ and $L$ have this property. It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../theorems/dyadic-step-functions-not-second-category.md). It has [more than $2^{\mathfrak c}$ points](../../theorems/wedge-of-copies-cardinality.md), because [$L$ has](../../families/lex-cube-wedges/values/cardinality-at-most-2-to-c.md).
