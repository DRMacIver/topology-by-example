---
name: 'Every CGWH space is a $k_3$-space'
kind: implication
hypotheses: [cgwh]
conclusion: k3-space
status: lean
lean: TopologyByExample.CompactTests.three_of_cgwh
---
## Statement

Every CGWH space is a $k_3$-space.

## Proof

Let $A$ be a subset of a [CGWH space](../properties/cgwh.md) $X$ having
closed trace on every compact Hausdorff subspace. Given a continuous
map $f:K\to X$ from a compact Hausdorff space, its image is compact and
[Hausdorff](weak-hausdorff-compact-hausdorff-image.md). The trace of $A$
on this image is closed, so pulling it back along $K\to f(K)$ shows
that $f^{-1}(A)$ is closed. [Compact generation](../properties/k2-space.md)
now gives closedness of $A$ in $X$. $\blacksquare$
