---
name: "Wedge of copies of the dispersion extension of the split complete Erdős space over the rigid tree layer with a closed first level"
construction:
  operator: wedge-of-copies
  args: [erdos-split-dispersion-baire, refined-rigid-tree]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.ErdosSplit.DispersionBaire TopologyByExample.RigidTreeRefinement.X"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the dispersion extension of the split complete Erdős space over the rigid tree layer with a closed first level"
---
## Definition

Let $X$ be [the norm-shell dispersion extension of the sequence-split complete Erdős space](../erdos-split-dispersion-baire/index.md), and let $L$ be [the rigid tree layer with a closed first level](../refined-rigid-tree/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. The point $x_0$ is the one whose complement in $X$ is totally disconnected. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../erdos-split-dispersion-baire/has-dispersion-point.md) but not [strongly connected](../../theorems/strongly-connected-implies-pseudocompact.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). Since $X$ has a [dispersion point](../erdos-split-dispersion-baire/has-dispersion-point.md) and $L$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the wedge has a [dispersion point](../../theorems/wedge-of-copies-dispersion.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [semiregular](../../theorems/wedge-of-copies-semiregular.md), because $L$ [is not](../refined-rigid-tree/semiregular.md). It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../erdos-split-dispersion-baire/locally-connected.md).

The wedge is [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md) and [separable](../../theorems/wedge-of-copies-density.md), since both $X$ and $L$ have these properties. It is not [anticompact](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/contains-beta-nat-implies-not-anticompact.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [countably tight](../../theorems/wedge-of-copies-tightness.md), because $X$ contains a [copy of $\beta\mathbb N$](../erdos-split-dispersion-baire/contains-beta-nat.md) and hence [is not](../../theorems/contains-beta-nat-implies-not-countable-tightness.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/countably-compact-implies-pseudocompact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../erdos-split-dispersion-baire/sigma-compact.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../../theorems/countable-t1-second-category-implies-isolated-point.md).
