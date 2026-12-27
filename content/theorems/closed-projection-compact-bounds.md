---
name: 'A closed projection under compact bounds'
kind: general
concerns: {properties: [compact, t2]}
status: lean
lean: TopologyByExample.isClosed_fst_image_of_compact_bounds
---
## Statement

Suppose $X$ is Hausdorff and [compactly generated](../properties/k2-space.md),
so closedness is
detected by intersection with compact sets. Let $S$ be closed in
$X\times Y$. Assume that for each compact $K\subseteq X$ there is
a compact $L\subseteq Y$ with $S\cap(K\times Y)\subseteq K\times L$.
Then the projection of $S$ onto $X$ is closed.

## Proof

The intersection of the projection with $K$ is precisely the projection
of $S\cap(K\times L)$. The latter set is compact since it is closed
in a compact space. Its projection is therefore compact and closed
in the Hausdorff space $X$. Apply compact generation. $\blacksquare$
