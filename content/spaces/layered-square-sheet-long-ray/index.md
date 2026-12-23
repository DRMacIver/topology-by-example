---
name: "Layered square sheet over the long ray"
construction:
  operator: layered-square-sheet
  args: [long-ray]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Sheet TopologyByExample.LongRay (unitInterval × unitInterval) true"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the layered square sheet over the long ray"
---
## Definition

Let $X$ be [the long ray](../long-ray/index.md). The space is the [layered square sheet](../../operators/layered-square-sheet.md) $\Sigma_Q^{\ast}(X)$ over $X$. The points are the pairs $(x,q)$ in $X\times Q$ with $Q=[0,1]\times[0,1]$. Each $q\in Q$ has a level, which is a natural number, and every nonempty open subset of $Q$ contains uncountably many points of each level. The open sets are the unions of sets $U\setminus E$, where $U$ is open in the product and, for some $n$, only countably many points of $E$ have level at least $n$.

## Description

The space $\Sigma_Q^{\ast}(X)$ is [anticompact](../../theorems/layered-square-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. The space $X$ is [connected](../../theorems/path-connected-implies-connected.md) and [locally connected](../../theorems/locally-path-connected-implies-locally-connected.md), and [the same holds for the sheet](../../theorems/layered-square-sheet-connectedness.md). The sheet is not strongly connected, and it has no countable dispersion set.

The space $X$ is [functionally Hausdorff](../../theorems/locally-half-line-t2-implies-functionally-hausdorff.md), and so is [the sheet](../../theorems/layered-square-sheet-separation.md). Moreover, $X$ is [pseudocompact](../../theorems/countably-compact-implies-pseudocompact.md), and it [does not satisfy the countable chain condition](../long-ray/countable-chain-condition.md). [Both statements are also true of the sheet](../../theorems/layered-square-sheet-open-sets.md).

The sheet is [countably metacompact](../../theorems/layered-square-sheet-coverings.md), but it is neither metacompact nor Lindelöf. It is [meagre in itself](../../theorems/layered-square-sheet-category.md). Since $X$ has [cardinality at most $\mathfrak c$](../../theorems/cardinality-c-implies-cardinality-at-most-c.md), the sheet has [cardinality $\mathfrak c$](../../theorems/layered-square-sheet-cardinality.md).
