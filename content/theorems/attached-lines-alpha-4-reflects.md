---
name: 'Property $\alpha_4$ passes from a space with attached lines to the original space'
kind: transfer
operator: attached-lines
clauses:
  - [~result.alpha-4, arg1.alpha-4]
status: lean
lean: TopologyByExample.Alpha.lines
lean_proof: "fun h ↦ let _ := h; TopologyByExample.Alpha.lines"
---
## Statement

Property $\alpha_4$ passes from a space with attached lines to the original space.

## Proof

The [zero section](attached-lines-zero-section.md) embeds the original space. A family of
convergent sets in the subspace still converges in the ambient space. The set supplied by
$\alpha_4$ lies in their union and hence in the subspace, where it still converges and meets
infinitely many members of the family. $\blacksquare$
