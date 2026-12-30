---
name: Injections fix all nonisolated points of their domain
kind: general
concerns: {properties: [has-isolated-point, rigid]}
status: lean
lean: TopologyByExample.ProjectiveFree.fixes_nonisolated
---
## Statement

Let $X$ be a [tree with marker coordinates](souslin-marker-control-of-pairs.md)
with second-countable colour space, where the underlying
tree [reflects pairs](diamond-binary-tree-reflecting-pairs.md).
Every continuous injection $f:S\to X$ defined on a subspace
$S$ fixes each nonisolated point of $S$.

## Proof

At every point that it moves the map is
[locally constant](souslin-marker-local-constancy.md).
Injectivity forces such a point to be isolated in $S$. $\blacksquare$
