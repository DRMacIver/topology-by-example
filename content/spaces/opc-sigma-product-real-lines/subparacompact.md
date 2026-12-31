---
value: false
status: lean
lean: TopologyByExample.PointGames.not_subparacompact_onePoint_sigmaGroup
---
Cover $X$ by the complements of $\{0\}$ and $\{\infty\}$. These are
open since $G$ is Hausdorff and open in $X$, and $\{0\}$ is compact.
Take any sequence of open covers refining this cover. In the $n$th
cover choose a member $A_n$ containing zero and a member $B_n$
containing infinity. They are distinct, since no member of a
refinement contains both points.

For each $n$ choose a finite set $F_n$ of coordinates such that any
function in $G$ vanishing on $F_n$ belongs to $A_n$. This is possible
by the product topology. The union of these finite sets is countable,
so choose distinct real numbers $i_n$ outside it.

The compact set $X\setminus B_n\subseteq G$ has bounded projection on
coordinate $i_n$. Define $f(i_n)$ to exceed an upper bound for this
projection and set $f$ to zero on all other coordinates. This function
has countable support. It belongs to every $A_n$ since it vanishes on
$F_n$, and to every $B_n$ by the choice of $f(i_n)$. Thus no cover
in the sequence has multiplicity one at $f$. $\blacksquare$
