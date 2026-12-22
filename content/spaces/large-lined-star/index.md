---
name: 'Large star with attached lines'
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.LinedStar.nonempty}
lean:
  type: TopologyByExample.LinedStar.Large
  module: TopologyByExample.Spaces.LinedPoset.Examples
forms:
  subject: 'the large star with attached lines'
---
## Definition

Let $I$ be a set of cardinality $2^{2^{\mathfrak c}}$. Take a point $p_r$ for each $r\in I$ and put $P=\{p_r:r\in I\}$. Let $*$ be a further index not in $I$, put $A=I\cup\{*\}$, and let $R_*=P$ and $R_r=\{p_r\}$ for $r\in I$. For each $a\in A$ add points $\ell_{a,n}$ and $t_{a,n}$ for $n\in\mathbb Z$, and one point $s_a$. Let $X$ be the set of all these points, which are distinct. For $n\in\mathbb Z$ let
$$U_{a,n}=R_a\cup\{s_a\}\cup\{\ell_{a,m},t_{a,m}:m\ge n\}.$$

The sets $\{p_r\}$, $\{t_{a,n}\}$ and $U_{a,n}$ form a base $\mathcal B$ for the topology of $X$. Indeed, they cover $X$, and the intersection of two of them is empty or again one of them: the sets $U_{a,m}$ and $U_{a,n}$ are nested, and for $a\ne b$ the set $U_{a,m}\cap U_{b,n}=R_a\cap R_b$ has at most one element.

The points $p_r$ and $t_{a,n}$ are isolated. The least neighbourhood of $\ell_{a,n}$ is $U_{a,n}$. The sets $U_{a,n}$ for $n\in\mathbb Z$ form a neighbourhood base at $s_a$, which has no least neighbourhood. Every nonempty open set contains an isolated point.

For points $x$ and $y$ write $x\le y$ if every neighbourhood of $x$ contains $y$. If $x\le y$, we also say that $y$ lies above $x$. This relation is reflexive and transitive. For distinct points $u$ and $v$ we have $u\le v$, written $u<v$, exactly in the following cases: $\ell_{a,m}<\ell_{a,n}$ for $m<n$; $\ell_{a,m}<s_a$; $\ell_{a,m}<t_{a,n}$ for $m\le n$; and $\ell_{a,m}<p$ and $s_a<p$ for $p\in R_a$. No two of these relations hold in opposite directions, so $\le$ is a partial order. A continuous map preserves $\le$.

## Description

Every point lies above another point, so [every nonempty set has an accumulation point](limit-point-compact.md) and the space is vacuously [collectionwise Hausdorff](collectionwise-hausdorff.md). It is not [weakly Lindelöf](weakly-lindelof.md), although it is [meta-Lindelöf](meta-lindelof.md). It is [contractible](contractible.md), its [covering dimension is at most one](dim-at-most-one.md), and it has [finitely many homeomorphism orbits](finitely-many-orbits.md). It has [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md) and [no dense set of cardinality at most $\mathfrak c$](density-at-most-c.md).
