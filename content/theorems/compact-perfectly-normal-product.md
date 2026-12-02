---
name: A compact perfectly normal product with one countable base
kind: general
status: lean
lean: TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_prod
concerns:
  properties: [compact, perfectly-normal, second-countable, t2]
  operators: [product]
---
## Statement

If $X$ and $Y$ are compact Hausdorff perfectly normal spaces and $X$ has a
countable base, then $X\times Y$ is perfectly normal.

## Proof

Every open subset of a compact perfectly normal space is a countable union
of compact sets. Fix a countable base $\mathcal B$ for $X$. For an open set
$U\subseteq X\times Y$ and $B\in\mathcal B$, let $V_B$ be the union of all
open sets $V\subseteq Y$ for which $B\times V\subseteq U$. Then
$$U=\bigcup_{B\in\mathcal B}B\times V_B.$$
Each factor in each rectangle is a countable union of compact sets, so $U$
is likewise a countable union of compact sets. These compact sets are closed.
Thus every closed subset of the compact Hausdorff product is a $G_\delta$,
and the product is perfectly normal. $\blacksquare$
