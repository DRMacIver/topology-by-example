---
name: "Tilted sheet bouquet over Mysior's space"
construction:
  operator: tilted-sheet-bouquet
  args: [mysior-space]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SheetBouquet.nontrivial_final, lean_proof: "@Nontrivial.to_nonempty _ (@TopologyByExample.SheetBouquet.nontrivial_final _ ⟨TopologyByExample.Mysior.infty⟩)"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SheetBouquet.nontrivial_final, lean_proof: "@TopologyByExample.SheetBouquet.nontrivial_final _ ⟨TopologyByExample.Mysior.infty⟩"}
lean:
  type: "TopologyByExample.SheetBouquet.Final TopologyByExample.Mysior"
  module: TopologyByExample.Spaces.DispersionBouquetSpaces
forms:
  subject: "the tilted sheet bouquet over Mysior's space"
---
## Definition

Let $X$ be [Mysior's space](../mysior-space/index.md). The space is the [tilted sheet bouquet](../../operators/tilted-sheet-bouquet.md) $S(X)$ over $X$. Let $Y$ be the [union of the rationally tilted sheets](../rationally-tilted-sheets/index.md) of the Knaster–Kuratowski fan, with its [dispersion point](../rationally-tilted-sheets/has-dispersion-point.md) $a$, and let $p$ be another point of $Y$. The bouquet consists of $X$ and one copy of $Y$ for each $x\in X$. In this copy $p$ is identified with $x$. All copies share the point $a$. A set is open if its trace on $X$ and its trace on each copy are open.

## Description

The common point $a$ is a [dispersion point](../../theorems/tilted-sheet-bouquet-dispersion.md) of the space, because $X$ is [totally separated](../mysior-space/totally-separated.md). The space is [meagre](../../theorems/tilted-sheet-bouquet-dispersion.md), and it is neither [pseudocompact](../../theorems/tilted-sheet-bouquet-dispersion.md) nor [strongly connected](../../theorems/tilted-sheet-bouquet-dispersion.md). Since $X$ is not countable, the space is not [Lindelöf](../../theorems/tilted-sheet-bouquet-dispersion.md) and does not satisfy the [countable chain condition](../../theorems/tilted-sheet-bouquet-dispersion.md).

The space $X$ is [regular](../mysior-space/regular.md) and [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md) but not [completely regular](../mysior-space/completely-regular.md), and the same is true of [the bouquet](../../theorems/tilted-sheet-bouquet-separation.md). Moreover, $X$ is [metacompact](../mysior-space/metacompact.md) but not [countably paracompact](../mysior-space/countably-paracompact.md), and [the bouquet](../../theorems/tilted-sheet-bouquet-coverings.md) has the same properties.

The space $X$ is [a Fréchet–Urysohn space](../mysior-space/frechet-urysohn.md), so [the bouquet is sequential](../../theorems/tilted-sheet-bouquet-convergence.md). The bouquet itself is not a [Fréchet–Urysohn space](../../theorems/tilted-sheet-bouquet-convergence.md), because $X$ is not discrete. As $X$ has [$\mathfrak c$ points](../mysior-space/cardinality-c.md), the bouquet has [$\mathfrak c$ points](../../theorems/tilted-sheet-bouquet-size.md).
