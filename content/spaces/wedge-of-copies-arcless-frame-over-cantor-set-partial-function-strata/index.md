---
name: "Wedge of copies of the arcless frame over the Cantor set stratified by finite partial functions"
construction:
  operator: wedge-of-copies
  args: [arcless-frame, cantor-set-partial-function-strata]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.SineFrame.Frame TopologyByExample.CohenCantor.Space"
  module: TopologyByExample.Spaces.WedgeOfCopiesSpaces
forms:
  subject: "the wedge of copies of the arcless frame over the Cantor set stratified by finite partial functions"
---
## Definition

Let $X$ be [the arcless frame](../arcless-frame/index.md), and let $L$ be [the Cantor set stratified by finite partial functions](../cantor-set-partial-function-strata/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../arcless-frame/connected.md) but not [strongly connected](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-biconnected.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $X$ [is not](../../theorems/locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete.md).

The wedge is [first countable](../../theorems/wedge-of-copies-bases.md), since both $X$ and $L$ have this property. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequentially-discrete-frechet-urysohn-implies-discrete.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $L$ [is not](../cantor-set-partial-function-strata/separable.md). It is not [second countable](../../theorems/wedge-of-copies-bases.md), because $L$ [is not](../../theorems/second-countable-implies-separable.md). It satisfies the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $X$ is [separable](../../theorems/sigma-compact-submetrizable-implies-separable.md) and $L$ [satisfies the condition](../cantor-set-partial-function-strata/countable-chain-condition.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/first-countable-t2-countably-compact-implies-regular.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/sigma-compact-implies-lindelof.md). It is not [Lindelöf](../../theorems/wedge-of-copies-coverings.md), because $L$ [is not](../cantor-set-partial-function-strata/lindelof.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../cantor-set-partial-function-strata/second-category.md).
