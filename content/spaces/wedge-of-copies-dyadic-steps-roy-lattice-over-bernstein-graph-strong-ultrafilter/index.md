---
name: "Wedge of copies of the space of dyadic step functions with values in Roy's lattice space over the graph with Bernstein edges over the strong ultrafilter topology"
construction:
  operator: wedge-of-copies
  args: [dyadic-steps-roy-lattice, bernstein-graph-strong-ultrafilter]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nontrivial (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Space) := (by have : Nontrivial (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Space) := (by by_contra h; have := not_nontrivial_iff_subsingleton.1 h; exact TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace (X := TopologyByExample.RoyLattice.Space) inferInstance); infer_instance); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nontrivial (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Space) := (by have : Nontrivial (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Space) := (by by_contra h; have := not_nontrivial_iff_subsingleton.1 h; exact TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace (X := TopologyByExample.RoyLattice.Space) inferInstance); infer_instance); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Space) (TopologyByExample.DenseBernsteinGraph.onDense TopologyByExample.StrongUltrafilter)"
  module: TopologyByExample.Spaces.WedgeOfCopiesSpaces
forms:
  subject: "the wedge of copies of the space of dyadic step functions with values in Roy's lattice space over the graph with Bernstein edges over the strong ultrafilter topology"
---
## Definition

Let $X$ be [the space of dyadic step functions with values in Roy's lattice space](../dyadic-steps-roy-lattice/index.md), and let $L$ be [the graph with Bernstein edges over the strong ultrafilter topology](../bernstein-graph-strong-ultrafilter/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [strongly connected](../../theorems/dyadic-step-functions-strongly-connected.md), and so is [the wedge](../../theorems/wedge-of-copies-connected.md). The wedge is not [path connected](../../theorems/wedge-of-copies-connected.md), since $X$ [is not](../../theorems/path-connected-implies-open-path-components.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [locally connected](../../theorems/wedge-of-copies-locally-connected.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [semiregular](../../theorems/wedge-of-copies-semiregular.md), because $X$ [is not](../../theorems/dyadic-step-functions-semiregular.md). It is not [locally path connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/totally-path-disconnected-locally-path-connected-implies-discrete.md).

The wedge is [separable](../../theorems/wedge-of-copies-density.md), since both $X$ and $L$ have this property. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/dyadic-step-functions-not-sequentially-discrete.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../../theorems/bernstein-graph-sequences.md). It is not even [sequential](../../theorems/wedge-of-copies-tightness.md), because $L$ [is not](../../theorems/bernstein-graph-sequences.md). It is [countably tight](../../theorems/wedge-of-copies-tightness.md), because $L$ [is](../../theorems/bernstein-graph-sequences.md) and $X$ is even [first countable](../../theorems/dyadic-step-functions-first-countable.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/first-countable-t2-countably-compact-implies-regular.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/bernstein-graph-edges.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../theorems/bernstein-graph-countable-base.md). It is not [metacompact](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../theorems/bernstein-graph-refinements.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../theorems/dyadic-step-functions-not-second-category.md).
