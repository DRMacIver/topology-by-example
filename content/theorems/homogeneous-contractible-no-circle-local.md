---
name: Local path connectedness from homogeneity and contractibility without circles
kind: general
concerns:
  properties: [contractible, t2, second-countable, baire, homogeneous, locally-path-connected]
  spaces: [circle]
status: lean
lean: TopologyByExample.ContinuumArcs.locallyPathConnected
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md)
[contractible](../properties/contractible.md) second-countable Hausdorff
[Baire space](../properties/baire.md) containing no
[circle](../spaces/circle/index.md).
Then $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

Write $D(x)$ for the [limiting set](contractible-limiting-arcs.md) of
the arcs $[x,y]$ as $y$ approaches $x$. It always contains $x$.

*Some $D(x)$ is a singleton.* By homogeneity and invariance under
homeomorphisms, $D(y)=\{y\}$ for every $y$. For any open neighbourhood
$V$ of $y$, the [small arc criterion](contractible-limiting-arcs.md)
puts $[y,z]$ inside $V$ for every sufficiently close $z$. Thus the path
component of $y$ in $V$ is a path connected neighbourhood of $y$.

*Every $D(x)$ is nondegenerate.* Then
[some arc has interior](homogeneous-limiting-arc-cover.md). At a point
of its interior, path connected neighbourhoods in the arc are neighbourhoods
in $X$. They form a neighbourhood basis since an interval is locally path
connected. Homogeneity transports this basis to every point. $\blacksquare$
