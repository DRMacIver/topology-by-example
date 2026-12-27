---
name: 'Disjoint closed sets covering all but countably many points'
order: 18
status: lean
lean: TopologyByExample.JonesGraph.almost_cover
---
## Statement

Let $T$ be an uncountable $\sigma$-connected $T_1$ space.
If a countable family of pairwise disjoint closed sets covers all but
countably many points of $T$, some member is $T$.

## Proof

Adjoin one singleton for each missing point. These singletons are
closed, so after discarding empty sets we have a countable partition
into nonempty closed sets. By $\sigma$-connectedness one member
contains every point, and uncountability rules out an added singleton. $\blacksquare$
