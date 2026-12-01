---
name: Countable powers of arc-connected locally arc-connected spaces are locally arc connected
kind: transfer
operator: countable-power
clauses:
- [~arg1.arc-connected, ~arg1.locally-arc-connected, result.locally-arc-connected]
status: lean
lean: TopologyByExample.locallyArcConnectedSpace_pi
lean_proof: "fun h₁ h₂ ↦ @TopologyByExample.locallyArcConnectedSpace_pi ℕ (fun _ ↦ X) (fun _ ↦ inferInstance) (fun _ ↦ h₁) (fun _ ↦ h₂)"
---
## Statement

The countable power of an [arc-connected](../properties/arc-connected.md),
[locally arc-connected](../properties/locally-arc-connected.md) space is locally arc connected.

## Proof

A basic open neighbourhood restricts only finitely many coordinates. In each
restricted coordinate choose a smaller open arc-connected neighbourhood, leaving
the other coordinates unrestricted. The resulting product is open and lies in
the original neighbourhood. For two distinct points in this product, choose a coordinate where they differ.
In each coordinate join distinct endpoints by an injective path, using a constant
path when the endpoints agree. The assembled path is continuous, and the chosen
coordinate makes it injective. These products therefore form an open
arc-connected neighbourhood basis. $\blacksquare$
