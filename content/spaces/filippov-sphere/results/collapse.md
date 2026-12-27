---
name: Collapsing the boundary
status: lean
lean: TopologyByExample.FilippovSphere.quotientMap
---
## Statement

The map $q:F(L)\to X$ fixing $U=\pi^{-1}(D)$ and sending its complement to $\infty$ is a quotient map.

## Proof

The boundary is nonempty, so $q$ is onto. An open subset of $X$ missing $\infty$ has open inverse image since $U$ is open in $F(L)$. An open set containing $\infty$ has compact complement in $U$. This complement is closed in the [Hausdorff disk](../../filippov-disk/t2.md), so its complement in $F(L)$ is open. Thus $q$ is continuous. A continuous surjection from a [compact space](../../filippov-disk/compact.md) to a [Hausdorff space](../t2.md) is closed, hence a quotient map. $\blacksquare$
