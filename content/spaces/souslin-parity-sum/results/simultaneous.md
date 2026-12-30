---
name: Simultaneous refinement in two projections
status: lean
lean: TopologyByExample.ProjectiveParity.Family.simultaneous
order: 10
---
## Statement

Let $i\ne j$ and let $u$ be a node of the integer tree. Suppose
$x\in X_i$ extends $p_i(u)$ and $y\in X_j$ extends $p_j(u)$. For any
open neighbourhoods $U$ of $x$ in $X_i$ and $V$ of $y$ in $X_j$,
there is a single node $w$ of the integer tree extending $u$ such
that every extension of $p_i(w)$ in $T_i$ belongs to $U$ and every
extension of $p_j(w)$ in $T_j$ belongs to $V$. Here a node extends
itself.

## Proof

Choose finite bit tests at $x,y$ sufficient for $U,V$.
At each tested coordinate below the height of $u$ keep its
original letter. The projected bits already match because
$x,y$ extend the two projections of $u$. At a later tested
coordinate, the [table](../index.md) realizes the pair of
values of the two codes by a single integer.

Process the finite list in increasing order. Whenever a new
coordinate must be set, extend to its level and choose the
desired integer successor. The final node $w$ has all tested
coordinates below its height. The two projected cones
therefore lie in $U,V$ respectively. $\blacksquare$
