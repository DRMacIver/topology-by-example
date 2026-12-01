---
name: The first projection of the plane is not closed
status: lean
lean: TopologyByExample.HyperbolicRegion.not_isClosedMap_fst
---
## Statement

The first-coordinate projection $p:\mathbb R^2\to\mathbb R$ is not a closed map.

## Proof

The region $A$ is closed. Its image under $p$ is precisely
$\mathbb R\setminus\{0\}$: the first coordinate cannot vanish, and for any
$x\ne0$ the point $(x,1/x)$ belongs to $A$. This image is not closed, since
$0$ lies in its closure. $\blacksquare$
