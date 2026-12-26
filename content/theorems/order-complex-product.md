---
name: Order complexes of products of finite orders
kind: general
concerns: {properties: [cw-complex, compact]}
status: lean
lean: TopologyByExample.McCord.Realization.prodHomeomorph
---
## Statement

For finite partially ordered sets $P,Q$, give $P\times Q$ the
coordinatewise order. The two projections induce a homeomorphism
$$
|P\times Q|\longrightarrow |P|\times |Q|
$$
of geometric realisations of order complexes.

## Proof

Write a point as a nonnegative weight function of total mass one
supported on a chain. Projection sends $z$ to the two marginals
$$
x(p)=\sum_{q\in Q}z(p,q),\qquad y(q)=\sum_{p\in P}z(p,q).
$$
Both have chain support. The map is continuous since all the sums
are finite.

More generally, any two nonnegative weights $x,y$ of equal total
mass, each with chain support, arise from a unique weight on the
product with chain support. Induct on the sum of the support sizes.
At total mass zero the joint weight is zero. Otherwise take the
greatest supported vertices $a,b$ in the two orders. The value at
$(a,b)$ must be $d=\min(x(a),y(b))$. It cannot exceed either
marginal, and if it were strictly less than both there would be
positive weights at $(a,q)$ and $(p,b)$ with $p<a$ and $q<b$.
These vertices are incomparable.

Subtract $d$ at $a$ and $b$ respectively. At least one support
shrinks, so the smaller marginals have a unique joint weight on
a chain. Every point in its support lies below $(a,b)$. Adding
$d$ there gives the required joint weight and every solution
arises this way. The continuous bijection is a homeomorphism by
compactness and the Hausdorff property. $\blacksquare$
