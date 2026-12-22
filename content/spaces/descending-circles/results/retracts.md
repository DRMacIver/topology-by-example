---
name: A four-point circle in every neighbourhood of the limit point
order: 1
status: lean
lean: TopologyByExample.DescendingCircles.circle_retract
---
## Statement

Every neighbourhood of $p$ contains a retract homeomorphic to the
[pseudocircle](../../pseudocircle/index.md).

## Proof

Let $W$ be such a neighbourhood. Since it contains a tail of the
$r$-chain there is a least $n$ with $r_n\in W$. Thus $W\subseteq N_n$,
and $p,r_n,u_n,v_n$ all belong to $W$. The map from the pseudocircle
taking its lower points to $p,r_n$ and its upper points to $u_n,v_n$
is continuous, since the inverse image of an open set is upper.

On $N_n$ define a map back to the pseudocircle. Fix the four labelled
points, send $c_i$ to $p$ for $i\le n$, and send all remaining points
to $u_n$. This preserves the order. In particular the $c_i$ above
$r_n$ all have $i>n$, so they are sent to $u_n$. The inverse image
of an open set is therefore upper in $N_n$. If it contains $p$ it
also contains $u_n$ and hence every $r_k$ with $k>n$, so it is open.
Restricting to $W$ gives the desired continuous left inverse.
$\blacksquare$
