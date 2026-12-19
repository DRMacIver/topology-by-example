---
name: Separability of the free abelian topological group
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.separable, result.separable]
  - [~arg1.completely-regular, ~result.separable, arg1.separable]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.separable_transfer
---
## Statement

If $X$ is [separable](../properties/separable.md), its
[free abelian topological group](../operators/free-abelian-topological-group.md) $A(X)$
is separable. The converse holds for
[completely regular](../properties/completely-regular.md) $X$.

## Proof

Finite powers of a separable space are separable. The continuous
[word maps](topological-group-word-images.md) therefore cover $A(X)$
by countably many separable images. The union of countable dense
subsets of these images is countable and dense in $A(X)$.

Conversely, every continuous real function on $X$ extends to a continuous
homomorphism on $A(X)$. The [real homomorphism criterion](real-characters-reflect-separability.md)
applies. $\blacksquare$
