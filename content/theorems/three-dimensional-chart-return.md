---
name: A compact model for an inessential return to a three-dimensional chart
kind: general
concerns: {properties: [compact, locally-n-euclidean, metrizable]}
status: lean
lean: TopologyByExample.FixedPointIndex.Isotopy.chart_germ
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space
[locally Euclidean](../properties/locally-n-euclidean.md) of
dimension three. Let $e:\mathbb R^3\to X$ be an open embedding
and $J_t$ an [isotopy](path-as-point-track.md) starting at
the identity. Suppose the path $t\mapsto J_t(e(x))$ is homotopic
relative to its endpoints to a path in the image of $e$.

There is a compactly supported homeomorphism $H$ of $\mathbb R^3$
such that $e(H(v))=J_1(e(v))$ on a neighbourhood of $x$.

## Proof

Put $p=e(x)$. By [matching the two paths](matching-homotopic-paths.md),
postcompose $J_t$ with a loop of homeomorphisms based at the
identity to arrange $J_t(p)\in e(\mathbb R^3)$ throughout.
This preserves $J_1$. Use the
[chart translation](path-as-point-track.md) to obtain an isotopy
$B_t$ from the identity with $B_t(p)=J_t(p)$, supported in a
compact part of the chart. Thus $A_t=B_t^{-1}J_t$ fixes $p$.

For sufficiently close $a,b\in[0,1]$ the isotopy
$$
 t\longmapsto A_{(1-t)a+tb}A_a^{-1}
$$
is uniformly close to the identity in both directions by
compactness and joint continuity. As it fixes $p$,
[local realisation for small motions](three-dimensional-small-fixed-germs.md)
gives a homeomorphism supported in any prescribed neighbourhood
of $p$ and agreeing with $A_b A_a^{-1}$ near $p$.

Fix a closed coordinate ball with $p$ in its interior. The set
of $a$ for which $A_a$ agrees near $p$ with a homeomorphism
supported in this ball is open and closed. Indeed the preceding
local realisations in the same ball work in either direction,
and agreement near $p$ persists under composition since all the
maps fix $p$. The set contains zero and hence one.
Postcomposing the resulting homeomorphism with $B_1$ gives a
model for $J_1$ supported in a compact part of the chart.
Its restriction in the coordinates of $e$ gives $H$.
$\blacksquare$
