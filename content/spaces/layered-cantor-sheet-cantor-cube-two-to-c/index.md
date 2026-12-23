---
name: "Layered Cantor sheet over the Cantor cube of weight $2^{\\mathfrak{c}}$"
construction:
  operator: layered-cantor-sheet
  args: [cantor-cube-two-to-c]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by have : Nonempty TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.nonempty; infer_instance"}
lean:
  type: "TopologyByExample.Sheet TopologyByExample.CantorCubeTwoToC.Space (ℕ → Bool) true"
  module: TopologyByExample.Spaces.SheetAndFanSpaces
forms:
  subject: "the layered Cantor sheet over the Cantor cube of weight $2^{\\mathfrak{c}}$"
---
## Definition

Let $X$ be [the Cantor cube of weight $2^{\mathfrak{c}}$](../cantor-cube-two-to-c/index.md). The space is the [layered Cantor sheet](../../operators/layered-cantor-sheet.md) $\Sigma_C^{\ast}(X)$ over $X$. The points are the pairs $(x,c)$ in $X\times C$, where $C=\{0,1\}^{\mathbb N}$ is the Cantor set. Each $c\in C$ has a level, which is a natural number, and every nonempty open subset of $C$ contains uncountably many points of each level. The open sets are the unions of sets $U\setminus E$, where $U$ is open in the product and, for some $n$, only countably many points of $E$ have level at least $n$.

## Description

The space $\Sigma_C^{\ast}(X)$ is [anticompact](../../theorems/layered-cantor-sheet-small-sets.md). It is neither separable nor countably tight, and it is neither semiregular nor countably paracompact. It is [totally disconnected](../../theorems/layered-cantor-sheet-connectedness.md) and not locally connected.

The space $X$ is [totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md), and so is [the sheet](../../theorems/layered-cantor-sheet-separation.md). Moreover, $X$ is [pseudocompact](../../theorems/countably-compact-implies-pseudocompact.md), and it satisfies [the countable chain condition](../../theorems/dyadic-implies-ccc.md). [Both statements are also true of the sheet](../../theorems/layered-cantor-sheet-open-sets.md).

The sheet is [countably metacompact](../../theorems/layered-cantor-sheet-coverings.md), but it is neither metacompact nor Lindelöf. It is [meagre in itself](../../theorems/layered-cantor-sheet-category.md). The space $X$ [does not have cardinality at most $2^{\mathfrak c}$](../cantor-cube-two-to-c/cardinality-at-most-2-to-c.md), and [the same holds for the sheet](../../theorems/layered-cantor-sheet-cardinality.md).
