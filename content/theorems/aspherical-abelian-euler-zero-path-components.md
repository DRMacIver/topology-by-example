---
name: Euler characteristic zero and the path components of aspherical spaces
kind: general
concerns:
  properties: [aspherical, abelian-fundamental-group, finitely-generated-fundamental-group, euler-characteristic-zero, finite-fundamental-group]
status: lean
lean: TopologyByExample.IndependentProjection.euler_zero_iff_components
---
## Statement

Suppose $X$ is [aspherical](../properties/aspherical.md) and has
[finitely generated](../properties/finitely-generated-fundamental-group.md)
[abelian fundamental groups](../properties/abelian-fundamental-group.md).
Then $X$ has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
if and only if it has finitely many path components and $\pi_1(X,x)$
is infinite for every $x\in X$.

## Proof

Consider a path component $C$ and a point $x\in C$. Its homotopy
groups at $x$ agree with those of $X$, since spheres of positive
dimension and the corresponding homotopies have path connected images.
In particular $C$ is aspherical.

If $\pi_1(X,x)$ is finite, the
[positive rational homology groups](aspherical-finite-pi1-positive-rational-homology.md)
of $C$ vanish. Since $H_0(C;\mathbb Q)$ has dimension one,
$\chi(C)=1$. If $\pi_1(X,x)$ is infinite, the
[abelian calculation](aspherical-abelian-infinite-euler-zero.md)
gives $\chi(C)=0$.

When $X$ has finitely many path components, $\chi(X)$ is therefore
defined and equals the number of components with finite fundamental
group. Indeed, the singular chain complex is the direct sum of those
of the components, since each singular simplex lies in one component
together with all its faces. The rational Betti numbers add, and the
finitely many componentwise degree bounds have a common upper bound.
Finally, Euler characteristic zero already requires
[finitely many path components](euler-characteristic-zero-finitely-many-path-components.md).
$\blacksquare$
