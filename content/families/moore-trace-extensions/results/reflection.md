---
name: 'Eight properties determined by the original space'
order: 14
status: lean
lean: TopologyByExample.MooreTraces.Data.reflection
---
## Statement

For each of the following properties the extension $Y$
has the property if and only if $X$ does.

* [First countability](../values/first-countable.md) and
  [second countability](../values/second-countable.md).
* [Weak local compactness](../values/weakly-locally-compact.md)
  and [local compactness](../values/locally-compact.md).
* [Lindelöfness](../values/lindelof.md) and
  [$\sigma$-compactness](../values/sigma-compact.md).
* [Every closed set being a $G_\delta$](../values/gdelta-space.md)
  and [scatteredness](../values/scattered.md).

## Proof

*Sufficiency.* The linked arguments lift each property
from $X$ to $Y$.

*Necessity.* First and second countability, the $G_\delta$
condition and scatteredness pass to subspaces.
For the other four properties use that $X$ is
[closed in $Y$](embedding.md).
A compact neighbourhood in $Y$ restricts to a compact
neighbourhood in $X$, and it may be chosen within a prescribed
ambient neighbourhood in the locally compact case.
An open cover of $X$ lifts to open subsets of $Y$,
which together with $Y\setminus X$ cover $Y$.
Finally a countable compact cover of $Y$ restricts
to a countable compact cover of $X$. $\blacksquare$
