---
name: A Sierpiński join reflects rigidity to both summands
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.rigid
  - arg1.rigid
- - ~result.rigid
  - arg2.rigid
status: lean
lean: TopologyByExample.HomeoGroups.sierpinskiJoin_rigid_reflects
lean_proof: "⟨fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sierpinskiJoin_rigid_reflects (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.HomeoGroups.sierpinskiJoin_rigid_reflects (X := X) (Y := Y)).2)⟩"
---
## Statement

If $X \triangleleft Y$ is [rigid](../properties/rigid.md), then both $X$ and $Y$ are rigid.

## Proof

Every autohomeomorphism of $X$ extends by the identity on $Y$ to an autohomeomorphism of $X \triangleleft Y$, and symmetrically every autohomeomorphism of $Y$ extends by the identity on $X$. If $X \triangleleft Y$ is rigid, these extensions are the identity, and hence so are the maps extended. $\blacksquare$
