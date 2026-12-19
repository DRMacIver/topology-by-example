---
name: The free topological group on a Tychonoff space is Hausdorff
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.tychonoff-space, result.t2]
status: lean
lean: TopologyByExample.FreeTopGroup.hausdorff
---
## Statement

If $X$ is [Tychonoff](../properties/tychonoff-space.md), then its
[free topological group](../operators/free-topological-group.md)
$F(X)$ is [Hausdorff](../properties/t2.md).

## Proof

This is the separation assertion of
[Markov’s theorem](markov-free-topological-group.md). $\blacksquare$
