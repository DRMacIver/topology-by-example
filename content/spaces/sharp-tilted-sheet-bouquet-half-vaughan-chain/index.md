---
name: "Sharp tilted sheet bouquet over the upper half of the Jones chain of Vaughan's space"
construction:
  operator: sharp-tilted-sheet-bouquet
  args: [half-vaughan-chain]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SheetBouquet.nontrivial_sharp, lean_proof: "@Nontrivial.to_nonempty _ (@TopologyByExample.SheetBouquet.nontrivial_sharp _ inferInstance)"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SheetBouquet.nontrivial_sharp, lean_proof: "@TopologyByExample.SheetBouquet.nontrivial_sharp _ inferInstance"}
lean:
  type: "TopologyByExample.SheetBouquet.Sharp TopologyByExample.HalfVaughanChain"
  module: TopologyByExample.Spaces.DispersionBouquetSpaces
forms:
  subject: "the sharp tilted sheet bouquet over the upper half of the Jones chain of Vaughan's space"
---
## Definition

Let $X$ be [the upper half of the Jones chain of Vaughan's space](../half-vaughan-chain/index.md). The space is the [sharp tilted sheet bouquet](../../operators/sharp-tilted-sheet-bouquet.md) $S^{\sharp}(X)$ over $X$. Let $Y$ be the [union of the rationally tilted sheets](../rationally-tilted-sheets/index.md) of the Knaster–Kuratowski fan, with its [dispersion point](../rationally-tilted-sheets/has-dispersion-point.md) $a$, and let $p$ be another point of $Y$. The bouquet consists of $X$ and one copy of $Y$ for each $x\in X$. In this copy $p$ is identified with $x$. All copies share the point $a$. A neighbourhood of $x$ contains, for all $x'$ in a neighbourhood of $x$ in $X$, the points of the copy with index $x'$ that come from one fixed neighbourhood of $p$. A neighbourhood of $a$ contains in all copies the points that come from one fixed neighbourhood of $a$.

## Description

The common point $a$ is a [dispersion point](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) of the space, because $X$ is [totally separated](../half-vaughan-chain/totally-separated.md). The space is [meagre](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md), and it is neither [pseudocompact](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) nor [strongly connected](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md). Since $X$ is not countable, the space is not [Lindelöf](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) and does not satisfy the [countable chain condition](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md).

The space $X$ is [regular](../half-vaughan-chain/regular.md) and [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md) but not [completely regular](../half-vaughan-chain/completely-regular.md), and the same is true of [the bouquet](../../theorems/sharp-tilted-sheet-bouquet-separation.md). Moreover, $X$ is [sequentially compact](../half-vaughan-chain/sequentially-compact.md), and it is not compact, because [compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md). So it is [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md) but not [metacompact](../../theorems/metacompact-countably-compact-implies-compact.md), and [the bouquet](../../theorems/sharp-tilted-sheet-bouquet-coverings.md) has the same properties.

Since $X$ is [first countable](../half-vaughan-chain/first-countable.md), so is [the bouquet](../../theorems/sharp-tilted-sheet-bouquet-convergence.md). As $X$ has [at most $\mathfrak c$ points](../half-vaughan-chain/cardinality-at-most-c.md), the bouquet has [$\mathfrak c$ points](../../theorems/sharp-tilted-sheet-bouquet-size.md).
