---
name: "Layered square sheet over the comb of copies of a countable connected space"
construction:
  operator: layered-square-sheet
  args: [roy-steps-comb]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Sheet TopologyByExample.RoyComb (unitInterval × unitInterval) true"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the layered square sheet over the comb of copies of a countable connected space"
---
## Definition

Let $X$ be [the comb of copies of a countable connected space](../roy-steps-comb/index.md). The space is the [layered square sheet](../../operators/layered-square-sheet.md) $\Sigma_Q^{\ast}(X)$ over $X$. The points are the pairs $(x,q)$ in $X\times Q$ with $Q=[0,1]\times[0,1]$. Each $q\in Q$ has a level, which is a natural number, and every nonempty open subset of $Q$ contains uncountably many points of each level. The open sets are the unions of sets $U\setminus E$, where $U$ is open in the product and, for some $n$, only countably many points of $E$ have level at least $n$.

## Description

The space $\Sigma_Q^{\ast}(X)$ is [anticompact](../../theorems/layered-square-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. The space $X$ is [connected](../roy-steps-comb/connected.md) and [locally connected](../roy-steps-comb/locally-connected.md), and [the same holds for the sheet](../../theorems/layered-square-sheet-connectedness.md). The sheet is not strongly connected, and it has no countable dispersion set.

The space $X$ is [Urysohn](../roy-steps-comb/urysohn.md) but [not functionally Hausdorff](../../theorems/functionally-hausdorff-f-space-implies-sequentially-discrete.md), and [the same holds for the sheet](../../theorems/layered-square-sheet-separation.md). Moreover, $X$ is [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md), and it satisfies [the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md). [Both statements are also true of the sheet](../../theorems/layered-square-sheet-open-sets.md).

The sheet is [countably metacompact](../../theorems/layered-square-sheet-coverings.md), but it is neither metacompact nor Lindelöf. It is [meagre in itself](../../theorems/layered-square-sheet-category.md). Since $X$ has [cardinality at most $\mathfrak c$](../../theorems/cardinality-less-than-c-implies-cardinality-at-most-c.md), the sheet has [cardinality $\mathfrak c$](../../theorems/layered-square-sheet-cardinality.md).
