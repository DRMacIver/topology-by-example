---
name: 'Property $\alpha_4$ passes from a disjoint sum to both summands'
kind: transfer
operator: sum
clauses:
  - [~result.alpha-4, arg1.alpha-4]
  - [~result.alpha-4, arg2.alpha-4]
status: lean
lean: TopologyByExample.Alpha.summands
lean_proof: "⟨fun h ↦ let _ := h; (TopologyByExample.Alpha.summands (Y := Y)).1, fun h ↦ let _ := h; (TopologyByExample.Alpha.summands (X := X)).2⟩"
---
## Statement

Property $\alpha_4$ passes from a disjoint sum to both summands.

## Proof

Each summand embeds as a clopen subspace. A family of convergent sets in the subspace still
converges in the ambient space. The set supplied by $\alpha_4$ lies in their union and hence in
the subspace, where it still converges and meets infinitely many members of the family. $\blacksquare$
