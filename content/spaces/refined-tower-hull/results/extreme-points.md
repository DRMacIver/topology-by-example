---
name: The points of $A$ and the origin are extreme points of the hull
status: lean
lean: TopologyByExample.TowerHull.insert_subset_extremePoints
order: 50
---
## Statement

Every point of $A\cup\{0\}$ is an extreme point of $K$.

## Proof

The point $0$ belongs to $K$, since [it lies in the closure of $A$](closure-of-index-points.md). The coordinates of a point $f\in A\cup\{0\}$ are $0$ or $1$. Let $f=sg+(1-s)h$ with $g,h\in K$ and $0<s<1$. We have [$0\le g_x\le1$ and $0\le h_x\le1$](inequalities.md) for all $x\in X$. If $f_x=0$, then $g_x=h_x=0$. If $f_x=1$, then $g_x=h_x=1$. So $g=h=f$. $\blacksquare$
