---
name: "Wedge of copies of a nonseparative layered space with a dispersion point over the Jones chain of the Franklin–Rajagopalan plank with a Franklin compactum"
construction:
  operator: wedge-of-copies
  args: [layered-dispersion-separable-rooted-rays, franklin-rajagopalan-chain-plus-franklin-compact]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nontrivial (TopologyByExample.Layered (TopologyByExample.LayerBases.Fan.layer TopologyByExample.LayerBases.CantorAbsolute false (TopologyByExample.Hanging TopologyByExample.Fork ℕ))) := TopologyByExample.Layered.value_nontrivial; exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nontrivial (TopologyByExample.Layered (TopologyByExample.LayerBases.Fan.layer TopologyByExample.LayerBases.CantorAbsolute false (TopologyByExample.Hanging TopologyByExample.Fork ℕ))) := TopologyByExample.Layered.value_nontrivial; exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies (TopologyByExample.Layered (TopologyByExample.LayerBases.Fan.layer TopologyByExample.LayerBases.CantorAbsolute false (TopologyByExample.Hanging TopologyByExample.Fork ℕ))) (TopologyByExample.FranklinRajagopalanChain ⊕ TopologyByExample.FranklinCompact.Space)"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of a nonseparative layered space with a dispersion point over the Jones chain of the Franklin–Rajagopalan plank with a Franklin compactum"
---
## Definition

Let $X$ be [the layered topology over a separable space with a dispersion point of cardinality $\mathfrak c$, for an order that is not separative and has a least element and no maximal one](../layered-dispersion-separable-rooted-rays/index.md), and let $L$ be [the disjoint sum of the Jones chain of the Franklin–Rajagopalan plank and Franklin's compactum](../franklin-rajagopalan-chain-plus-franklin-compact/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. The point $x_0$ is the one whose complement in $X$ is totally disconnected. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../../families/layered-topologies/values/has-dispersion-point.md) but not [strongly connected](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). Since $X$ has a [dispersion point](../../families/layered-topologies/values/has-dispersion-point.md) and $L$ is [totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md), the wedge has a [dispersion point](../../theorems/wedge-of-copies-dispersion.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [semiregular](../../theorems/wedge-of-copies-semiregular.md), because $X$ [is not](../../families/layered-topologies/values/not-semiregular.md). It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/dispersion-point-locally-connected-implies-path-connected.md).

The wedge is [separable](../../theorems/wedge-of-copies-density.md), since both $X$ and $L$ have this property. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $L$ [is not](../../theorems/sequentially-discrete-sequentially-compact-implies-finite.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [countably tight](../../theorems/wedge-of-copies-tightness.md), because $X$ [is not](../../families/layered-topologies/values/countable-tightness.md).

The wedge is [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is](../../families/layered-topologies/values/countably-compact.md) and $L$ is [sequentially compact](../../theorems/sum-sequentially-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/sigma-compact-implies-lindelof.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $X$ [is not](../../families/layered-topologies/values/lindelof.md). It is not [metacompact](../../theorems/wedge-of-copies-coverings.md), because $X$ [is not](../../families/layered-topologies/values/metacompact.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../families/layered-topologies/values/meagre.md).
