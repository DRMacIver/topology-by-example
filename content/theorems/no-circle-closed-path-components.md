---
name: Closed path components in closed subsets of contractible spaces without circles
kind: general
concerns: {properties: [contractible, t2, path-connected], spaces: [circle]}
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.isClosed_pathComponentIn
---
## Statement

In a [contractible](../properties/contractible.md)
[Hausdorff](../properties/t2.md) space $X$ containing no
[circle](../spaces/circle/index.md), every path component of every
closed subset $F$ is closed in $X$.

## Proof

For $x\in F$ the path component of $x$ in $F$ is the inverse image
of the [closed path relation](no-circle-closed-path-relation.md)
under the continuous map $y\mapsto(x,y)$. $\blacksquare$
