---
name: The universal covering
order: 4
status: lean
lean: TopologyByExample.TriangleGroups.Reflected.universal
---
## Statement

The universal covering of $E$ is $U\times U^L$, homeomorphic
to $\mathbb R^{72}$. Its group of deck transformations is
$T=\Gamma^L\rtimes\Pi$, where $\Pi$ permutes the coordinates
via $\rho$.

## Proof

Let $q\colon U\to M$ be the
[covering of the fibre factor](../../triangle-fibre-product-manifold/results/covering.md).
Apply $q$ in the last seventeen coordinates, then take the
orbit under $\Pi$. This defines a covering. Indeed, over
an evenly covered neighbourhood in the [base](base.md),
choose one lift to $U$. This trivialises the bundle there,
and over this neighbourhood the proposed map is a disjoint
union of copies of the product of the identity with $q^L$.

The action
$$
(a,g)\cdot(u,z)=
\bigl(gu,(a_i z_{\rho(g)^{-1}i})_{i\in L}\bigr)
$$
of $T$ is free and transitive on each fibre of this covering.
The element $g$ is determined by the first coordinate, and
each $a_i$ then acts between two lifts under $q$. The domain
is the product of eighteen copies of $U\cong\mathbb R^4$,
so it is contractible and the covering is universal. $\blacksquare$
