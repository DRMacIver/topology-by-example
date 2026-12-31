---
name: 'Countably compact dense subspaces of dyadic compacta when $\mathfrak p>\aleph_1$'
kind: general
concerns:
  properties: [dyadic, countably-compact, countable-tightness, separable, metrizable]
status: lean
lean: TopologyByExample.Alpha.LargeTower.dense_result
---
## Statement

Suppose the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$ exceeds $\aleph_1$. Let $X$ be a dense subspace of a
[dyadic compactum](../properties/dyadic.md) $K$. If $X$ is
[separable](../properties/separable.md),
[countably compact](../properties/countably-compact.md) and of
[countable tightness](../properties/countable-tightness.md), then
$K$ is [metrizable](../properties/metrizable.md) and $X=K$.

## Proof

If $K$ is nonmetrizable, choose a
[continuous projection](first-uncountable-dyadic-projection.md)
$p:K\to\mathbb R^{\omega_1}$ whose image contains $2^{\omega_1}$.
Choose a [dense set $D$](dyadic-dense-compact-pieces.md) such that
every countable subset of $p(D)$ fits in a compact second countable
subspace of $p(D)$.

Put $E=X\cap p^{-1}(p(D))$. We first show that $E$ is dense in $X$.
Given a nonempty open $U\subseteq K$, choose a nonempty open $V$
with $\overline V\subseteq U$, then $d\in D\cap V$. By density of
$X$ we have $p(d)\in\overline{p(X\cap V)}$. By
[lifting in the projection](small-projection-open-closure.md)
applied to $p|_X$ on the open set $X\cap V$, there is a point of
$X\cap\overline V$ with image $p(d)$. This point lies in $E\cap U$.

Also $E$ contains the closure in $X$ of every countable subset of
itself. Indeed, the projected countable set lies in a compact subset
of $p(D)$, which is closed in the real product. Its inverse image
contains the closure in question. Thus $E$ is closed in $X$ by
countable tightness, and $E=X$.

Now project a countable dense subset of $X$. Its image fits in a
compact second countable subspace of $p(D)$. That subspace must
contain $p(K)$ since the image is dense there. This is impossible,
since $2^{\omega_1}$ is not even first countable. A countable family
of basic neighbourhoods uses only countably many coordinates.

Thus $K$ is metrizable. In a metrizable space every countably
compact subspace is compact, so $X$ is closed and $X=K$.
$\blacksquare$
