---
name: "Cantor sheet over the sequence-split Erdős space"
construction:
  operator: cantor-sheet
  args: [split-iter-erdos]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Sheet TopologyByExample.ErdosSplit.Erdos (ℕ → Bool) false"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the Cantor sheet over the sequence-split Erdős space"
---
## Definition

Let $X$ be [the sequence-split Erdős space](../split-iter-erdos/index.md). The space is the [Cantor sheet](../../operators/cantor-sheet.md) $\Sigma_C(X)$ over $X$. Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. The points are the pairs in $X\times C$, and the open sets are the unions of sets $U\setminus E$ with $U$ open in the product and $E$ countable.

## Description

The space $\Sigma_C(X)$ is [anticompact](../../theorems/cantor-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. It is [neither connected nor locally connected](../../theorems/cantor-sheet-connectedness.md). Since $X$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), so is the sheet.

The space $X$ is [totally separated](../split-iter-erdos/totally-separated.md), and so is [the sheet](../../theorems/cantor-sheet-separation.md). Moreover, $X$ is [not pseudocompact](../../theorems/fully-t4-pseudocompact-implies-compact.md), and it satisfies [the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md). [Both statements are also true of the sheet](../../theorems/cantor-sheet-open-sets.md).

The sheet is [not countably metacompact](../../theorems/cantor-sheet-coverings.md). Since $X$ is [Lindelöf](../split-iter-erdos/lindelof.md), so is the sheet. The space $X$ is [not of the second category](../split-iter-erdos/second-category.md), and [the same holds for the sheet](../../theorems/cantor-sheet-category.md). The space $X$ has [cardinality at most $2^{\mathfrak c}$](../split-iter-erdos/cardinality-at-most-2-to-c.md) but [does not have cardinality at most $\mathfrak c$](../../theorems/contains-beta-nat-implies-not-cardinality-at-most-c.md), and [the same holds for the sheet](../../theorems/cantor-sheet-cardinality.md).
