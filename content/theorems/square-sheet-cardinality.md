---
name: Cardinality of square sheets
kind: transfer
operator: square-sheet
clauses:
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~result.cardinality-c, arg1.cardinality-at-most-c]
  - [~result.cardinality-less-than-c]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.mk_le_iff
lean_proof: "⟨(TopologyByExample.Sheet.mk_le_iff (X := X) (b := false) TopologyByExample.Sheet.mk_square (Cardinal.cantor _).le).2, (TopologyByExample.Sheet.mk_le_iff (X := X) (b := false) TopologyByExample.Sheet.mk_square (Cardinal.cantor _).le).1, (TopologyByExample.Sheet.mk_eq_continuum_iff (X := X) (b := false) TopologyByExample.Sheet.mk_square).2, (TopologyByExample.Sheet.mk_eq_continuum_iff (X := X) (b := false) TopologyByExample.Sheet.mk_square).1, (TopologyByExample.Sheet.continuum_le_mk (X := X) (b := false) TopologyByExample.Sheet.mk_square).not_gt⟩"
---
## Statement

Let $X$ be a nonempty space. The [square sheet](../operators/square-sheet.md) $\Sigma_Q(X)$ has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does, and it has [cardinality $\mathfrak c$](../properties/cardinality-c.md) if and only if $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md). Its [cardinality is not less than $\mathfrak c$](../properties/cardinality-less-than-c.md).

## Proof

The set $Q$ has cardinality $\mathfrak c$. So the cardinality of $X\times Q$ is the larger one of $|X|$ and $\mathfrak c$. $\blacksquare$
