---
name: 'A Gδ space with a finite-to-one open map to a hereditarily Lindelöf space is hereditarily Lindelöf'
kind: general
concerns:
  properties: [gdelta-space, hereditarily-lindelof]
status: lean
lean: TopologyByExample.BoundaryGerms.FiniteOpen.hereditary
---
## Statement

Suppose $f:X\to Y$ is an open map, not necessarily continuous, and
every fibre $f^{-1}(y)$ is finite. If $X$ is a
[$G_\delta$ space](../properties/gdelta-space.md) and $Y$ is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
then $X$ is hereditarily Lindelöf.

## Proof

Given any family $\mathcal U$ of open sets in $X$, we select
countably many members with the same union. Start with no sets
selected. At each round let $W$ be the union of those already
selected. The closed set $X\setminus W$ is $G_\delta$, so take
countably many open supersets $V_n$ of it that
[recover its trace on each fibre](finite-to-one-gdelta-traces.md).

For each $n$, the family
$$
\{f[U\cap V_n]: U\in\mathcal U\}
$$
consists of open sets in $Y$. Choose countably many members with
the same union, using hereditary Lindelöfness, and add the
corresponding $U$ to our selection.

Consider a fibre containing a point of $\bigcup\mathcal U$
outside $W$. Choose $n$ so that $V_n$ agrees with $X\setminus W$
on that fibre. Its image point belongs to the displayed union,
so some newly selected $U$ meets the fibre inside $V_n$.
This covers at least one new point of the fibre.

Repeat for countably many rounds. Each fibre is finite, so no
point in the original union remains uncovered. Applying this to
ambient open sets covering an arbitrary subspace proves the
claim. $\blacksquare$
