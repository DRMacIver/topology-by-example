---
name: A dimension restriction from fixed points of homeomorphisms
kind: general
concerns: {properties: [cw-complex, compact, connected, topological-manifold, homeomorphism-fixed-point-property, trivial-first-homology, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.CWComplexes.dimension_three_of_homeomorphismFixedPointProperty
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md)
locally homeomorphic to $\mathbb R^d$. Suppose $X$ has
[trivial first integral homology](../properties/trivial-first-homology.md),
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
and the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
Then $d=3$.

## Proof

A fixed point of the identity gives a point of $X$. The space is
path connected, since a CW-complex is locally path connected. It is
also [metrizable](cw-complex-compact-implies-metrizable.md) and hence
second-countable by compactness.

If $d=0$, then $X$ is discrete and connected, so it is a single
point and has Euler characteristic one. If $d=1$, then $X$ is a
[circle](compact-connected-one-manifold-characterisation.md),
whose first integral homology is infinite cyclic.

If $d=2$, then $H_2(X;\mathbb Q)$ is
[nonzero](compact-manifold-trivial-first-homology-top-homology.md)
and [at most one-dimensional](manifold-top-line-injection.md).
Higher rational homology [vanishes](manifold-homology-dimension.md).
Thus $\chi(X)=1-0+1=2$.

Finally, if $d\ge4$, the
[isotopy criterion](cw-manifold-euler-isotopy-from-dimension-four.md) gives a
fixed-point-free homeomorphism. Only $d=3$ remains. $\blacksquare$

In dimension three the
[isotopy from a triangulation](closed-three-manifold-motion.md)
also ends at a homeomorphism without fixed points. Thus the
hypotheses cannot hold in any dimension.
