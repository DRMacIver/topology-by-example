---
name: A disjoint sum of two nonempty spaces is not path connected
kind: transfer
operator: sum
clauses:
  - [~result.path-connected]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.not_pathPreconnectedSpace_sum
---
## Statement

If $X$ and $Y$ are nonempty, then $X \sqcup Y$ is not
[path connected](../properties/path-connected.md).

## Proof

The sum $X \sqcup Y$ is [not connected](sum-not-connected.md), so it is not path
connected, by the theorem that
[path connected spaces are connected](path-connected-implies-connected.md).
$\blacksquare$

The condition is needed: $X \sqcup \emptyset$ is homeomorphic to $X$, which may be
path connected.
