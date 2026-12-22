---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.BranchingTree.homotopicRel_const
---
Use the [edge coordinates](has-countable-dispersion-set.md) $x_w$ measuring how far the route to $x$ travels along the edge $w$ of length $r_w=2^{-|w|}$. Fix $a$ in the tree. The first motion from $x$ towards $a$ has coordinates
$$
F(t,x,a)_w=\min\{x_w,\max\{a_w,2(r_w-t)\}\},\qquad 0\le t\le1.
$$
If any coordinate changes, take one of least depth, say $w$. Then $t>r_w/2$, so all deeper thresholds are negative. A deeper edge used by both routes would force equality of their $w$-coordinates, since a route to that edge fixes the point of departure from $w$. Thus the deeper coordinates all vanish. Earlier coordinates still agree with $x$, so the new point is on $w$.

The formula is continuous in the supremum norm by the uniform Lipschitz bounds for minimum and maximum. This norm gives the tree topology. Each edge coordinate is 1-Lipschitz for the path metric. Conversely, truncating at depth $n$ omits at most $2^{-n}$ from each route, and at each retained depth at most two edges contribute to the distance. The motion starts at $x$ and ends at the coordinatewise minimum of $x$ and $a$. From there follow $F(t,a,x)$ backwards to $a$. Both motions fix $a$ when $x=a$. $\blacksquare$
