---
name: Extending fundamental group homomorphisms along common paths
kind: general
concerns: {properties: [path-connected, simply-connected]}
status: lean
lean: TopologyByExample.VanKampen.glueAlongRoutes
---
## Statement

Let $(U_i)$ be an open cover of $X$ with $r\in U_i$ for all $i$.
Assume that for every $x\in X$ there is a path from $r$ to $x$
lying in every $U_i$ containing $x$.

For a group $G$, let $f_i:\pi_1(U_i,r)\to G$ be homomorphisms.
Suppose $f_i$ and $f_j$ give the same value on every loop based
at $r$ in $U_i\cap U_j$. Then there is a unique homomorphism
$\pi_1(X,r)\to G$ inducing all the $f_i$.

## Proof

For each $x$ choose a path $s_x$ as in the hypothesis, with $s_r$
constant. For a path $p$ from $x$ to $y$ in $U_i$, form the based
loop that follows $s_x$, then $p$, then $s_y$ in reverse. Give
$p$ the value of $f_i$ on the class of this loop.

These labels are invariant under homotopies in $U_i$ relative to
the endpoints. They respect concatenation, since the intervening
path traversed backwards and forwards cancels up to homotopy.
They agree on overlaps, since both chosen paths at the endpoints
lie in the overlap. By [groupoid gluing](van-kampen-groupoid.md)
they extend uniquely to $X$. Restriction to loops at $r$ gives the
required homomorphism because $s_r$ is constant.

Any other extension assigns labels to all paths by the same way
of closing them to loops. The resulting representation agrees
with the prescribed labels in every $U_i$, so it has the same
values on all paths and in particular on loops at $r$. $\blacksquare$
