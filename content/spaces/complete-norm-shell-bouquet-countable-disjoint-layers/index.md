---
name: "Complete norm-shell bouquet over the countable space with two disjoint open layers"
construction:
  operator: complete-norm-shell-bouquet
  args: [countable-disjoint-layers]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ShellBouquet.nontrivial_baire, lean_proof: "@Nontrivial.to_nonempty _ (@TopologyByExample.ShellBouquet.nontrivial_baire _ inferInstance)"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ShellBouquet.nontrivial_baire, lean_proof: "@TopologyByExample.ShellBouquet.nontrivial_baire _ inferInstance"}
lean:
  type: "TopologyByExample.ShellBouquet.Baire (TopologyByExample.ThreeLayers.CountableSpace false)"
  module: TopologyByExample.Spaces.DispersionBouquetSpaces
forms:
  subject: "the complete norm-shell bouquet over the countable space with two disjoint open layers"
---
## Definition

Let $X$ be [the countable space with two disjoint open layers](../countable-disjoint-layers/index.md). The space is the [complete norm-shell bouquet](../../operators/complete-norm-shell-bouquet.md) $N_c(X)$ over $X$. Let $Y$ be the [norm-shell dispersion extension of the sequence-split complete Erdős space](../erdos-split-dispersion-baire/index.md), with its [dispersion point](../erdos-split-dispersion-baire/has-dispersion-point.md) $a$, and let $p$ be another point of $Y$. The bouquet consists of $X$ and one copy of $Y$ for each $x\in X$. In this copy $p$ is identified with $x$. All copies share the point $a$. A neighbourhood of $x$ contains, for all $x'$ in a neighbourhood of $x$ in $X$, the points of the copy with index $x'$ that come from one fixed neighbourhood of $p$. A neighbourhood of $a$ contains in all copies the points that come from one fixed neighbourhood of $a$.

## Description

The common point $a$ is a [dispersion point](../../theorems/complete-norm-shell-bouquet-dispersion.md) of the space, because $X$ is [totally separated](../countable-disjoint-layers/totally-separated.md). The space is [of the second category](../../theorems/complete-norm-shell-bouquet-dispersion.md), and it is neither [pseudocompact](../../theorems/complete-norm-shell-bouquet-chains.md) nor [strongly connected](../../theorems/complete-norm-shell-bouquet-chains.md). Since $X$ is [countable](../countable-disjoint-layers/countable.md), the space is [separable and Lindelöf](../../theorems/complete-norm-shell-bouquet-chains.md).

The space $X$ is [functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md) but not [regular](../countable-disjoint-layers/regular.md), and the same is true of [the bouquet](../../theorems/complete-norm-shell-bouquet-separation.md). As a countable T₁ space, $X$ is [metacompact](../../theorems/countable-t1-implies-metacompact.md) and countably tight. Since it is not regular, it is [not countably paracompact](../../theorems/countable-tightness-countably-paracompact-metacompact-t2-implies-regular.md). So the bouquet is [metacompact but not countably paracompact](../../theorems/complete-norm-shell-bouquet-coverings.md). It is [semiregular](../../theorems/complete-norm-shell-bouquet-separation.md). Since $X$ is [sequentially discrete](../countable-disjoint-layers/sequentially-discrete.md), so is [the bouquet](../../theorems/complete-norm-shell-bouquet-coverings.md), which [contains a copy of $\beta\mathbb N$](../../theorems/complete-norm-shell-bouquet-coverings.md). It has [at most $2^{\mathfrak c}$ points](../../theorems/complete-norm-shell-bouquet-size.md).
