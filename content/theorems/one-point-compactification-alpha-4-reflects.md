---
name: "One-point compactification reflects $\\alpha_{4}$"
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.alpha-4, arg1.alpha-4]
status: lean
lean: TopologyByExample.Alpha.onePoint
lean_proof: "fun h ↦ let _ := h; TopologyByExample.Alpha.onePoint"
---
## Statement

If the one-point compactification of $X$ has property $\alpha_4$, so does $X$.

## Proof

The original space is a subspace. Given a family there, the set produced
by $\alpha_4$ in the compactification lies in the union of the family,
so it belongs to the original space as a subset and converges there. $\blacksquare$
