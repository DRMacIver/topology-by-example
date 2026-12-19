---
name: Doubling along a set with closed traces on compact Hausdorff images
kind: general
concerns: {properties: [weak-hausdorff, compact, t2]}
status: lean
lean: TopologyByExample.EvaluationGlue.glued_weak_of_closed
---
## Statement

Suppose $Y$ is [weak Hausdorff](../properties/weak-hausdorff.md)
and $S\subseteq Y$ has the following property. For each continuous
image $T$ of a compact Hausdorff space in $Y$, the intersection
$T\cap S$ is closed in $Y$. Then identifying the two copies of each
point of $S$ in $Y\sqcup Y$ gives a weak Hausdorff space.

## Proof

Write $D$ for the quotient, $i_0,i_1:Y\to D$ for the inclusions and
$q:D\to Y$ for the projection. Let $f:K\to D$ be continuous with $K$
compact Hausdorff. Put $T=q(f(K))$. The set $T$ is closed in $Y$ by
weak Hausdorffness, and $T\cap S$ is closed by hypothesis.

Fix $j\in\{0,1\}$. The image $i_j(T)$ is closed in $D$, since its
inverse image under $i_j$ is $T$ and its inverse image under the
other inclusion is $T\cap S$. Therefore $f^{-1}(i_j(T))$ is compact
Hausdorff. Its image under $q\circ f$ is exactly $i_j^{-1}(f(K))$,
which is thus closed in $Y$. This holds for both inclusions, so
$f(K)$ is closed by the quotient topology. $\blacksquare$
