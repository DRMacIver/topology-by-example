---
name: Disjoint refinements from collectionwise Hausdorff separation and a discrete derivative
kind: implication
hypotheses: [collectionwise-hausdorff, dense-isolated-points, nodec]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.ExtremalFan.ultra
---
## Statement

A [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[nodec](../properties/nodec.md) space with
[dense isolated points](../properties/dense-isolated-points.md)
is [ultraparacompact](../properties/ultraparacompact.md).

## Proof

The set $D$ of nonisolated points is closed and nowhere dense, hence
[discrete](nodec-iff-nowhere-dense-discrete.md). Expand its members
to pairwise disjoint open neighbourhoods. Given an open cover,
intersect the neighbourhood of each $d\in D$ with a cover member
containing $d$. These intersections cover $D$. Add the open singletons
of all points still uncovered to obtain a disjoint open refinement. $\blacksquare$
