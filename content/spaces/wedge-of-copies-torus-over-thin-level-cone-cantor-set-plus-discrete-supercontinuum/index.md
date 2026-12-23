---
name: "Wedge of copies of the torus over the thin level cone over a Cantor set and a discrete space with more than $2^{\\mathfrak c}$ points"
construction:
  operator: wedge-of-copies
  args: [torus, thin-level-cone-cantor-set-plus-discrete-supercontinuum]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nontrivial (Circle × Circle) := (let _ := TopologyByExample.Circle.nontrivial; inferInstance); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nontrivial (Circle × Circle) := (let _ := TopologyByExample.Circle.nontrivial; inferInstance); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies (Circle × Circle) (TopologyByExample.LevelCone TopologyByExample.ThinLevels ((ℕ → Bool) ⊕ TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum))"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the torus over the thin level cone over a Cantor set and a discrete space with more than $2^{\\mathfrak c}$ points"
---
## Definition

Let $X$ be [the torus](../torus/index.md), and let $L$ be [the thin level cone over the disjoint union of the Cantor set and the discrete double power set of the reals](../thin-level-cone-cantor-set-plus-discrete-supercontinuum/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [path connected](../../theorems/product-path-connected.md) but not [strongly connected](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-countable-dispersion-set.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../torus/has-countable-dispersion-set.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md) and [semiregular](../../theorems/wedge-of-copies-semiregular.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $L$ [is not](../../theorems/thin-level-cone-local-connectedness.md).

The wedge is [first countable](../../theorems/wedge-of-copies-bases.md), since both $X$ and $L$ have this property. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequentially-discrete-implies-totally-path-disconnected.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../../theorems/thin-level-cone-density.md). It is not [second countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../../theorems/thin-level-cone-bases.md). The wedge does not satisfy the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $L$ [does not satisfy it](../../theorems/thin-level-cone-density.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/thin-level-cone-compactness.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/thin-level-cone-coverings.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../../theorems/thin-level-cone-coverings.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../../theorems/thin-level-cone-category.md). It has [more than $2^{\mathfrak c}$ points](../../theorems/wedge-of-copies-cardinality.md), because [$L$ has](../../theorems/thin-level-cone-cardinality.md).
