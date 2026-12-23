---
name: "Square sheet over the torus"
construction:
  operator: square-sheet
  args: [torus]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Sheet (Circle × Circle) (unitInterval × unitInterval) false"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the square sheet over the torus"
---
## Definition

Let $X$ be [the torus](../torus/index.md). The space is the [square sheet](../../operators/square-sheet.md) $\Sigma_Q(X)$ over $X$. The points are the pairs in $X\times Q$ with $Q=[0,1]\times[0,1]$, and the open sets are the unions of sets $U\setminus E$ with $U$ open in the product and $E$ countable.

## Description

The space $\Sigma_Q(X)$ is [anticompact](../../theorems/square-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. The space $X$ is [connected](../../theorems/product-connected.md) and [locally connected](../../theorems/product-locally-connected.md), and [the same holds for the sheet](../../theorems/square-sheet-connectedness.md). The sheet is not strongly connected, and it has no countable dispersion set.

The space $X$ is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md), and so is [the sheet](../../theorems/square-sheet-separation.md). Moreover, $X$ is [pseudocompact](../../theorems/product-pseudocompact-compact-factor.md), and it satisfies [the countable chain condition](../../theorems/product-countable-chain-condition-separable.md). [Both statements are also true of the sheet](../../theorems/square-sheet-open-sets.md).

The sheet is [not countably metacompact](../../theorems/square-sheet-coverings.md). Since $X$ is [Lindelöf](../../theorems/product-lindelof-compact-factor.md), so is the sheet. The space $X$ is of [the second category](../../theorems/product-locally-compact-second-category-left.md), and [the same holds for the sheet](../../theorems/square-sheet-category.md). Since $X$ has [cardinality at most $\mathfrak c$](../../theorems/product-cardinality-at-most-c.md), the sheet has [cardinality $\mathfrak c$](../../theorems/square-sheet-cardinality.md).
