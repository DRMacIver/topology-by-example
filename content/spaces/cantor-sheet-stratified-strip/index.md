---
name: "Cantor sheet over the stratified product of the Cantor set and an interval"
construction:
  operator: cantor-sheet
  args: [stratified-strip]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Sheet TopologyByExample.StratifiedStrip.Space (ℕ → Bool) false"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the Cantor sheet over the stratified product of the Cantor set and an interval"
---
## Definition

Let $X$ be [the stratified product of the Cantor set and an interval](../stratified-strip/index.md). The space is the [Cantor sheet](../../operators/cantor-sheet.md) $\Sigma_C(X)$ over $X$. Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. The points are the pairs in $X\times C$, and the open sets are the unions of sets $U\setminus E$ with $U$ open in the product and $E$ countable.

## Description

The space $\Sigma_C(X)$ is [anticompact](../../theorems/cantor-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. It is [neither connected nor locally connected](../../theorems/cantor-sheet-connectedness.md). Since $X$ is [totally disconnected](../stratified-strip/totally-disconnected.md), so is the sheet.

The space $X$ is [functionally Hausdorff](../stratified-strip/functionally-hausdorff.md) but [not totally separated](../stratified-strip/totally-separated.md), and [the same holds for the sheet](../../theorems/cantor-sheet-separation.md). Moreover, $X$ is [pseudocompact](../stratified-strip/pseudocompact.md), and it satisfies [the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md). [Both statements are also true of the sheet](../../theorems/cantor-sheet-open-sets.md).

The sheet is [not countably metacompact](../../theorems/cantor-sheet-coverings.md). Since $X$ is [Lindelöf](../../theorems/second-countable-implies-lindelof.md), so is the sheet. The space $X$ is [not of the second category](../stratified-strip/second-category.md), and [the same holds for the sheet](../../theorems/cantor-sheet-category.md). Since $X$ has [cardinality at most $\mathfrak c$](../../theorems/cardinality-c-implies-cardinality-at-most-c.md), the sheet has [cardinality $\mathfrak c$](../../theorems/cantor-sheet-cardinality.md).
