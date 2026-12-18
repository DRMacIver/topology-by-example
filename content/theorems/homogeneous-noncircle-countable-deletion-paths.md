---
name: Paths avoiding a countable set in a homogeneous continuum
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.path_connected_deletion_of_not_circle
concerns:
  properties: [homogeneous, connected, locally-connected, path-connected]
  spaces: [circle]
---
## Statement

Let $X$ be a nondegenerate compact connected locally connected metrizable
[homogeneous](../properties/homogeneous.md) space that is not homeomorphic
to the [circle](../spaces/circle/index.md). If $U$ is a nonempty connected
open subset of $X$ and $D\subseteq X$ is countable, then $U\setminus D$
is nonempty and path connected.

## Proof

No point of $X$ is isolated, so the countably many singletons forming
$D$ are nowhere dense. By Baire category they cannot cover $U$.
The remainder $U\setminus D$ is
[connected](homogeneous-noncircle-countable-deletion.md) and
[locally path connected](homogeneous-noncircle-countable-deletion-local-paths.md),
so it is [path connected](connected-locally-path-connected-implies-path-connected.md).
$\blacksquare$
