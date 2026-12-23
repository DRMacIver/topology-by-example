---
name: "Wedge of copies of the lexicographically ordered Hilbert cube over the stratified product of the Cantor set and an interval"
construction:
  operator: wedge-of-copies
  args: [lexicographic-hilbert-cube, stratified-strip]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.WedgeOfCopies.nonempty, lean_proof: "by have : Nontrivial TopologyByExample.StratifiedStrip.Space := (by nontrivial_of_literal (TopologyByExample.StratifiedStrip.not_sigmaCompactSpace)); exact TopologyByExample.WedgeOfCopies.nonempty"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.WedgeOfCopies.nontrivial, lean_proof: "by have : Nontrivial TopologyByExample.StratifiedStrip.Space := (by nontrivial_of_literal (TopologyByExample.StratifiedStrip.not_sigmaCompactSpace)); exact TopologyByExample.WedgeOfCopies.nontrivial"}
lean:
  type: "TopologyByExample.WedgeOfCopies TopologyByExample.LexicographicHilbertCube TopologyByExample.StratifiedStrip.Space"
  module: TopologyByExample.Spaces.WedgeOfCopiesFurtherSpaces
forms:
  subject: "the wedge of copies of the lexicographically ordered Hilbert cube over the stratified product of the Cantor set and an interval"
---
## Definition

Let $X$ be [the lexicographically ordered Hilbert cube](../lexicographic-hilbert-cube/index.md), and let $L$ be [the stratified product of the Cantor set and an interval](../stratified-strip/index.md). The space is the [wedge of copies](../../operators/wedge-of-copies.md) $X\bowtie L$ of $X$ over $L$. It is obtained from the set $X\times L$ by identifying all points $(x_0,l)$ with $l\in L$ to one point, the vertex. Here $x_0$ is an arbitrary point of $X$, which we fix. The complement of the vertex is open and has the product topology. A neighbourhood of the vertex contains all points $(x,l)$ with $l\in L$ and $x$ in some neighbourhood of $x_0$.

## Description

The space $X$ is [connected](../lexicographic-hilbert-cube/connected.md) but not [strongly connected](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md), and [the same holds for the wedge](../../theorems/wedge-of-copies-connected.md). The wedge has no [dispersion point](../../theorems/wedge-of-copies-dispersion.md), since $X$ [has none](../../theorems/dispersion-point-implies-countable-dispersion-set.md). It does not even have a [countable dispersion set](../../theorems/wedge-of-copies-countable-dispersion-set.md), since $X$ [has none](../lexicographic-hilbert-cube/has-countable-dispersion-set.md).

The wedge is [Urysohn](../../theorems/wedge-of-copies-separation.md), [semiregular](../../theorems/wedge-of-copies-semiregular.md) and [totally path disconnected](../../theorems/wedge-of-copies-paths.md), since both $X$ and $L$ have these properties. It is not [locally connected](../../theorems/wedge-of-copies-locally-connected.md), because $L$ [is not](../../theorems/locally-connected-totally-disconnected-implies-discrete.md).

The wedge is [first countable](../../theorems/wedge-of-copies-bases.md), since both $X$ and $L$ have this property. It is not [sequentially discrete](../../theorems/wedge-of-copies-sequentially-discrete.md), because $X$ [is not](../../theorems/sequential-sequentially-discrete-implies-discrete.md). It is not [separable](../../theorems/wedge-of-copies-density.md), because $X$ [is not](../../theorems/separable-implies-countable-chain-condition.md). It is not [second countable](../../theorems/wedge-of-copies-bases.md), because $X$ [is not](../../theorems/second-countable-implies-separable.md). The wedge does not satisfy the [countable chain condition](../../theorems/wedge-of-copies-density.md), because $X$ [does not satisfy it](../lexicographic-hilbert-cube/countable-chain-condition.md).

The wedge is not [countably compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../../theorems/metacompact-countably-compact-implies-compact.md). It is not [σ-compact](../../theorems/wedge-of-copies-compactness.md), because $L$ [is not](../stratified-strip/sigma-compact.md). It is [meagre in itself](../../theorems/wedge-of-copies-category.md), because $L$ [is](../stratified-strip/second-category.md).
