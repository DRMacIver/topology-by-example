---
value: true
status: lean
lean: TopologyByExample.ThomasPlank.stronglyZeroDimensional
---
Let $h:D\to\mathbb R$ be continuous. For each $n\in\mathbb N$ and each
positive integer $k$, only finitely many $x\in\mathbb R$ satisfy
$|h(x,n)-h(\infty,n)|\ge 1/k$, by continuity at the right endpoint.
Taking the union over $n,k$ gives a countable set $E$ outside which
$h(x,n)=h(\infty,n)$ for every $n$. Consequently the columns indexed by
$x\notin E$ all have the same value at their top endpoints, by continuity
and uniqueness of limits. Thus $h$ takes only countably many values on
the two edges together.

Now let $A$ and $B$ be disjoint zero sets of continuous real functions
$f$ and $g$. The function $h=|f|/(|f|+|g|)$ is continuous, is zero on $A$,
and is one on $B$. Choose $t\in(0,1)$ outside its values on both edges.
Then $\{h<t\}$ is open and separates $A$ from $B$. Its complement is open
too, since $\{h>t\}$ is open and all points with $h=t$ are isolated.
$\blacksquare$
