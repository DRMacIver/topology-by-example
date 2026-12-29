---
value: true
status: lean
lean: instance
---
Partition the space into the sets $P_r\cup D_r$ and $Q_s$.
Give the two points of each pair heights $0$ and $1$, and
give $(r,m)$ height $m+2$. Each point has a neighbourhood
meeting the other parts only above any prescribed height.
For a grid point take its row tail. At a pair use a basic
neighbourhood with that height as threshold.

Number a countable open cover by distinct natural numbers.
Assign each part to one member covering a point of its pair.
That member covers the whole part. For a member $U_n$ numbered
$n$, let $A_n$ be the union of its assigned parts and let $H_n$
consist of all points of height greater than $n$. Refine the cover
by the open sets
$$
U_n\cap\operatorname{int}(A_n\cup H_n).
$$
By the neighbourhood property these sets cover their assigned
parts. A point of height $h$ belongs only to the set to which
its part is assigned and possibly to sets numbered below $h$.
Thus the refinement is point-finite. $\blacksquare$
