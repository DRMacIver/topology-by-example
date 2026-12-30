---
name: 'All subsets of small closed sets in countably compact Toronto spaces are countably compact'
kind: general
concerns:
  properties: [toronto, countably-compact]
status: lean
lean: TopologyByExample.HalfLineBridges.Toronto.closed_subsets
---
## Statement

Let $X$ be an infinite [countably compact](../properties/countably-compact.md)
[Toronto space](../properties/toronto.md). If $F$ is closed in $X$ with
$|F|<|X|$, then every subset of $F$ is countably compact.

## Proof

For $S\subseteq F$, remove $F\setminus S$ from $X$. The remaining
subspace has cardinality $|X|$, so it is homeomorphic to $X$ and
hence countably compact. Its intersection with $F$ is exactly $S$.
This makes $S$ closed in a countably compact space, so $S$ is
countably compact. $\blacksquare$
