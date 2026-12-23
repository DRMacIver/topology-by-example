---
name: "Sharp tilted sheet bouquet over Vaughan's space"
construction:
  operator: sharp-tilted-sheet-bouquet
  args: [vaughan-space]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SheetBouquet.nontrivial_sharp, lean_proof: "@Nontrivial.to_nonempty _ (@TopologyByExample.SheetBouquet.nontrivial_sharp _ ⟨TopologyByExample.VaughanSpace.pt ⊥ 0⟩)"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SheetBouquet.nontrivial_sharp, lean_proof: "@TopologyByExample.SheetBouquet.nontrivial_sharp _ ⟨TopologyByExample.VaughanSpace.pt ⊥ 0⟩"}
lean:
  type: "TopologyByExample.SheetBouquet.Sharp TopologyByExample.VaughanSpace"
  module: TopologyByExample.Spaces.DispersionBouquetSpaces
forms:
  subject: "the sharp tilted sheet bouquet over Vaughan's space"
---
## Definition

Let $X$ be [Vaughan's space](../vaughan-space/index.md). The space is the [sharp tilted sheet bouquet](../../operators/sharp-tilted-sheet-bouquet.md) $S^{\sharp}(X)$ over $X$. Let $Y$ be the [union of the rationally tilted sheets](../rationally-tilted-sheets/index.md) of the Knaster–Kuratowski fan, with its [dispersion point](../rationally-tilted-sheets/has-dispersion-point.md) $a$, and let $p$ be another point of $Y$. The bouquet consists of $X$ and one copy of $Y$ for each $x\in X$. In this copy $p$ is identified with $x$. All copies share the point $a$. A neighbourhood of $x$ contains, for all $x'$ in a neighbourhood of $x$ in $X$, the points of the copy with index $x'$ that come from one fixed neighbourhood of $p$. A neighbourhood of $a$ contains in all copies the points that come from one fixed neighbourhood of $a$.

## Description

The common point $a$ is a [dispersion point](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) of the space, because the [scattered](../vaughan-space/scattered.md) T₁ space $X$ is [totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md). The space is [meagre](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md), and it is neither [pseudocompact](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) nor [strongly connected](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md). Since $X$ is not countable, the space is not [Lindelöf](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) and does not satisfy the [countable chain condition](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md).

The space $X$ is [zero-dimensional](../vaughan-space/zero-dimensional.md) and hence completely regular but not [normal](../vaughan-space/normal.md). So the bouquet is [completely regular but not normal](../../theorems/sharp-tilted-sheet-bouquet-separation.md). Moreover, $X$ is [ω-bounded](../vaughan-space/omega-bounded.md) and hence [countably compact](../../theorems/omega-bounded-implies-countably-compact.md), and it is not compact, because [compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md). So it is [countably paracompact](../../theorems/countably-compact-implies-countably-paracompact.md) and [countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md) but not [metacompact](../../theorems/metacompact-countably-compact-implies-compact.md), and [the bouquet](../../theorems/sharp-tilted-sheet-bouquet-coverings.md) has the same properties.

Since $X$ is [first countable](../vaughan-space/first-countable.md), so is [the bouquet](../../theorems/sharp-tilted-sheet-bouquet-convergence.md). As $X$ has [at most $\mathfrak c$ points](../vaughan-space/cardinality-at-most-c.md), the bouquet has [$\mathfrak c$ points](../../theorems/sharp-tilted-sheet-bouquet-size.md).
