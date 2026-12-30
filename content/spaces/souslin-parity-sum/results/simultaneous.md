---
name: Simultaneous refinement in two projections
status: lean
lean: TopologyByExample.ProjectiveParity.Family.simultaneous
order: 10
---
## Statement

Let $i\ne j$. Suppose $x\in X_i$ and $y\in X_j$ extend the
projections of a common integer row $u$. For any respective open
neighbourhoods $U,V$, there is a single extension $w$ of $u$
such that every extension of $p_i(w)$ belongs to $U$ and every
extension of $p_j(w)$ belongs to $V$.

## Proof

Choose finite bit tests at $x,y$ sufficient for $U,V$.
At each tested coordinate below the height of $u$ keep its
original letter. The projected bits already match because
$x,y$ extend the two projections of $u$. At a later tested
coordinate, the [table](../index.md) realizes the pair of
values of the two codes by a single integer.

Process the finite list in increasing order. Whenever a new
coordinate must be set, extend to its level and choose the
desired integer successor. The final row $w$ has all tested
coordinates below its height. The two projected cones
therefore lie in $U,V$ respectively. $\blacksquare$
