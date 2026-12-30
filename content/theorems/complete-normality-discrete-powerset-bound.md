---
name: Complete normality bounds discrete sets in a closure
kind: general
concerns:
  properties: [completely-normal, countable-spread]
status: lean
lean: TopologyByExample.ExtremalCompactness.no_discrete_powerset
---
## Statement

Let $X$ be [completely normal](../properties/completely-normal.md) and let
$(x_i)_{i\in I}$ be any family of points of $X$. There cannot be points
$p_s\in\overline{\{x_i:i\in I\}}$ and open sets $V_s$ in $X$, indexed by
all subsets $s$ of $I$, such that $p_t\in V_s$ if and only if $s=t$.

## Proof

Suppose there were such points and open sets. Write $x[s]=\{x_i:i\in s\}$ and put
$$
\mathcal B=\{s\subseteq I:p_s\notin\overline{x[s]}\}.
$$
The points indexed by $\mathcal B$ and the remaining points form separated
sets. Indeed, each $V_s$ misses all points in the other set. Complete normality
gives disjoint open sets $U,W$ containing the first and second sets respectively.

Take $s=\{i\in I:x_i\in U\}$. If $s\in\mathcal B$, then $p_s\in U$.
Since $p_s$ belongs to the closure of the whole family, every neighbourhood
of $p_s$ meets the family inside $U$. Thus $p_s\in\overline{x[s]}$, a
contradiction. If $s\notin\mathcal B$, then $W$ is a neighbourhood of $p_s$
missing $x[s]$, again a contradiction. $\blacksquare$
