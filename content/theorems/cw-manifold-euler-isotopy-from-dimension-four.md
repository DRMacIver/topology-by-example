---
name: Isotoping away all fixed points in dimension at least four
kind: general
concerns: {properties: [compact, connected, cw-complex, topological-manifold, homeomorphism-fixed-point-property, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.FixedPointIndex.isotopy_iff_eulerCharacteristicZero_of_four
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md)
locally homeomorphic to $\mathbb R^d$ for some $d\ge4$.
The identity of $X$ is isotopic to a homeomorphism without fixed
points if and only if
[$\chi(X)=0$](../properties/euler-characteristic-zero.md).

Here an isotopy is a family of homeomorphisms $H_t$, $0\le t\le1$,
such that both $H_t(x)$ and $H_t^{-1}(x)$ are continuous in $(t,x)$.
Only the last map is required to have no fixed points.

## Proof

An isotopy gives a homotopy, so the
[criterion for deforming the identity](cw-manifold-euler-motion.md)
proves necessity.

Suppose $\chi(X)=0$. Choose a
[compatible metric](cw-complex-compact-implies-metrizable.md).
Each point admits a chart from all of $\mathbb R^d$ taking zero
to that point, by fitting a ball inside a coordinate neighbourhood.
Apply [finite affine isolation](manifold-finite-affine-fixed-points.md).
We obtain a homeomorphism $f$ isotopic to the identity, a chart
$e\colon\mathbb R^d\to X$ and a convex open set $U$ in its domain
with the following properties.

- The fixed set is $e(S)$ for a finite $S\subset U$.
- In these coordinates $f$ is affine near every point of $S$.
- The image $f(e(U))$ lies in the chart.

Fix a [finitely additive distribution of the Lefschetz number](lefschetz-finite-additivity.md)
and write $i(x)$ for its value on $\{e(x)\}$ for $f$. Then
$$
\sum_{x\in S}i(x)=L(f)=L(\mathrm{id}_X)=\chi(X)=0.
$$
Every summand is [$1$ or $-1$](manifold-affine-fixed-point-index.md).

If $S$ is nonempty, choose two points of opposite sign at minimum
distance in the chart. Their open segment misses $S$, since a
point of $S$ on that segment would form a closer opposite pair
with one of the endpoints. By [pair cancellation](manifold-affine-pair-removal.md)
there is another homeomorphism isotopic to the identity satisfying
all three conditions, with these two points deleted from $S$.
Repeating the argument gives the required homeomorphism.
$\blacksquare$
