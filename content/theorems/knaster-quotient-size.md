---
name: 'Upper bounds for the size of a quotient fan'
kind: transfer
operator: knaster-quotient
clauses:
  - [~arg1.cardinality-at-most-c, result.cardinality-at-most-c]
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-c, arg1.cardinality-at-most-c]
status: lean
lean: TopologyByExample.KnasterQuotient.bound
lean_proof: "⟨TopologyByExample.KnasterQuotient.bound le_rfl, TopologyByExample.KnasterQuotient.bound (Cardinal.cantor _).le, fun h ↦ TopologyByExample.KnasterQuotient.lower.trans h, fun h ↦ TopologyByExample.KnasterQuotient.lower.trans h⟩"
---
## Statement

The [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md) has cardinality at most $\mathfrak c$ exactly when $X$
does, and the same holds with $2^{\mathfrak c}$ in place of $\mathfrak c$.

## Proof

A section gives the lower bound $|X|$, and the product gives
the upper bound $|X|\cdot\mathfrak c$ since the fan lies in the plane. $\blacksquare$
