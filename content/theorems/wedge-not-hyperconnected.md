---
name: Closed-point wedges of spaces with at least two points are not hyperconnected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.hyperconnected]
conditions: [arg1.nontrivial, arg2.nontrivial]
status: lean
lean: TopologyByExample.ClosedPointWedge.not_preirreducibleSpace
lean_proof: "fun hX hY h ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.not_preirreducibleSpace h"
---
## Statement

If $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md) and
at least two points, then their [closed-point wedge sum](../operators/wedge.md)
$X \vee Y$ is not [hyperconnected](../properties/hyperconnected.md).

## Proof

The complements of the chosen closed basepoints in $X$ and $Y$ map to two
disjoint nonempty open subsets of $X \vee Y$.
