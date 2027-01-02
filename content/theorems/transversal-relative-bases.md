---
name: 'First countability on relatively compact subspaces'
kind: general
concerns:
  properties: [countable-closed-pseudocharacter, first-countable]
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.first_relative
---
## Statement

In a space of [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
every subspace [relatively compact in the cover sense](transversal-game-traces.md)
is [first countable](../properties/first-countable.md).

## Proof

Fix $x\in V$. Adjoin $X$ to a countable family of open neighbourhoods
of $x$ whose closures have intersection $\{x\}$. List them with
repetitions if needed and take finite initial intersections. The
resulting neighbourhoods $P_n$ decrease and their closures still
intersect in $\{x\}$.

If $U$ is an open neighbourhood of $x$ in $X$, the sets
$$
U\cup(X\setminus\overline{P_n})
$$
form an increasing open cover of $X$. A finite subfamily covers
$V$, so a single member does. Then $V\cap P_n\subseteq U$ for the
corresponding $n$. Thus the $V\cap P_n$ form a neighbourhood base
at $x$ in $V$. $\blacksquare$
