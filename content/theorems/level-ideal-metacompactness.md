---
name: Level refinements of compact spaces are metacompact
kind: general
concerns:
  properties: [compact, metacompact]
status: lean
lean: TopologyByExample.LevelRefinement.metacompact
---
## Statement

For a compact space $Y$ and any function $h:Y\to\mathbb N$,
the [level refinement](level-ideal-closure.md) $X_h$ is
[metacompact](../properties/metacompact.md).

## Proof

Let $\mathcal U$ be an open cover of $X_h$. Take a
[finite subfamily](level-ideal-cover-reduction.md) that leaves only a
small set $S$ uncovered. For each $s\in S$, choose a member $W_s$ of
the cover containing $s$. Since $S$ is small there are open neighbourhoods
$V_s$ of $s$ in $Y$, one for each $s\in S$, with each point of $Y$
belonging to only finitely many of them.

Keep the finite subfamily and add the sets $W_s\cap V_s$ for $s\in S$.
These sets are open in $X_h$, cover the missed points and lie in members
of $\mathcal U$. At any point only finitely many have been added to the
original finite selection. $\blacksquare$
