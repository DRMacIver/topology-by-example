---
name: The closed discrete set of first-letter rows
order: 7
status: lean
lean: TopologyByExample.LabelledCylinders.fringe_closed_discrete
---
## Statement

The set $P$ of all $p_r$ with $r$ splitting at $0$ is closed and discrete
in $X$.

## Proof

Every enlarged cylinder of length one misses $P$, since the centres
of a row splitting at $0$ have distinct first letters. This gives a
neighbourhood of each word missing $P$.

At $p_r$ the set $\widehat{V_{r,0}}$ meets $P$ only, if at all, in $p_r$.
Indeed take $p_s\in P$ distinct from $p_r$. Some tail of $s$ misses
a tail of $r$. The remaining finitely many cells of $r$ use only finitely
many first letters, so a later tail of $s$ avoids those as well.
Thus no tail of $s$ can lie in $V_{r,0}$. $\blacksquare$
