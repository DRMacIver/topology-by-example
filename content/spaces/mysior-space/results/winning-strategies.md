---
name: Winning strategies at all points
status: lean
lean: TopologyByExample.Mysior.isWinningPoint
---
## Statement

At every point of the space the first player has a [winning strategy](../../../theorems/winning-strategy-frechet-urysohn.md): neighbourhoods of the point can be chosen one after the other, each depending on the points chosen before, so that every sequence of points chosen from them converges to the point.

## Proof

The space is [T₁](../t1.md). Every point satisfies one of the two [criteria for a winning strategy](../../../theorems/winning-strategy-criteria.md). A point $(x,y)$ with $y>0$ is isolated, and the tails $T_n$ form a countable neighbourhood base at $\infty$. The wedge $W_x$ is a neighbourhood of $(x,0)$, and $W_x\setminus U$ is finite for every neighbourhood $U$ of $(x,0)$. $\blacksquare$
