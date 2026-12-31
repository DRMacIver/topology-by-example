---
name: Moving a compactum on chart lines off a planar set
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.OnChartLines.move_off_plane
---
## Statement

Let $X$ and $P$ be [compact](../properties/compact.md) metric spaces.
Fix $m\ge4$ and let $b\colon P\to X$ be an embedding on
[chart lines](manifold-small-isotopy-match.md). For an open embedding
$e\colon\mathbb R^m\to X$, let $L$ be a compact subset of the linear
span of two vectors in $\mathbb R^m$. The chart for $b$ can differ
from $e$.

Given any open set $O$ containing $b(P)\cap e(L)$ and any
$\varepsilon>0$, there is an isotopy $H_t$ of $X$ from the identity
such that
$$
H_1(b(P))\cap e(L)=\varnothing,\qquad
H_t(y)=y\quad(y\notin O),\qquad d(H_t(y),y)<\varepsilon\quad(y\in X).
$$
Each $H_t$ is a homeomorphism, with both $H_t(y)$ and
$H_t^{-1}(y)$ continuous in $(t,y)$.

## Proof

First suppose $b(P)\subseteq O\cap e(\mathbb R^m)$. Write
$a=e^{-1}\circ b$. Approximate $a$ uniformly by a map whose image
lies on finitely many affine lines. Indeed, in the chart for $b$,
extend $a$ from the compact subset of the lines to Euclidean space
and approximate the extension on a large cube by affine interpolation
on a fine triangulation. The intersection of any one of the lines
with any simplex maps into an affine line.

An arbitrarily small translation makes all these image lines miss
the span containing $L$. For each line, translations giving a contact
lie in an affine subspace of dimension at most three. Their finite
union has empty interior in $\mathbb R^m$.

Composing the translated approximation with $e$ gives a map close
to $b$ whose compact image misses $e(L)$. By
[approximation of nearby maps](manifold-homotopy-on-lines.md),
we can approximate it to arbitrary accuracy by the endpoint of
an isotopy applied to $b$, fixing the complement of $O$ and obeying
the motion bound, provided the initial approximation was sufficiently
close. Take the final error small enough to preserve disjointness.

In general, choose a closed neighbourhood $A$ of $b^{-1}(e(L))$ in
$P$ with $b(A)\subseteq O\cap e(\mathbb R^m)$. Apply the first case
to the restriction to $A$, decreasing the motion bound if necessary
to keep $b(P\setminus\operatorname{int} A)$ disjoint from $e(L)$
throughout. These two compact sets were disjoint to start with.
$\blacksquare$
