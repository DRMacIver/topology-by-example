---
name: "Layered Cantor sheet over the continuum cube"
construction:
  operator: layered-cantor-sheet
  args: [continuum-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Sheet TopologyByExample.ContinuumCube (ℕ → Bool) true"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the layered Cantor sheet over the continuum cube"
---
## Definition

Let $X$ be [the continuum cube](../continuum-cube/index.md). The space is the [layered Cantor sheet](../../operators/layered-cantor-sheet.md) $\Sigma_C^{\ast}(X)$ over $X$. The points are the pairs $(x,c)$ in $X\times C$, where $C=\{0,1\}^{\mathbb N}$ is the Cantor set. Each $c\in C$ has a level, which is a natural number, and every nonempty open subset of $C$ contains uncountably many points of each level. The open sets are the unions of sets $U\setminus E$, where $U$ is open in the product and, for some $n$, only countably many points of $E$ have level at least $n$.

## Description

The space $\Sigma_C^{\ast}(X)$ is [anticompact](../../theorems/layered-cantor-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. It is [totally disconnected](../../theorems/layered-cantor-sheet-connectedness.md) and not locally connected.

The space $X$ is [functionally Hausdorff](../../theorems/k-omega-1-space-t2-implies-functionally-hausdorff.md) but [not totally separated](../../theorems/totally-separated-implies-totally-disconnected.md), and [the same holds for the sheet](../../theorems/layered-cantor-sheet-separation.md). Moreover, $X$ is [pseudocompact](../../theorems/countably-compact-implies-pseudocompact.md), and it satisfies [the countable chain condition](../../theorems/separable-implies-countable-chain-condition.md). [Both statements are also true of the sheet](../../theorems/layered-cantor-sheet-open-sets.md).

The sheet is [countably metacompact](../../theorems/layered-cantor-sheet-coverings.md), but it is neither metacompact nor Lindelöf. It is [meagre in itself](../../theorems/layered-cantor-sheet-category.md). The space $X$ has [cardinality at most $2^{\mathfrak c}$](../../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md) but [does not have cardinality at most $\mathfrak c$](../../theorems/contains-beta-nat-implies-not-cardinality-at-most-c.md), and [the same holds for the sheet](../../theorems/layered-cantor-sheet-cardinality.md).
