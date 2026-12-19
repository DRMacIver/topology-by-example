---
name: Countability of the free topological group
kind: transfer
operator: free-topological-group
rule: iff-all
property: countable
status: lean
lean: TopologyByExample.FreeTopGroup.countable_iff
---
## Statement

The [free topological group](../operators/free-topological-group.md) $F(X)$
is [countable](../properties/countable.md) if and only if $X$ is countable.

## Proof

The generator map is injective. Conversely, if $X$ is countable,
each finite power of $X$ is countable. There are only countably
many [word maps](topological-group-word-images.md) and their images
cover $F(X)$. $\blacksquare$
