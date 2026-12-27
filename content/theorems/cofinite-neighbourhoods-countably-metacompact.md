---
name: Dense neighbourhoods preclude countable metacompactness
kind: general
concerns:
  properties: [baire, countable-sets-closed, countably-metacompact]
status: lean
lean: TopologyByExample.CountableDeletion.not_countablyMetacompact_of_cofinite
---
## Statement

Let $X$ be a nonempty [Baire space](../properties/baire.md) in which
[countable sets are closed](../properties/countable-sets-closed.md).
Suppose a countable set $D\subseteq X$ has the property that every open
set containing cofinitely many points of $D$ is dense in $X$. Then $X$
is not [countably metacompact](../properties/countably-metacompact.md).

## Proof

The set $D$ is infinite, since otherwise the empty set would be dense.
Enumerate $D=\{d_0,d_1,\ldots\}$. The closed sets
$F_n=D\setminus\{d_0,\ldots,d_n\}$ decrease to the empty set.
Countable metacompactness would give
[open supersets with empty intersection](countably-metacompact-decreasing-closed-sets.md).
Every such superset of $F_n$ is dense. The Baire property makes their
intersection dense, which is impossible in a nonempty space. $\blacksquare$
