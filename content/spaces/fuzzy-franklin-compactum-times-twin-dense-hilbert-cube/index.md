---
name: "Fuzzy Franklin compactum times the Hilbert cube with two dense sets declared open"
construction:
  operator: product
  args: [fuzzy-franklin-compactum, twin-dense-hilbert-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.FuzzyFranklin.Space × TopologyByExample.TwinCube.Space"
  module: TopologyByExample.Spaces.MixedOperatorSpaces
forms:
  subject: "the product of the fuzzy Franklin compactum and the Hilbert cube with two dense sets declared open"
---
## Definition

Let $X$ be the [fuzzy Franklin compactum](../fuzzy-franklin-compactum/index.md), and let $Y$ be the [Hilbert cube with two dense sets declared open](../twin-dense-hilbert-cube/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [compact](../fuzzy-franklin-compactum/compact.md) and [Hausdorff](../fuzzy-franklin-compactum/t2.md), so it is completely regular, and hence [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md) and [semiregular](../../theorems/regular-implies-semiregular.md). The space $Y$ is [functionally Hausdorff](../twin-dense-hilbert-cube/functionally-hausdorff.md) and [semiregular](../twin-dense-hilbert-cube/semiregular.md) but [not regular](../twin-dense-hilbert-cube/regular.md). So the product is [functionally Hausdorff](../../theorems/product-functionally-hausdorff.md) and [semiregular](../../theorems/product-semiregular.md) but [not regular](../../theorems/product-regular.md).

The space $Y$ is [second countable](../twin-dense-hilbert-cube/second-countable.md), hence [Lindelöf](../../theorems/second-countable-implies-lindelof.md), and it is [metacompact](../twin-dense-hilbert-cube/metacompact.md). As $X$ is compact, the product is [Lindelöf](../../theorems/product-lindelof-compact-factor.md) and [metacompact](../../theorems/product-metacompact-compact-factor.md). As $X$ is compact and $Y$ is [pseudocompact](../twin-dense-hilbert-cube/pseudocompact.md), the product is [pseudocompact](../../theorems/product-pseudocompact-compact-factor.md). It is [not σ-compact](../../theorems/product-sigma-compact.md) and [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), since $Y$ is [not σ-compact](../twin-dense-hilbert-cube/sigma-compact.md) and [a countable union of nowhere dense sets](../twin-dense-hilbert-cube/second-category.md).

As $X$ is compact and [sequential](../fuzzy-franklin-compactum/sequential.md) and $Y$ is [first countable](../../theorems/second-countable-implies-first-countable.md), the product is [sequential](../../theorems/product-sequential-locally-compact-t2.md). It is not Fréchet–Urysohn, because this property passes to subspaces and [$X$ is not](../fuzzy-franklin-compactum/frechet-urysohn.md). It is [separable](../../theorems/product-separable.md), because [$X$](../fuzzy-franklin-compactum/separable.md) and [$Y$](../../theorems/second-countable-implies-separable.md) are.

The product is [injectively path connected](../../theorems/product-injectively-path-connected.md), because $X$ is [arc connected](../fuzzy-franklin-compactum/arc-connected.md), hence [injectively path connected](../../theorems/arc-connected-implies-injectively-path-connected.md), and [so is $Y$](../twin-dense-hilbert-cube/injectively-path-connected.md). In the same way it is [locally injectively path connected](../../theorems/product-locally-injectively-path-connected.md), because $X$ is [locally arc connected](../fuzzy-franklin-compactum/locally-arc-connected.md), hence [locally injectively path connected](../../theorems/locally-arc-connected-implies-locally-injectively-path-connected.md), and [so is $Y$](../twin-dense-hilbert-cube/locally-injectively-path-connected.md).
