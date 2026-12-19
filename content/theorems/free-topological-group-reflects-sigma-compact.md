---
name: The free topological group reflects σ-compactness on Tychonoff spaces
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.tychonoff-space, ~result.sigma-compact, arg1.sigma-compact]
status: lean
lean: TopologyByExample.FreeTopGroup.sigmaCompact_of_group
---
## Statement

If $X$ is [Tychonoff](../properties/tychonoff-space.md) and its
[free topological group](../operators/free-topological-group.md) $F(X)$
is [σ-compact](../properties/sigma-compact.md), then $X$ is σ-compact.

## Proof

The [generator map is a closed embedding](markov-free-topological-group.md).
Intersect a countable compact cover of $F(X)$ with the closed copy of
$X$ to get a countable compact cover of $X$. $\blacksquare$
