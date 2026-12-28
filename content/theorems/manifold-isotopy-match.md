---
name: Homotopic embeddings on chart lines are ambiently isotopic
kind: general
concerns: {properties: [compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.OnChartLines.match_homotopic
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space in which
every point is the image of zero under an open embedding
$\mathbb R^m\to X$, for some fixed $m\ge 4$. Let $P$ be a compact metric
space and $b,c\colon P\to X$ embeddings on
[chart lines](manifold-small-isotopy-match.md). Thus each image lies
on finitely many affine lines in the open unit cube of its own chart.

Suppose $b$ and $c$ are homotopic in an open set $O\subseteq X$.
Then there is an isotopy $H_t$ from the identity, fixing $X\setminus O$
pointwise throughout, with $H_1\circ b=c$. Each $H_t$ is a
homeomorphism of $X$, and both $H_t(y)$ and $H_t^{-1}(y)$ are continuous
in $(t,y)$. The intermediate maps in the given homotopy need not be
embeddings.

## Proof

The image of the homotopy is a compact subset of $O$. By
[ambient approximation along a homotopy](manifold-homotopy-on-lines.md)
there is an isotopy $F_t$ from the identity fixing $X\setminus O$
whose endpoint carries $b$ arbitrarily close to $c$. The new
embedding $F_1\circ b$ still lies on chart lines, since we can
compose its original chart with $F_1$. Its image lies in $O$.

Choose the approximation close enough to apply the
[matching theorem for nearby embeddings](manifold-small-isotopy-match.md)
with $c$ as the prescribed initial embedding. This gives an isotopy
$G_t$ from the identity, also fixing the complement of $O$, such that
$G_1\circ c=F_1\circ b$. Now take $H_t=G_t^{-1}F_t$. $\blacksquare$
