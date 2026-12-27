---
name: 'Lindelöf subspaces with discrete remainder'
kind: general
concerns:
  properties: [lindelof, discrete]
status: lean
lean: TopologyByExample.isLindelof_iff_of_discrete_remainder
---
## Statement

Let $K\subseteq S\subseteq X$, with $K$
[Lindelöf](../properties/lindelof.md) and $S\setminus K$
[discrete](../properties/discrete.md). Then $S$ is Lindelöf
if and only if $S\setminus U$ is countable for every open
$U\subseteq X$ containing $K$.

## Proof

If $S$ is Lindelöf, then $S\setminus U$ is Lindelöf as a
closed subset of $S$. It is discrete, hence countable.

Conversely, given a cover of $S$ by open sets of $X$, select
countably many covering $K$. Their union $U$ leaves only countably
many points of $S$ uncovered. Choose one more member for each. $\blacksquare$
