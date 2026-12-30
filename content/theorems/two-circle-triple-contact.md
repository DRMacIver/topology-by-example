---
name: 'Neighbourhoods of the omitted points meet near every nonisolated centre'
kind: general
concerns:
  properties: [semi-hausdorff, dim-at-most-one]
status: lean
lean: TopologyByExample.HalfLineBridges.Bands.triple
---
## Statement

In the [two-circle construction](two-circle-real-charts.md) with
$T_1$ centre space $X$, place the intervals of each circle inside
a punctured circle parametrised by $\mathbb R$, translating their
coordinates by distinct nonnegative multiples of $8$. Denote the
omitted points of $A,B$ by $p,q$ respectively, and call them the
*poles*.

At any nonisolated centre $x$, every three open neighbourhoods of
$p,q,x$, one of each, have nonempty triple intersection.

## Proof

Let $U,V$ be open neighbourhoods of $p,q$ respectively. We first show
that **$\overline U$ is a neighbourhood of $x$**. All but finitely
many of the intervals $L_i,R_i$ lie in $U$. For each $i$ with
$R_i\subseteq U$, all the junctions $q_{ij}$ also lie in
$\overline U$, as their negative halves approach them from $R_i$.

Remove from $X$ the finitely many isolated centres for which one of
$L_i,R_i$ fails to lie in $U$. The remainder is a neighbourhood of $x$
in $X$. The corresponding centres and all points assigned to them
form a neighbourhood of $x$ in the constructed space, by the support
of the curves in the construction. Its noncentre points all lie in
$\overline U$. Its interior therefore lies in $\overline U$ by
density of the noncentres.

Next **$x\in\overline V$**. Along either arm of the curve approaching
$x$, successive pieces use distinct isolated centres. The connectors
between them pass through distinct junctions. All but finitely many
of the junctions belong to $V$, as their coordinates in the punctured
circle $B$ escape to infinity.

Given an open neighbourhood $W$ of $x$, the open set
$W\cap\operatorname{int}\overline U$ consequently meets $V$.
This nonempty open intersection lies in $\overline U$, so it meets
$U$ as well. $\blacksquare$
