---
name: 'Property $\alpha_4$ passes from a closed extension to the original space'
kind: transfer
operator: closed-extension
clauses:
  - [~result.alpha-4, arg1.alpha-4]
status: lean
lean: TopologyByExample.Alpha.closed_ext
lean_proof: "fun h ↦ let _ := h; TopologyByExample.Alpha.closed_ext"
---
## Statement

Property $\alpha_4$ passes from a closed extension to the original space.

## Proof

The original space is a closed subspace. A family of convergent sets in the subspace still
converges in the ambient space. The set supplied by $\alpha_4$ lies in their union and hence in
the subspace, where it still converges and meets infinitely many members of the family. $\blacksquare$
