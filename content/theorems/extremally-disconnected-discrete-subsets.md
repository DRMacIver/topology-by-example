---
name: 'Closed discrete subsets in the completely normal case'
kind: general
concerns:
  properties: [completely-normal, extremally-disconnected, countable-spread, countable-extent, meta-lindelof, t1]
status: lean
lean: TopologyByExample.ExtremalExtent.discrete
---
## Statement

Suppose $X$ is [T₁](../properties/t1.md),
[completely normal](../properties/completely-normal.md),
[extremally disconnected](../properties/extremally-disconnected.md),
and every open subspace is [meta-Lindelöf](../properties/meta-lindelof.md).
Every uncountable discrete subset contains a set of the same size
which is closed and discrete in $X$.

## Proof

For a discrete $D\subseteq X$, any two parts of a partition of
$D$ are separated, since neither meets the closure of the other.
By complete normality they have disjoint open neighbourhoods.
Extremal disconnectedness makes the closures of these open sets
disjoint. The [closed discrete subset theorem](closed-discrete-subsets-of-separated-families.md)
applies. $\blacksquare$
