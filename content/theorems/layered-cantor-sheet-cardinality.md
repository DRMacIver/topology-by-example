---
name: Cardinality of layered Cantor sheets
kind: transfer
operator: layered-cantor-sheet
clauses:
  - [~arg1.cardinality-at-most-2-to-c, result.cardinality-at-most-2-to-c]
  - [~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.cardinality-at-most-c, result.cardinality-c]
  - [~result.cardinality-c, arg1.cardinality-at-most-c]
  - [~result.cardinality-less-than-c]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.mk_le_iff
lean_proof: "⟨(TopologyByExample.Sheet.mk_le_iff (X := X) (b := true) TopologyByExample.Sheet.mk_cantor (Cardinal.cantor _).le).2, (TopologyByExample.Sheet.mk_le_iff (X := X) (b := true) TopologyByExample.Sheet.mk_cantor (Cardinal.cantor _).le).1, (TopologyByExample.Sheet.mk_eq_continuum_iff (X := X) (b := true) TopologyByExample.Sheet.mk_cantor).2, (TopologyByExample.Sheet.mk_eq_continuum_iff (X := X) (b := true) TopologyByExample.Sheet.mk_cantor).1, (TopologyByExample.Sheet.continuum_le_mk (X := X) (b := true) TopologyByExample.Sheet.mk_cantor).not_gt⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered Cantor sheet](../operators/layered-cantor-sheet.md) $\Sigma_C^{\ast}(X)$ has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ does, and it has [cardinality $\mathfrak c$](../properties/cardinality-c.md) if and only if $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md). Its [cardinality is not less than $\mathfrak c$](../properties/cardinality-less-than-c.md).

## Proof

The set $C$ has cardinality $\mathfrak c$. So the cardinality of $X\times C$ is the larger one of $|X|$ and $\mathfrak c$. $\blacksquare$
