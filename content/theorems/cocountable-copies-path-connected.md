---
name: Path connectedness of cocountable copies
kind: transfer
operator: cocountable-copies
clauses:
  - [~result.path-connected, arg1.path-connected]
  - [~arg1.path-connected, result.path-connected]
status: lean
lean: TopologyByExample.CocountableCopies.pathConnected_iff
lean_proof: "⟨TopologyByExample.CocountableCopies.pathConnected_iff.mp, TopologyByExample.CocountableCopies.pathConnected_iff.mpr⟩"
---
## Statement

The space $E(X)$ of [cocountable copies](../operators/cocountable-copies.md)
is [path connected](../properties/path-connected.md)
if and only if $X$ is.

## Proof

Every point can be joined to its central mate by a path which starts
at the central point and takes its other value at all positive times.
Thus paths in $X$ suffice to join points in $E(X)$. In the other
direction, a path between central points
[projects to a path](cocountable-copies-projection.md) in $X$. $\blacksquare$
