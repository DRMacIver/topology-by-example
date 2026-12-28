---
name: A circle factor and a simply connected forty-two-manifold
kind: general
status: lean
lean: TopologyByExample.CompactGroup.not_group_circle_of_forty_two_chart
concerns:
  properties: [compact, t2, simply-connected, finite-dimensional, admits-topological-group-structure]
---
## Statement

Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
[simply connected](../properties/simply-connected.md) space locally homeomorphic
to $\mathbb R^{42}$. If $S^1\times X$ has
[finite covering dimension](../properties/finite-dimensional.md) and
$H_3(S^1\times X;\mathbb Z)$ is cyclic, then $S^1\times X$
[admits no topological group structure](../properties/admits-topological-group-structure.md).

## Proof

Suppose $G=S^1\times X$ is a topological group. Write $p$ for the circle
projection and $a=p(1)$. By the [circle factor theorem](compact-group-circle-factor.md)
there is a continuous homomorphism
$\chi(g)=p(g)a^{-1}e^{ib(g)}$ for a continuous function $b:G\to\mathbb R$.
The kernel $K$ is a retract of $G$ and $G$ is homeomorphic to $S^1\times K$.
We show that the homology and character hypotheses of the
[simplicity criterion](compact-group-cyclic-third-homology.md) hold for $K$.

*Homology and characters.* The retraction $r:G\to K$ makes $K$ compact
and connected. It induces a surjection on third integral homology,
so $H_3(K;\mathbb Z)$ is cyclic. For a continuous homomorphism
$\psi:K\to\mathbb C^\times$, the map
$$
(t,x)\longmapsto\psi(r(ae^{it},x))
$$
on $\mathbb R\times X$ has a continuous logarithm by simple connectivity
and local path connectivity. For $k=(z,x)\in K$ we have
$z=ae^{-ib(k)}$. Restrict the logarithm along $k\mapsto(-b(k),x)$
to obtain a logarithm of $\psi$. Normalise it to vanish at the identity.
Its failure of additivity is continuous on $K^2$ with values in
$2\pi i\mathbb Z$, and vanishes at the identity, so it vanishes
everywhere. Compactness bounds the logarithm and thus forces it to be
zero. Hence $\psi$ is trivial.

*The dimension of the kernel.* Since $G$ is locally connected, it has a
[faithful finite-dimensional unitary representation](compact-group-faithful-unitary-representation.md).
Restrict it to $K$. Compactness identifies $K$ with the resulting closed
matrix group. By the closed subgroup theorem, exponential coordinates
for its Lie algebra $\mathfrak k$ together with a circle chart give
coordinates for $G$ of dimension $1+\dim_{\mathbb R}\mathfrak k$.
The original product charts have dimension $43$. Invariance of dimension
gives $\dim_{\mathbb R}\mathfrak k=42$.

The simplicity criterion now gives a simple complex Lie algebra
$\mathfrak k+i\mathfrak k$ of complex dimension $42$. This contradicts
the [root count](simple-complex-lie-algebra-dimension-forty-two.md).
$\blacksquare$
