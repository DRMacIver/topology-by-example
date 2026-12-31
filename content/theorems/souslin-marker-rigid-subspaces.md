---
name: Every subspace without isolated points of a tree reflecting pairs is rigid
kind: general
concerns: {properties: [has-isolated-point, rigid]}
status: lean
lean: TopologyByExample.ProjectiveFree.rigid_subspace
---
## Statement

Let $X$ be a [tree with marker coordinates](souslin-marker-control-of-pairs.md)
with second-countable colour space, where the underlying
tree [reflects pairs](diamond-binary-tree-reflecting-pairs.md).
Every subspace $S$ of $X$ without isolated points is
[rigid](../properties/rigid.md).

## Proof

Compose any self-homeomorphism of $S$ with the inclusion into
$X$. This [continuous injection](souslin-marker-injections.md)
fixes all nonisolated points of $S$, which are all its points. $\blacksquare$
