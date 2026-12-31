---
name: 'Semilocal simple connectivity survives deleting a closed discrete set of points with real charts'
kind: general
concerns:
  properties: [path-connected, locally-one-euclidean, semilocally-simply-connected]
status: lean
lean: TopologyByExample.LineBridges.Punctures.semi_simple
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md),
and let $U$ be an open [path connected](../properties/path-connected.md)
subspace of $X$. Suppose $X\setminus U$ is discrete and each of
its points has an open neighbourhood in $X$ homeomorphic to an
open interval. Then $U$ is semilocally simply connected.

## Proof

At $y\in U$ take a neighbourhood in $X$ whose based loops
contract in $X$. Intersect it with $U$. Based loops in the
intersection contract in $U$ by
[injectivity on the fundamental group](real-chart-punctures-homotopy.md).
$\blacksquare$
