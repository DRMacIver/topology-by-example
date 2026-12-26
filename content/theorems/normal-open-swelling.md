---
name: Expanding a finite closed family without increasing its multiplicity
kind: general
concerns: {properties: [normal, finite-dimensional]}
status: lean
lean: TopologyByExample.CWComplexes.normal_open_swelling
---
## Statement

Let $X$ be [normal](../properties/normal.md). For each index $i$ in a
finite set, let $F_i\subseteq U_i$, where $F_i$ is closed and $U_i$ is
open in $X$. If each point belongs to at most $k$ of the $F_i$, then
there are open sets $V_i$ with
$$
F_i\subseteq V_i\subseteq U_i
$$
such that each point belongs to at most $k$ of the $V_i$.

## Proof

Work through the indices in turn, starting with the closed sets $F_i$.
At step $i$, let $D$ consist of the points belonging to at least $k$
of the other current closed sets. It is closed, being a finite union
of intersections of $k$ such sets. For $k=0$ take $D=X$.

The multiplicity bound gives $F_i\cap D=\varnothing$. By normality
choose an open $V_i$ with
$$
F_i\subseteq V_i\subseteq\overline{V_i}\subseteq U_i\setminus D.
$$
Replace $F_i$ by $\overline{V_i}$. The replacement misses every point
that already belongs to $k$ other sets, so the closed family still has
multiplicity at most $k$. At the end the bound holds for all the
closures together, hence also for the open sets. $\blacksquare$
