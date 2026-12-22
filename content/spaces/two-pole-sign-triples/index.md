---
name: Two-pole extension of the nonzero sign triples
construction:
  operator: two-pole-extension
  args: [nonzero-sign-triples]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
  - {condition: three-sphere-type, status: lean, lean: ContinuousMap.HomotopyEquiv.refl, lean_proof: "⟨.refl _⟩"}
lean:
  type: TopologyByExample.ThreeSphere.Model
  module: TopologyByExample.Theorems.ThreeSphereProduct
forms:
  subject: the two-pole extension of the nonzero sign triples
---
## Definition

Let $\Sigma$ be the [space of nonzero sign triples](../nonzero-sign-triples/index.md),
and let $M$ be its [two-pole extension](../../operators/two-pole-extension.md).
Thus $M$ consists of the $26$ sign triples and two poles, and each pole
has a least open neighbourhood consisting of itself and all of $\Sigma$.

## Description

Deleting either pole leaves a [contractible](../../theorems/open-extension-contractible.md)
open set, and the two sets obtained in this way meet in $\Sigma$.
The space is [simply connected](../../theorems/two-pole-extension-simply-connected.md),
and it has the [integral homology of the $3$-sphere](../../theorems/product-three-sphere-model-homology.md),
as the formula for $X\times M$ shows when $X$ is a point. In particular it has
[vanishing Euler characteristic](euler-characteristic-zero.md). If the total
rational homology of $X$ is finite-dimensional, then
[$X\times M$ has vanishing Euler characteristic](../../theorems/product-three-sphere-model-euler-characteristic-zero.md) too.
