---
name: The free abelian topological group reflects σ-compactness on Tychonoff spaces
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.tychonoff-space, ~result.sigma-compact, arg1.sigma-compact]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.sigmaCompact_of_group
---
## Statement

If $X$ is [Tychonoff](../properties/tychonoff-space.md) and its
[free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$ is [σ-compact](../properties/sigma-compact.md), then $X$ is σ-compact.

## Proof

By [Markov’s theorem](markov-free-abelian-topological-group.md), the basis
vectors form a closed subspace homeomorphic to $X$. Their intersection
with each compact set is compact. Restricting a countable compact cover
of $A(X)$ gives one of $X$. $\blacksquare$
