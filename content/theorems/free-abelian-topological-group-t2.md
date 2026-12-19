---
name: The free abelian topological group on a Tychonoff space is Hausdorff
kind: transfer
operator: free-abelian-topological-group
clauses:
  - [~arg1.tychonoff-space, result.t2]
status: lean
lean: TopologyByExample.FreeAbelianTopGroup.hausdorff
---
## Statement

If $X$ is [Tychonoff](../properties/tychonoff-space.md), then its
[free abelian topological group](../operators/free-abelian-topological-group.md)
$A(X)$ is [Hausdorff](../properties/t2.md).

## Proof

Apply the separation assertion of
[Markov’s theorem for abelian groups](markov-free-abelian-topological-group.md).
$\blacksquare$
