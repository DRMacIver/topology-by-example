---
name: A single arc contains all limiting directions at a point
kind: general
concerns:
  properties: [contractible, t2, second-countable, baire, homogeneous]
  spaces: [circle]
status: lean
lean: TopologyByExample.ContinuumArcs.endpoint
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md)
[contractible](../properties/contractible.md) second-countable
Hausdorff [Baire space](../properties/baire.md) without a
[circle](../spaces/circle/index.md). Write $D(x)$ for the
[limiting set](contractible-limiting-arcs.md) of the arcs $[x,y]$ as
$y$ approaches $x$.
For every $x$ there is a $z\in D(x)$ with $D(x)\subseteq[x,z]$.

## Proof

Fix a point $o$. At [some point $p$](no-circle-limiting-arcs-dense.md)
we have $D(p)\subseteq[p,o]$. A homeomorphism carries arcs to arcs and
preserves the intersections and closures defining $D$. Carrying $p$ to $x$
therefore gives an arc $[x,b]$ containing $D(x)$. This closed subset contains
$x$. If $b=x$ take $z=x$. Otherwise parametrize the arc by $I$, starting at
$x$, and take $z$ at the last parameter belonging to the inverse image of
$D(x)$. That parameter exists by compactness. $\blacksquare$
