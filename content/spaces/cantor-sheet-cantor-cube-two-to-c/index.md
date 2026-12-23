---
name: "Cantor sheet over the Cantor cube of weight $2^{\\mathfrak{c}}$"
construction:
  operator: cantor-sheet
  args: [cantor-cube-two-to-c]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by have : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty; infer_instance"}
lean:
  type: "TopologyByExample.Sheet TopologyByExample.CantorCubeTwoToC.Space (ℕ → Bool) false"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the Cantor sheet over the Cantor cube of weight $2^{\\mathfrak{c}}$"
---
## Definition

Let $X$ be [the Cantor cube of weight $2^{\mathfrak{c}}$](../cantor-cube-two-to-c/index.md). The space is the [Cantor sheet](../../operators/cantor-sheet.md) $\Sigma_C(X)$ over $X$. Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. The points are the pairs in $X\times C$, and the open sets are the unions of sets $U\setminus E$ with $U$ open in the product and $E$ countable.

## Description

The space $\Sigma_C(X)$ is [anticompact](../../theorems/cantor-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. It is [neither connected nor locally connected](../../theorems/cantor-sheet-connectedness.md). Since $X$ is [totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md), so is the sheet.

The space $X$ is [totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md), and so is [the sheet](../../theorems/cantor-sheet-separation.md). Moreover, $X$ is [pseudocompact](../../theorems/countably-compact-implies-pseudocompact.md), and it satisfies [the countable chain condition](../../theorems/dyadic-implies-ccc.md). [Both statements are also true of the sheet](../../theorems/cantor-sheet-open-sets.md).

The sheet is [not countably metacompact](../../theorems/cantor-sheet-coverings.md). Since $X$ is [Lindelöf](../../theorems/sigma-compact-implies-lindelof.md), so is the sheet. The space $X$ is of [the second category](../../theorems/functionally-hausdorff-pseudocompact-sigma-compact-implies-second-category.md), and [the same holds for the sheet](../../theorems/cantor-sheet-category.md). The space $X$ [does not have cardinality at most $2^{\mathfrak c}$](../cantor-cube-two-to-c/cardinality-at-most-2-to-c.md), and [the same holds for the sheet](../../theorems/cantor-sheet-cardinality.md).
