---
name: Countable sets do not separate open regions outside the circle case
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.open_countable_deletion_of_not_circle
concerns:
  properties: [homogeneous, connected, locally-connected]
  spaces: [circle]
---
## Statement

Let $X$ be a nondegenerate compact connected locally connected metrizable
[homogeneous](../properties/homogeneous.md) space that is not homeomorphic
to the [circle](../spaces/circle/index.md). For every connected open
$U\subseteq X$ and every countable $D\subseteq X$, the set
$U\setminus D$ is connected.

## Proof

The space is completely metrizable and has no isolated points.
If $U\setminus D$ were disconnected, the
[countable separator theorem](countable-separator-local-cut.md)
would give a local cut point. That would
[identify $X$ with the circle](compact-homogeneous-local-cut-circle.md).
$\blacksquare$
