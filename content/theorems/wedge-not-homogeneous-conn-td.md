---
name: Closed-point wedges mixing connected and totally disconnected nontrivial summands are not homogeneous
kind: transfer
operator: wedge
conditions:
  - arg1.nontrivial
  - arg2.nontrivial
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.connected, ~arg2.totally-disconnected, ~result.homogeneous]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_connected_totallyDisconnected
lean_proof: "fun hX hY hc htd ↦ by let := hX; let := hY; let := hc; let := htd; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_connected_totallyDisconnected"
---
## Statement

If $X$ is nontrivial and [connected](../properties/connected.md) while $Y$ is nontrivial and [totally disconnected](../properties/totally-disconnected.md) and both [have closed points](../properties/has-closed-point.md), then $X \vee Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

Points of $Y \setminus \{y_0\}$ have singleton connected components, whereas the glued point lies in the nondegenerate connected copy of $X$. $\blacksquare$
