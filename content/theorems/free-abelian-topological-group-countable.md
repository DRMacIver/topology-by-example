---
name: Countability of the free abelian topological group
kind: transfer
operator: free-abelian-topological-group
rule: iff-all
property: countable
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.countable_iff
---
## Statement

The [free abelian topological group](../operators/free-abelian-topological-group.md) $A(X)$
is [countable](../properties/countable.md) if and only if $X$ is countable.

## Proof

The generator map is injective. Conversely, if $X$ is countable,
each finite power of $X$ is countable. There are only countably
many [word maps](topological-group-word-images.md) and their images
cover $A(X)$. $\blacksquare$
