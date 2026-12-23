---
name: "Sharp tilted sheet bouquet over the space of branches and limits with isolated points"
construction:
  operator: sharp-tilted-sheet-bouquet
  args: [branch-limit-space-with-isolated-points]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SheetBouquet.nontrivial_sharp, lean_proof: "@Nontrivial.to_nonempty _ (@TopologyByExample.SheetBouquet.nontrivial_sharp _ inferInstance)"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SheetBouquet.nontrivial_sharp, lean_proof: "@TopologyByExample.SheetBouquet.nontrivial_sharp _ inferInstance"}
lean:
  type: "TopologyByExample.SheetBouquet.Sharp TopologyByExample.BranchLimits.SumSpace"
  module: TopologyByExample.Spaces.DispersionBouquetSpaces
forms:
  subject: "the sharp tilted sheet bouquet over the space of branches and limits with isolated points"
---
## Definition

Let $X$ be [the space of branches and limits with isolated points](../branch-limit-space-with-isolated-points/index.md). The space is the [sharp tilted sheet bouquet](../../operators/sharp-tilted-sheet-bouquet.md) $S^{\sharp}(X)$ over $X$. Let $Y$ be the [union of the rationally tilted sheets](../rationally-tilted-sheets/index.md) of the Knaster–Kuratowski fan, with its [dispersion point](../rationally-tilted-sheets/has-dispersion-point.md) $a$, and let $p$ be another point of $Y$. The bouquet consists of $X$ and one copy of $Y$ for each $x\in X$. In this copy $p$ is identified with $x$. All copies share the point $a$. A neighbourhood of $x$ contains, for all $x'$ in a neighbourhood of $x$ in $X$, the points of the copy with index $x'$ that come from one fixed neighbourhood of $p$. A neighbourhood of $a$ contains in all copies the points that come from one fixed neighbourhood of $a$.

## Description

The common point $a$ is a [dispersion point](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) of the space, because the [scattered](../branch-limit-space-with-isolated-points/scattered.md) T₁ space $X$ is [totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md). The space is [meagre](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md), and it is neither [pseudocompact](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) nor [strongly connected](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md). Since $X$ is not countable, the space is not [Lindelöf](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md) and does not satisfy the [countable chain condition](../../theorems/sharp-tilted-sheet-bouquet-dispersion.md).

The space $X$ is [zero-dimensional](../branch-limit-space-with-isolated-points/zero-dimensional.md) and hence completely regular. It is [separable](../branch-limit-space-with-isolated-points/separable.md) with a [closed discrete subset of cardinality $\mathfrak c$](../branch-limit-space-with-isolated-points/closed-discrete-continuum.md), so it is [not normal](../../theorems/jones-lemma-implies-not-normal.md), and it is not [countably metacompact](../branch-limit-space-with-isolated-points/countably-metacompact.md). So the bouquet is [completely regular but not normal](../../theorems/sharp-tilted-sheet-bouquet-separation.md), and it is not [countably metacompact](../../theorems/sharp-tilted-sheet-bouquet-coverings.md).

Since $X$ is [first countable](../branch-limit-space-with-isolated-points/first-countable.md), so is [the bouquet](../../theorems/sharp-tilted-sheet-bouquet-convergence.md). As $X$ has [$\mathfrak c$ points](../branch-limit-space-with-isolated-points/cardinality-c.md), the bouquet has [$\mathfrak c$ points](../../theorems/sharp-tilted-sheet-bouquet-size.md).
