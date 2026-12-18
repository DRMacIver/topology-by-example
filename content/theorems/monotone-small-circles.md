---
name: "Finitely generated fundamental groups exclude small circles in monotone images"
kind: general
concerns: {properties: [compact, locally-path-connected, finitely-generated-fundamental-group, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.monotone_locally_no_circle
---
## Statement

Let $p:A\to Y$ be a continuous surjection with connected fibres. Suppose
$A$ is [compact](../properties/compact.md) and
[locally path connected](../properties/locally-path-connected.md), with
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).
If $Y$ is Hausdorff of [dimension at most one](../properties/dim-at-most-one.md),
each point of $Y$ has a neighbourhood containing no simple closed curve.

## Proof

Fix $a\in A$ and write $y=p(a)$. For every continuous $r:Y\to S^1$
equal to $1$ near $y$, winding around the circle after applying $rp$
defines a homomorphism $\pi_1(A,a)\to\mathbb Z$. These homomorphisms
generate a subgroup of a finitely generated free abelian group, since
their values on a finite generating set determine them. Finitely many
of the maps $r$ therefore suffice to generate this subgroup.

Choose a connected open neighbourhood $U$ of $y$ on which these finitely
many maps are all $1$. This is possible since $Y$ is a quotient of a
locally connected space. Every loop based at $a$ in $p^{-1}(U)$ thus has
zero winding under $rp$ for **every** $r$ equal to $1$ near $y$.

The open set $p^{-1}(U)$ is connected since $p$ is closed with connected
fibres, so it is path connected. The covering space lifting criterion
now gives a real argument for $rp$ there. It is constant on each connected
fibre and hence descends to a continuous real argument for $r$ on $U$.

Suppose $e:S^1\to U$ embeds a circle. Choose a point on it distinct
from $y$ and an open neighbourhood $V$ of that point disjoint from a
neighbourhood of $y$. On the circle choose a
[map of degree one](circle-supported-degree-one.md) which is $1$ off $V$.
Combine this with the constant $1$ on $Y\setminus V$. Since $Y$ is compact
Hausdorff, it is normal, so the map on this closed union
[extends to $Y$](circle-extension-dimension-one.md). The resulting $r$
has a real argument on $U$, so $re$ is nullhomotopic, a contradiction.
$\blacksquare$
