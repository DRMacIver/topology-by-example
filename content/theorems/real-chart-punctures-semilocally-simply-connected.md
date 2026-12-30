---
name: 'Semilocal simple connectivity after deleting points with real charts'
kind: general
concerns:
  properties: [path-connected, locally-one-euclidean, semilocally-simply-connected]
status: lean
lean: TopologyByExample.LineBridges.Punctures.semi_simple
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md).
If $U$ is open and path connected, $X\setminus U$ is discrete,
and each point of $X\setminus U$ has an open real interval chart
in $X$, then $U$ is semilocally simply connected.

## Proof

At $y\in U$ take a neighbourhood in $X$ whose based loops
contract in $X$. Intersect it with $U$. Based loops in the
intersection contract in $U$ by
[injectivity on the fundamental group](real-chart-punctures-homotopy.md).
$\blacksquare$
