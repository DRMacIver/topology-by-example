---
name: "Square sheet over the Hilbert cube with one dense set declared open"
construction:
  operator: square-sheet
  args: [one-dense-hilbert-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Sheet TopologyByExample.OneDenseCube.Space (unitInterval × unitInterval) false"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the square sheet over the Hilbert cube with one dense set declared open"
---
## Definition

Let $X$ be [the Hilbert cube with one dense set declared open](../one-dense-hilbert-cube/index.md). The space is the [square sheet](../../operators/square-sheet.md) $\Sigma_Q(X)$ over $X$. The points are the pairs in $X\times Q$ with $Q=[0,1]\times[0,1]$, and the open sets are the unions of sets $U\setminus E$ with $U$ open in the product and $E$ countable.

## Description

The space $\Sigma_Q(X)$ is [anticompact](../../theorems/square-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. The space $X$ is [connected](../../theorems/path-connected-implies-connected.md) and [locally connected](../../theorems/locally-path-connected-implies-locally-connected.md), and [the same holds for the sheet](../../theorems/square-sheet-connectedness.md). The sheet is not strongly connected, and it has no countable dispersion set.

The space $X$ is [functionally Hausdorff](../one-dense-hilbert-cube/functionally-hausdorff.md), and so is [the sheet](../../theorems/square-sheet-separation.md). Moreover, $X$ is [pseudocompact](../one-dense-hilbert-cube/pseudocompact.md), and it satisfies [the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md). [Both statements are also true of the sheet](../../theorems/square-sheet-open-sets.md).

The sheet is [not countably metacompact](../../theorems/square-sheet-coverings.md). Since $X$ is [Lindelöf](../../theorems/second-countable-implies-lindelof.md), so is the sheet. The space $X$ is [not of the second category](../one-dense-hilbert-cube/second-category.md), and [the same holds for the sheet](../../theorems/square-sheet-category.md). Since $X$ has [cardinality at most $\mathfrak c$](../../theorems/cardinality-c-implies-cardinality-at-most-c.md), the sheet has [cardinality $\mathfrak c$](../../theorems/square-sheet-cardinality.md).
