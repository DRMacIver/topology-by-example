---
value: false
status: lean
lean: TopologyByExample.Cayley.weak_not_firstCountable
lean_proof: >-
  TopologyByExample.Cayley.weak_not_firstCountable
    (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) 1 ℕ
---
Suppose that the vertex $1_G$ has a countable neighbourhood base
$B_0,B_1,\dots$. Since $J$ is infinite, $1_G$ is an end of infinitely many edges, so
assign to the sets $B_n$ pairwise different edges $e_n$ with an end at $1_G$. The part of
$B_n$ in $e_n$ is a neighbourhood of the end $1_G$ in a copy of the rigid square $K$.
Delete the other end of $e_n$ from it. What remains is still a neighbourhood of $1_G$
in $e_n$. It contains a point $x_n\ne 1_G$, because $K$ is a connected Hausdorff space
with more than one point and so has no isolated point. Thus $x_n\in B_n$ is a point
of $e_n$ that is not an end of $e_n$.

The set $A=\{x_n:n\in\mathbb N\}$ meets each edge in at most one point, so it is closed
in the weak topology. Its complement is a neighbourhood of $1_G$ that contains no
$B_n$, a contradiction. $\blacksquare$
