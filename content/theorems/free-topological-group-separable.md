---
name: Separability of the free topological group
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.separable, result.separable]
  - [~arg1.completely-regular, ~result.separable, arg1.separable]
status: lean
lean: TopologyByExample.FreeTopGroup.separable_transfer
---
## Statement

If $X$ is [separable](../properties/separable.md), its
[free topological group](../operators/free-topological-group.md) $F(X)$
is separable. The converse holds for
[completely regular](../properties/completely-regular.md) $X$.

## Proof

Finite powers of a separable space are separable. The continuous
[word maps](topological-group-word-images.md) therefore cover $F(X)$
by countably many separable images. The union of countable dense
subsets of these images is countable and dense in $F(X)$.

Conversely, every continuous real function on $X$ extends to a continuous
homomorphism on $F(X)$. The [real homomorphism criterion](real-characters-reflect-separability.md)
applies. $\blacksquare$
