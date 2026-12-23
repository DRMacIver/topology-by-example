---
name: "Sharp tilted sheet bouquet over Pol's space"
construction:
  operator: sharp-tilted-sheet-bouquet
  args: [pol-space]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SheetBouquet.nontrivial_sharp, lean_proof: "@Nontrivial.to_nonempty _ (@TopologyByExample.SheetBouquet.nontrivial_sharp _ (@Nontrivial.to_nonempty _ TopologyByExample.Pol.nontrivial))"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SheetBouquet.nontrivial_sharp, lean_proof: "@TopologyByExample.SheetBouquet.nontrivial_sharp _ (@Nontrivial.to_nonempty _ TopologyByExample.Pol.nontrivial)"}
lean:
  type: "TopologyByExample.SheetBouquet.Sharp TopologyByExample.Pol.Space"
  module: TopologyByExample.Spaces.DispersionBouquetSpaces
forms:
  subject: "the sharp tilted sheet bouquet over Pol's space"
---
## Definition

Let $X$ be [Pol's space](../pol-space/index.md). The space is the [sharp tilted sheet bouquet](../../operators/sharp-tilted-sheet-bouquet.md) $S^{\sharp}(X)$ over $X$. Let $Y$ be the [union of the rationally tilted sheets](../rationally-tilted-sheets/index.md) of the Knaster–Kuratowski fan, with its [dispersion point](../rationally-tilted-sheets/has-dispersion-point.md) $a$, and let $p$ be another point of $Y$. The bouquet consists of $X$ and one copy of $Y$ for each $x\in X$. In this copy $p$ is identified with $x$. All copies share the point $a$. A neighbourhood of $x$ contains, for all $x'$ in a neighbourhood of $x$ in $X$, the points of the copy with index $x'$ that come from one fixed neighbourhood of $p$. A neighbourhood of $a$ contains in all copies the points that come from one fixed neighbourhood of $a$.

## Description

The common point $a$ is a [dispersion point](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) of the space, because $X$ is [totally disconnected](../pol-space/totally-disconnected.md). The space is [meagre](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md), and it is neither [pseudocompact](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) nor [strongly connected](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md). Since $X$ is not countable, the space is not [Lindelöf](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) and does not satisfy the [countable chain condition](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md).

The space $X$ is [perfectly normal](../pol-space/perfectly-normal-t1.md). It is not [meta-Lindelöf](../pol-space/meta-lindelof.md), so it is neither [metacompact](../../theorems/metacompact-implies-meta-lindelof.md) nor [paracompact](../../theorems/paracompact-implies-metacompact.md). The bouquet is [perfectly normal](../../theorems/sharp-tilted-sheet-bouquet-coverings.md) but not [metacompact](../../theorems/sharp-tilted-sheet-bouquet-coverings.md). It is not [paracompact](../../theorems/sharp-tilted-sheet-bouquet-separation.md).

Since $X$ is [locally metrizable](../pol-space/locally-metrizable.md) and hence [first countable](../../theorems/locally-metrizable-implies-first-countable.md), so is [the bouquet](../../theorems/sharp-tilted-sheet-bouquet-convergence.md). As $X$ has [$\mathfrak c$ points](../pol-space/cardinality-c.md), the bouquet has [$\mathfrak c$ points](../../theorems/sharp-tilted-sheet-bouquet-size.md).
