---
name: 'Compact Hausdorff groups are dyadic'
kind: implication
hypotheses: [compact, t2, admits-topological-group-structure]
conclusion: dyadic
status: lean
lean: TopologyByExample.Alpha.CompactGroup.dyadic_of_admits
lean_proof: "@TopologyByExample.Alpha.CompactGroup.dyadic_of_admits X t h1 h2 h3"
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space [admitting a topological group structure](../properties/admits-topological-group-structure.md)
is [dyadic](../properties/dyadic.md).

## Proof

*Separating coordinates.* Fix a compatible group law on $G$. For each
continuous $f:G\to\mathbb R$, use the coordinate
$$
v_f(x)(u)=f(ux)\qquad(u\in G)
$$
with values in the complete metric space $C(G,\mathbb R)$ with the
supremum norm. Joint continuity in $(u,x)$ and compactness in $u$ give
continuity of $v_f$. Evaluation at the identity shows that the coordinates
separate points, since continuous real functions separate points of a
compact Hausdorff space.

*Openness.* Fix any subfamily of coordinates and let $x\sim y$ mean
agreement on them. This relation is invariant under left translation,
since $u$ ranges over the whole group. For an open set $U$, suppose
$x\sim y$ with $y\in U$. All $z$ sufficiently close to $x$ satisfy
$zx^{-1}y\in U$ and $z\sim zx^{-1}y$. Thus the saturation of $U$ is
open. The coordinate projection is a quotient map onto its image by
compactness and Hausdorffness, so it is open onto that image. The
[open projection criterion](compact-group-open-projections.md) applies. $\blacksquare$
