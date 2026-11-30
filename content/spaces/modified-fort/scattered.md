---
value: true
status: lean
lean: TopologyByExample.ModifiedFort.scatteredSpace
---
We show that every nonempty subset $A$ of the space has a point that is isolated in $A$. If $A$
contains a point $x \in N$, then $\{x\}$ is open, so $x$ is isolated in $A$. Otherwise $A$ consists of
new points, and contains $\infty_i$, say. The complement of the other new point is open, since it
contains every point of $N$, and it meets $A$ only in $\infty_i$. So $\infty_i$ is isolated in $A$.
$\blacksquare$

Since the space is also [T₁](t1.md), it is totally disconnected, by the theorem that
[scattered T₁ spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md).
