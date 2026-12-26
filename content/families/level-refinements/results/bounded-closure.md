---
name: Closure of a set of bounded height
order: 3
status: lean
lean: TopologyByExample.LevelRefinement.closure_bounded
---
## Statement

If a set $A$ meets only finitely many levels, its closure in $X_h$
is its closure in $\beta\mathbb N$.

## Proof

The refined closure is contained in the ordinary closure since the
topology is finer. Suppose $p$ belongs to the ordinary closure.
Given a basic neighbourhood $U\setminus S$ of $p$ in $X_h$,
the set $S\cap A$ is finite. Removing it from $U$ leaves an open
neighbourhood of $p$ in $\beta\mathbb N$, since finite sets are closed
there. This neighbourhood meets $A$, so $U\setminus S$ does too.
$\blacksquare$
