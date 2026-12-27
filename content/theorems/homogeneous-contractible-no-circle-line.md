---
name: Recognising the real line by contractibility and the absence of circles
kind: general
concerns:
  properties: [contractible, t2, second-countable, baire, homogeneous, nondegenerate]
  spaces: [circle, real-line]
status: lean
lean: TopologyByExample.PolishSpaces.line_of_contractible_noSimpleClosedCurve
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md)
[contractible](../properties/contractible.md) second-countable Hausdorff
[Baire space](../properties/baire.md) containing no
[circle](../spaces/circle/index.md).
If $X$ has at least two points then it is homeomorphic to the
[real line](../spaces/real-line/index.md).

## Proof

By [local path connectedness](homogeneous-contractible-no-circle-local.md),
a connected open subset is path connected. Choose distinct $a,b$ and take
$x$ strictly between them on their [unique arc](no-circle-unique-arcs.md).
If $X\setminus\{x\}$ were connected, a path in it from $a$ to $b$ would
[contain an arc](hausdorff-path-contains-arc.md) between the same endpoints,
contradicting uniqueness.

Thus $x$ is a cut point. The space is connected, nondegenerate and Hausdorff,
so it has no isolated points. The
[local cut point theorem](homogeneous-local-cut-charts.md) supplies real
coordinates everywhere. By the
[connected $1$-manifold classification](connected-one-manifold-characterisation.md),
$X$ is either a line or a circle. The latter alternative is excluded.
$\blacksquare$
