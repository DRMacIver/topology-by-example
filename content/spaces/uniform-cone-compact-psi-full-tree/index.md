---
name: Uniform-height cone over the compactified Ψ-space of all binary branches
construction:
  operator: uniform-cone
  args: [compact-psi-full-tree]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.UniformCone.nontrivial}
lean:
  type: TopologyByExample.UniformCone (OnePoint TopologyByExample.PsiPartitions.FullTree.Ground)
  module: TopologyByExample.Operators.UniformConeSelection
forms:
  subject: the uniform-height cone over the compactified Ψ-space of all binary branches
---
## Definition

Take the [uniform-height cone](../../operators/uniform-cone.md)
over the [compactified Ψ-space of all binary branches](../compact-psi-full-tree/index.md).
Thus the points of positive height form the product of that space
with $(0,1]$. At the apex take all points of height less than
$\varepsilon$ together with the apex as basic neighbourhoods,
for $\varepsilon>0$.

## Description

This [compact](../../theorems/uniform-cone-compact.md)
[Hausdorff](../../theorems/uniform-cone-t2.md) cone is
[path connected](../../theorems/uniform-cone-path-connected.md).
The underlying compactified Ψ-space is
[strongly Fréchet–Urysohn](../compact-psi-full-tree/strongly-frechet-urysohn.md)
but [not strictly Fréchet–Urysohn](../compact-psi-full-tree/strictly-frechet-urysohn.md).
The cone retains both the
[strong selection property](../../theorems/uniform-cone-strongly-frechet-urysohn.md)
and the [failure of strict selection](../../theorems/uniform-cone-strictly-frechet-urysohn.md).
