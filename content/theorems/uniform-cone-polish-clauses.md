---
name: Contractibility and non-rigidity of uniform-height cones
kind: transfer
operator: uniform-cone
clauses:
- - result.contractible
- - ~result.rigid
  - arg1.rigid
status: lean
lean: TopologyByExample.PolishSpaces.uniformCone_contractible
lean_proof: ⟨TopologyByExample.PolishSpaces.uniformCone_contractible, fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.uniformCone_not_rigid hX h⟩
---
## Statement

Every [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is [contractible](../properties/contractible.md), and if $C_u(X)$ is [rigid](../properties/rigid.md) then $X$ is rigid.

## Proof

Scaling the height coordinate linearly toward $0$ contracts $C_u(X)$ continuously to its apex. Any nontrivial autohomeomorphism of $X$ acts levelwise on $C_u(X)$ fixing the apex. $\blacksquare$
