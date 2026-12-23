---
name: Marked rational rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.MarkedRationals.Space
  module: TopologyByExample.Spaces.MarkedRationals
forms:
  subject: the marked rational rows space
---
## Definition

Let $X=\mathbb N\times\mathbb Q$ be a disjoint sum of copies of the
rationals. Mark $a_i=(i,0)$ in each row $i$ and put
$A=\{a_i:i\in\mathbb N\}$ and $D=X\setminus A$.

Adjoin a point $p$. A set $U$ is open if $U\cap X$ is open in $X$
and, whenever $p\in U$, some compact $K\subseteq X$ satisfies
$D\setminus K\subseteq U$. These conditions pass to arbitrary unions
and to finite intersections, taking finite unions of the compact sets
in the latter case. Since $A$ and every such $K$ are closed in $X$,
the sets $B_K=\{p\}\cup(D\setminus K)$ form an open neighbourhood
basis at $p$.

## Description

Every neighbourhood of the [dispersion point](has-dispersion-point.md)
$p$ is dense. Although the space is [Fréchet–Urysohn](frechet-urysohn.md)
and [compact sets are closed](kc-space.md), $p$ has
[no countable neighbourhood basis](first-countable.md).
