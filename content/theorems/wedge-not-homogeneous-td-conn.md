---
name: Closed-point wedges mixing totally disconnected and connected nontrivial summands are not homogeneous
kind: transfer
operator: wedge
conditions:
  - arg1.nontrivial
  - arg2.nontrivial
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.totally-disconnected, ~arg2.connected, ~result.homogeneous]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_totallyDisconnected_connected
lean_proof: "fun hX hY htd hc ↦ by let := hX; let := hY; let := htd; let := hc; exact TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_totallyDisconnected_connected"
---
## Statement

If $X$ is nontrivial and [totally disconnected](../properties/totally-disconnected.md) while $Y$ is nontrivial and [connected](../properties/connected.md) and both [have closed points](../properties/has-closed-point.md), then $X \vee Y$ is not [homogeneous](../properties/homogeneous.md).

## Proof

The connected component of a point in $X \setminus \{x_0\}$ is a singleton, whereas the connected component of the glued point contains $Y$. $\blacksquare$
