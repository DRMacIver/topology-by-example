---
name: The free abelian topological group on a σ-compact space is σ-compact
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.sigma-compact, result.sigma-compact]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.sigmaCompact
---
## Statement

If $X$ is [σ-compact](../properties/sigma-compact.md), then so is its
[free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$.

## Proof

The basis vectors generate $A(X)$ and depend continuously on the points
of $X$. Apply the [word image theorem](topological-group-word-images.md).
$\blacksquare$
