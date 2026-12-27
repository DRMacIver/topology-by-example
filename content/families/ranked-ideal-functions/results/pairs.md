---
name: 'Moving ordered pairs by shears'
order: 11
status: lean
lean: TopologyByExample.GroupProduct.two
---
## Statement

Let $H,K$ be nontrivial Hausdorff topological groups. Suppose
that in each factor a point and a closed set missing it can be
sent continuously to any two prescribed values in the other
factor. Then $H\times K$ is strongly 2-homogeneous.

## Proof

Write both operations additively. For continuous $f:H\to K$,
the shear $(x,y)\mapsto(x,y+f(x))$ is a homeomorphism, with
inverse given by subtracting $f(x)$ on the right. When the first
coordinates of two points differ, choose $f$ to put the second
coordinates at any desired values. The same argument works with
the factors interchanged.

Fix nonzero $a\in H$ and $b\in K$. Given two distinct points, make
their second coordinates distinct if necessary. Then make their
first coordinates $a,0$ and finally their second coordinates $b,0$.
This sends every ordered pair of distinct points to the same pair
$((a,b),(0,0))$. $\blacksquare$
