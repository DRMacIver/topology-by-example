---
name: The free topological group on a σ-compact space is σ-compact
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.sigma-compact, result.sigma-compact]
status: lean
lean: TopologyByExample.FreeTopGroup.sigmaCompact
---
## Statement

If $X$ is [σ-compact](../properties/sigma-compact.md), then so is its
[free topological group](../operators/free-topological-group.md) $F(X)$.

## Proof

The continuous generator map has image generating $F(X)$, so the
[word image theorem](topological-group-word-images.md) applies.
$\blacksquare$
