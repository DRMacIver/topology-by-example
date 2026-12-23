---
name: "Layered square sheet over the circle power indexed by the subsets of the real line"
construction:
  operator: layered-square-sheet
  args: [large-circle-power]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Sheet TopologyByExample.LargeCirclePower.Space (unitInterval × unitInterval) true"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the layered square sheet over the circle power indexed by the subsets of the real line"
---
## Definition

Let $X$ be [the circle power indexed by the subsets of the real line](../large-circle-power/index.md). The space is the [layered square sheet](../../operators/layered-square-sheet.md) $\Sigma_Q^{\ast}(X)$ over $X$. The points are the pairs $(x,q)$ in $X\times Q$ with $Q=[0,1]\times[0,1]$. Each $q\in Q$ has a level, which is a natural number, and every nonempty open subset of $Q$ contains uncountably many points of each level. The open sets are the unions of sets $U\setminus E$, where $U$ is open in the product and, for some $n$, only countably many points of $E$ have level at least $n$.

## Description

The space $\Sigma_Q^{\ast}(X)$ is [anticompact](../../theorems/layered-square-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. The space $X$ is [connected](../large-circle-power/connected.md) and [locally connected](../../theorems/regular-strongly-locally-homogeneous-open-components-implies-locally-connected.md), and [the same holds for the sheet](../../theorems/layered-square-sheet-connectedness.md). The sheet is not strongly connected, and it has no countable dispersion set.

The space $X$ is [functionally Hausdorff](../../theorems/k-omega-1-space-t2-implies-functionally-hausdorff.md), and so is [the sheet](../../theorems/layered-square-sheet-separation.md). Moreover, $X$ is [pseudocompact](../../theorems/countably-compact-implies-pseudocompact.md), and it satisfies [the countable chain condition](../../theorems/compact-admits-group-implies-ccc.md). [Both statements are also true of the sheet](../../theorems/layered-square-sheet-open-sets.md).

The sheet is [countably metacompact](../../theorems/layered-square-sheet-coverings.md), but it is neither metacompact nor Lindelöf. It is [meagre in itself](../../theorems/layered-square-sheet-category.md). The space $X$ [does not have cardinality at most $2^{\mathfrak c}$](../large-circle-power/cardinality-at-most-2-to-c.md), and [the same holds for the sheet](../../theorems/layered-square-sheet-cardinality.md).
