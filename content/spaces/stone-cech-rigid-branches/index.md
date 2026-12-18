---
name: Stone–Čech compactification of the naturals with rigid branches
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidBranches.Space TopologyByExample.RigidBranches.beta
  module: TopologyByExample.Spaces.RigidBranches
forms:
  subject: the Stone–Čech compactification of the naturals with rigid branches
---
## Definition

Let $X$ be the [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md). Choose a point $o$ of the
[rigid tree layer](../rigid-tree-layer/index.md) $H$. At each principal
ultrafilter $n$ in $X$ attach a separate copy $H_n$ of $H$, identifying
its copy of $o$ with $n$. A set is open if and only if its intersections
with $X$ and all the $H_n$ are open in the respective spaces.
