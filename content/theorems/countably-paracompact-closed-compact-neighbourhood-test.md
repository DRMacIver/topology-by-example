---
name: 'Closed compact neighbourhoods from countably compact closed subspaces'
kind: general
concerns:
  properties: [countably-paracompact, countably-compact, compact, core-compact, weakly-locally-compact, locally-relatively-compact]
status: lean
lean: TopologyByExample.Alpha.relative_test
---
## Statement

Let $X$ be [countably paracompact](../properties/countably-paracompact.md).
Suppose every closed [countably compact](../properties/countably-compact.md)
subset of $X$ is [compact](../properties/compact.md). If $X$ is either
[core-compact](../properties/core-compact.md) or
[weakly locally compact](../properties/weakly-locally-compact.md),
then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix a point $x$. In both cases there is a neighbourhood $U$ of
$x$ such that every open cover of $X$ has a finite subfamily
covering $U$. Core-compactness gives this with $U$ open, and
weak local compactness gives it with $U$ compact.

Take a countable cover of $\overline U$ by open sets of $X$. Add
$X\setminus\overline U$ and take a locally finite open refinement
covering $X$. The open neighbourhoods witnessing local finiteness
cover $X$, so finitely many cover $U$. Thus only finitely many
members of the refinement meet $U$. These cover $\overline U$
since every open set meeting $\overline U$ meets $U$. Replacing
them by members of the original cover gives a finite subcover.

Hence $\overline U$ is countably compact and therefore compact.
This gives a closed compact neighbourhood of $x$. $\blacksquare$
