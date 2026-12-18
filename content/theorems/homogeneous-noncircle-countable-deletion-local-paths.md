---
name: Local path connectedness after countable deletion
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.locally_path_connected_deletion_of_not_circle
concerns:
  properties: [homogeneous, locally-connected, locally-path-connected]
  spaces: [circle]
---
## Statement

Let $X$ be a nondegenerate compact connected locally connected metrizable
[homogeneous](../properties/homogeneous.md) space that is not homeomorphic
to the [circle](../spaces/circle/index.md). If $U$ is open in $X$ and
$D\subseteq X$ is countable, then $U\setminus D$ is locally path connected.

## Proof

For $x\in U\setminus D$ take a neighbourhood basis of connected open sets
$V$ contained in $U$. The sets $V\setminus D$ form a basis of open
neighbourhoods of $x$ in $U\setminus D$ and
[remain connected](homogeneous-noncircle-countable-deletion.md).
Thus $U\setminus D$ is locally connected. It is also a $G_\delta$
in the compact metrizable space $X$, since it is the intersection of
$U$ with the complements of countably many singletons. It is therefore
[completely metrizable](g-delta-completely-metrizable.md) and hence
[locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).
$\blacksquare$
