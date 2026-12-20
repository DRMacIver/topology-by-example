---
name: Homology ranks from a specified free abelian quotient
kind: general
concerns:
  properties: [aspherical, path-connected, abelian-fundamental-group, finitely-generated-fundamental-group, finitely-generated-homology, euler-characteristic-zero]
status: lean
lean: TopologyByExample.AveragedCones.binomial_of_quotient
---
## Statement

Let $X$ be [path connected](../properties/path-connected.md) and
[aspherical](../properties/aspherical.md), and suppose $G=\pi_1(X,x)$
is abelian. Given a surjection $G\to\mathbb Z^r$ with finite kernel,
the rational homology in degree $j>0$ has dimension $\binom rj$.

There is a common integer $M>0$ such that in every positive degree
$j$ there are $\binom rj$ independent integral homology classes
whose span contains $M H_j(X;\mathbb Z)$. With trivial kernel we
can take $M=1$, so these classes form integral bases.

## Proof

In the [marked resolution](aspherical-marked-resolution.md) take
coinvariants first by the kernel, then by the inverse images of
the coordinate subgroups of $\mathbb Z^r$ in increasing order.
The last subgroup is $G$. Each step adjoins a lift of a coordinate
vector. No nonzero multiple of this vector is in the previous
coordinate subgroup.

The [binomial cycle construction](aspherical-abelian-binomial-cycles.md)
therefore applies with these subgroups. The initial multiplier is
the order of the kernel, by summing over its translations. Each
step squares the multiplier and adds the previous family sizes
in degrees $j$ and $j-1$, starting with a single class in degree
zero and none in positive degrees. This gives precisely $\binom rj$
classes, and the multiplier stays one for trivial kernel.

A rational dependence would give an integral one by clearing the
denominators both of its coefficients and of a chain witnessing
the boundary. Conversely every rational cycle becomes integral
after multiplication by a positive integer, since its support is
finite. Multiplication by $M$ then puts its class in the integral
span, proving rational spanning. $\blacksquare$
