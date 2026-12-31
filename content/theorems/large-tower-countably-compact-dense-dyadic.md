---
name: 'Separable countably compact dense subspaces of countable tightness fill dyadic compacta when $\mathfrak p>\aleph_1$'
kind: general
concerns:
  properties: [dyadic, countably-compact, countable-tightness, separable, metrizable]
status: lean
lean: TopologyByExample.Alpha.LargeTower.dense_result
---
## Statement

Suppose the
[pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$ exceeds $\aleph_1$. Let $e:X\to K$ have dense image
in a [dyadic compactum](../properties/dyadic.md) $K$ and induce
the topology of $X$. If $X$ is
[separable](../properties/separable.md),
[countably compact](../properties/countably-compact.md) and of
[countable tightness](../properties/countable-tightness.md), then
$K$ is [metrizable](../properties/metrizable.md) and $e$ is surjective.

## Proof

The map onto $e[X]$ is continuous and open, since every open set
in $X$ is the inverse image of an open set in $K$. Thus $e[X]$
is separable and countably compact. It also has countable tightness.
If $e(x)\in\overline A$ for $A\subseteq e[X]$, openness gives
$x\in\overline{e^{-1}(A)}$. The image of a countable set witnessing
this closure witnesses $e(x)\in\overline A$. We may therefore assume
that $X$ is a dense subspace of $K$ and $e$ is the inclusion.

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
