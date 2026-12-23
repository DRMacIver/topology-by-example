---
name: "Square sheet over the comb of rational grids"
construction:
  operator: square-sheet
  args: [grid-comb]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Sheet TopologyByExample.GridAttachment.Comb (unitInterval × unitInterval) false"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the square sheet over the comb of rational grids"
---
## Definition

Let $X$ be [the comb of rational grids](../grid-comb/index.md). The space is the [square sheet](../../operators/square-sheet.md) $\Sigma_Q(X)$ over $X$. The points are the pairs in $X\times Q$ with $Q=[0,1]\times[0,1]$, and the open sets are the unions of sets $U\setminus E$ with $U$ open in the product and $E$ countable.

## Description

The space $\Sigma_Q(X)$ is [anticompact](../../theorems/square-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. The space $X$ is [connected](../grid-comb/connected.md) and [locally connected](../../theorems/locally-path-connected-implies-locally-connected.md), and [the same holds for the sheet](../../theorems/square-sheet-connectedness.md). The sheet is not strongly connected, and it has no countable dispersion set.

The space $X$ is [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md), and so is [the sheet](../../theorems/square-sheet-separation.md). Moreover, $X$ is [not pseudocompact](../../theorems/normal-countably-paracompact-pseudocompact-implies-countably-compact.md), and it satisfies [the countable chain condition](../../theorems/hereditarily-lindelof-implies-countable-chain-condition.md). [Both statements are also true of the sheet](../../theorems/square-sheet-open-sets.md).

The sheet is [not countably metacompact](../../theorems/square-sheet-coverings.md). Since $X$ is [Lindelöf](../../theorems/sigma-compact-implies-lindelof.md), so is the sheet. The space $X$ is [not of the second category](../grid-comb/second-category.md), and [the same holds for the sheet](../../theorems/square-sheet-category.md). Since $X$ has [cardinality at most $\mathfrak c$](../../theorems/hereditarily-lindelof-countable-dispersion-continuum.md), the sheet has [cardinality $\mathfrak c$](../../theorems/square-sheet-cardinality.md).
