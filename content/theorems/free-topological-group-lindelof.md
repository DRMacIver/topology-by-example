---
name: The free topological group on an ω-Lindelöf space is Lindelöf
kind: transfer
operator: free-topological-group
clauses:
  - [~arg1.omega-lindelof, result.lindelof]
status: lean
lean: TopologyByExample.FreeTopGroup.lindelof_of_omega
---
## Statement

If $X$ is [$\omega$-Lindelöf](../properties/omega-lindelof.md), then its
[free topological group](../operators/free-topological-group.md) $F(X)$
is [Lindelöf](../properties/lindelof.md).

## Proof

All [finite powers](omega-lindelof-finite-powers.md) of $X$ are Lindelöf.
Their [continuous word images](topological-group-word-images.md) cover
$F(X)$, since the points of $X$ generate the group. $\blacksquare$
