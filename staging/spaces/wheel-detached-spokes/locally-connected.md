---
value: false
status: lean
lean: TopologyByExample.WheelDetachedSpokes.not_locallyConnectedSpace
---
*A connected subset $C$ of $W$ not containing $o$ lies in one spoke.* For $p \ne o$ let
$d(p) = p / \lVert p \rVert$ be its direction, a continuous function on the plane without the origin.
On the spoke $A_n$ it is constantly $u_n$, so it maps $C$ into the countable set
$\{u_n : n \ge 0\}$. A connected subset of the plane with more than one point is uncountable (its
image under one of the coordinate functions is a nontrivial interval), so $d$ is constant on $C$,
and since the $u_n$ are distinct, $C$ lies in one spoke.

Now suppose that $V$ is a connected neighbourhood of $u_0$ contained in the neighbourhood
$\{p \in W : \lVert p \rVert > 1/2\}$. By the above, $V \subseteq A_0$. But, as in the proof that
[each spoke is nowhere dense](results/spoke-nowhere-dense.md), there are $m \ge 1$ with $u_m$
arbitrarily close to $u_0$, and $u_m \in A_m$, which is disjoint from $A_0$; so $V$ contains a point
outside $A_0$. This is a contradiction, so $u_0$ has no neighbourhood base of connected sets, and $W$
is not [locally connected](../../properties/locally-connected.md). $\blacksquare$
