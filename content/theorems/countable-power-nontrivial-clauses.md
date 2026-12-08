---
name: Countable powers of nontrivial spaces are crowded and not rigid
kind: transfer
operator: countable-power
clauses:
- - ~result.has-isolated-point
- - ~result.rigid
conditions:
- arg1.nontrivial
status: lean
lean: TopologyByExample.PolishSpaces.piNat_not_hasIsolatedPoint
lean_proof: ⟨TopologyByExample.PolishSpaces.piNat_not_hasIsolatedPoint, TopologyByExample.PolishSpaces.piNat_not_rigid⟩
---
## Statement

For any space $X$ with at least two points, $X^{\mathbb{N}}$ has no [isolated point](../properties/has-isolated-point.md) and is not [rigid](../properties/rigid.md).

## Proof

Every basic open set fixes only finitely many coordinates, so any point can be modified in an unconstrained coordinate; swapping coordinates $0$ and $1$ defines a nontrivial autohomeomorphism. $\blacksquare$
