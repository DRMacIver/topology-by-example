---
name: Homeomorphisms by displacement in one direction
kind: general
concerns: {properties: [real-tvs-topology, strongly-locally-homogeneous]}
status: lean
lean: TopologyByExample.RealVectorTopologySpace.bump
---
## Statement

Let $v$ belong to a [real topological vector space](../properties/real-tvs-topology.md)
$E$. Suppose $f:E\to\mathbb R$ is continuous and
$$
|f(x-tv)-f(x-sv)|\le |t-s|/2
$$
for all $x\in E$ and all $t,s\in\mathbb R$. Then $H(x)=x+f(x)v$
is a homeomorphism of $E$.

## Proof

For $y\in E$ the map $T_y(t)=f(y-tv)$ is a contraction on
$\mathbb R$. Denote its unique fixed point by $u(y)$.
Then $x=y-u(y)v$ satisfies $H(x)=y$. Conversely, any solution
of $H(x)=y$ gives a fixed point $f(x)$ of $T_y$ and therefore
coincides with this $x$.

The contraction estimate gives
$$
|u(y)-u(z)|\le 2|T_y(u(z))-u(z)|.
$$
With $z$ fixed, the right side tends to $0$ as $y$ tends to $z$.
Thus $u$ is continuous, and so are $H$ and its inverse. $\blacksquare$
