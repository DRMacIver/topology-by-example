---
name: Totally path disconnected locally compact Hausdorff groups are totally disconnected
kind: implication
hypotheses: [t2, locally-compact, admits-topological-group-structure, totally-path-disconnected]
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.LocalGroup.totallyDisconnected_of_totallyPathDisconnected
---
## Statement

A [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space which
[admits a topological group structure](../properties/admits-topological-group-structure.md)
and is [totally path disconnected](../properties/totally-path-disconnected.md)
is [totally disconnected](../properties/totally-disconnected.md).

## Proof

Choose a compatible group law. If some connected subset had more than
one point, the [arc theorem for locally compact groups](locally-compact-group-arc.md)
would supply a path with distinct endpoints, contradicting total path
disconnectedness. $\blacksquare$
