---
name: "$\\alpha_{4}$ passes from a nonempty product to both factors"
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.alpha-4, arg1.alpha-4]
  - [~result.alpha-4, arg2.alpha-4]
status: lean
lean: TopologyByExample.Alpha.factors
lean_proof: "⟨fun h ↦ let _ := h; (TopologyByExample.Alpha.factors (Y := Y)).1, fun h ↦ let _ := h; (TopologyByExample.Alpha.factors (X := X)).2⟩"
---
## Statement

$\alpha_{4}$ passes from a nonempty product to both factors.

## Proof

Each factor embeds by fixing a point of the other factor. For a family
in a subspace, the set supplied by $\alpha_4$ lies in the union of that
family and thus in the subspace. Its convergence is unchanged. $\blacksquare$
