---
name: 'Composition of compactly generated families is continuous in the compact-open topology'
kind: general
concerns:
  properties: [k2-space, compact-open-homeo-group]
status: lean
lean: TopologyByExample.BranchHedgehog.composition_families
---
## Statement

Suppose $P$ is [compactly generated](../properties/k2-space.md).
For any spaces $X,Y,Z$ let $p\mapsto f_p$ and $p\mapsto g_p$
be continuous maps from $P$ to $C(X,Y)$ and $C(Y,Z)$,
respectively. Then $p\mapsto g_p\circ f_p$ is continuous
as a map to $C(X,Z)$. All three function spaces carry the
compact-open topology.

The compact-open topology on a space $C(X,Y)$ of continuous maps has as a
subbase the sets of all $f$ with $f[K]\subseteq U$, for $K\subseteq X$
compact and $U\subseteq Y$ open.

## Proof

By compact generation it suffices to check continuity after
precomposition with any continuous map from a compact Hausdorff space.
So we may assume $P$ itself is compact Hausdorff.

Fix $p\in P$, a compact set $K\subseteq X$ and an open set
$U\subseteq Z$ with $g_p[f_p[K]]\subseteq U$. The condition
$f_q[K]\subseteq g_p^{-1}(U)$ holds on an open neighbourhood
of $p$. Take a compact neighbourhood $A$ of $p$ inside it.
By the [compact union of images theorem](compact-open-family-images.md),
$$
L=\bigcup_{q\in A} f_q[K]
$$
is a compact subset of $g_p^{-1}(U)$. Thus $g_q[L]\subseteq U$
on a neighbourhood of $p$. Intersecting with $A$ gives a
neighbourhood on which $g_q[f_q[K]]\subseteq U$, as required.
$\blacksquare$
