---
name: "Wedge of copies of the clopen dispersion tree over the countable space with two dense sets declared open"
construction:
  operator: wedge-of-copies
  args: [clopen-dispersion-tree, twin-dense-countable-space]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nontrivial TopologyByExample.TwinCantor.CountableSpace := (by nontrivial_of_literal (TopologyByExample.TwinCantor.countable_not_regularSpace)); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nontrivial TopologyByExample.TwinCantor.CountableSpace := (by nontrivial_of_literal (TopologyByExample.TwinCantor.countable_not_regularSpace)); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.ClopenDispersionTree.Space TopologyByExample.TwinCantor.CountableSpace"
  module: TopologyByExample.Spaces.WedgeOfCopiesSpaces
forms:
  subject: "the wedge of copies of the clopen dispersion tree over the countable space with two dense sets declared open"
---
## Definition

Let $X$ be [the clopen dispersion tree](../clopen-dispersion-tree/index.md), and let $L$ be [the countable space with two dense sets declared open](../twin-dense-countable-space/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. The point $x_0$ is the one whose complement in $X$ is totally disconnected. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../../theorems/biconnected-implies-connected.md) but not [strongly connected](../../theorems/shrinking-strongly-connected-implies-compact.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). Since $X$ has a [dispersion point](../clopen-dispersion-tree/has-dispersion-point.md) and $L$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), the wedge has a [dispersion point](../../theorems/wedge-of-copies-dispersion.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md).

The wedge is [separable](../../theorems/wedge-of-copies-density.md), [first countable](../../theorems/wedge-of-copies-bases.md) and [second countable](../../theorems/wedge-of-copies-bases.md), since both $X$ and $L$ have these properties. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequentially-discrete-frechet-urysohn-implies-discrete.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/lindelof-countably-compact-implies-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/sigma-compact-t2-normal-biconnected-implies-subsingleton.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../twin-dense-countable-space/second-category.md).
