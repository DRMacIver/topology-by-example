---
name: The group of the planar covering
status: lean
lean: TopologyByExample.CWKleinBottle.fundamental_group
order: 1
---
## Statement

The fundamental group at $q(0,0)$ is isomorphic to the group of
transformations $a^m b^n$ in the [definition](../index.md).

## Proof

Only the identity fixes a point, since a fixed point forces first
$n=0$ and then $m=0$. For two compact subsets of the plane only finitely
many transformations can take a point of the first into the second.
Indeed, boundedness of the coordinates bounds both $m$ and $n$.
Thus the action is free and properly discontinuous, so the projection
is a covering. The plane is simply connected. Lifting loops from the
origin therefore identifies their homotopy classes with the fibre over
$q(0,0)$, on which the group acts freely and transitively. Taking the
deck transformation from the origin to the endpoint, or its inverse
according to the convention for loop multiplication, gives the required
isomorphism. $\blacksquare$
