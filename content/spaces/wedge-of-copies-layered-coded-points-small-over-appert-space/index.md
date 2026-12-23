---
name: "Wedge of copies of the small layered space of coded points over Appert space"
construction:
  operator: wedge-of-copies
  args: [layered-coded-points-small, appert-space]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nonempty TopologyByExample.Appert := (by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nonempty TopologyByExample.Appert := (by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies (TopologyByExample.CodedPoints ℝ true) TopologyByExample.Appert"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the small layered space of coded points over Appert space"
---
## Definition

Let $X$ be [the layered space of coded points for a set of cardinality at most $\mathfrak c$](../layered-coded-points-small/index.md), and let $L$ be [Appert space](../appert-space/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../../families/layered-coded-points/values/connected.md) but not [strongly connected](../../theorems/strongly-connected-implies-pseudocompact.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-countable-dispersion-set.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../../families/layered-coded-points/values/has-countable-dispersion-set.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $L$ [is not](../../theorems/locally-connected-totally-disconnected-implies-discrete.md).

The wedge is [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md) and [anticompact](../../theorems/wedge-of-copies-sequentially-discrete.md), since both $X$ and $L$ have these properties. It is not [separable](../../theorems/wedge-of-copies-density.md), because $X$ [is not](../../families/layered-coded-points/values/separable.md). It is not [first countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/first-countable-implies-frechet-urysohn.md). It is not even [countably tight](../../theorems/wedge-of-copies-tightness.md), because $X$ [is not](../../families/layered-coded-points/values/countable-tightness.md). It satisfies the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $L$ is [separable](../../theorems/countable-implies-separable.md) and $X$ [satisfies the condition](../../families/layered-coded-points/values/countable-chain-condition.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/countably-compact-implies-pseudocompact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $X$ [is not](../../theorems/sigma-compact-t2-implies-metacompact.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $X$ [is not](../../theorems/lindelof-countably-metacompact-implies-metacompact.md). It is not [metacompact](../../theorems/wedge-of-copies-coverings.md), because $X$ [is not](../../families/layered-coded-points/values/metacompact.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $X$ [is](../../families/layered-coded-points/values/second-category.md).
