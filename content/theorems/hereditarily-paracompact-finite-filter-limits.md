---
name: 'Finite limit sets in well-filtered hereditarily paracompact $T_1$ spaces'
kind: general
concerns:
  properties: [hereditarily-paracompact, well-filtered, t1]
status: lean
lean: TopologyByExample.WeakLimits.finite_limits
---
## Statement

In a [well-filtered](../properties/well-filtered.md)
[hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_1$](../properties/t1.md) space, each proper filter has only
finitely many limits.

## Proof

Its limit set is [Noetherian](hereditarily-paracompact-pairwise-nonseparation.md).
If it contained a countably infinite set $B$, then every cofinite
subset of $B$ would be compact. These sets are saturated by $T_1$ and
form a filtered family of nonempty sets with empty intersection.
This contradicts well-filteredness applied to the empty open set.
$\blacksquare$
