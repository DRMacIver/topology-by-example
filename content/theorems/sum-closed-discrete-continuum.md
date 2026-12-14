---
name: Disjoint sums and closed discrete subsets of cardinality $\mathfrak{c}$
kind: transfer
operator: sum
clauses:
  - [~arg1.closed-discrete-continuum, result.closed-discrete-continuum]
  - [~arg2.closed-discrete-continuum, result.closed-discrete-continuum]
  - [~result.closed-discrete-continuum, arg1.closed-discrete-continuum, arg2.closed-discrete-continuum]
status: lean
lean: TopologyByExample.GapTransfers.closedDiscreteContinuum_sum_iff
lean_proof: "⟨fun h ↦ TopologyByExample.GapTransfers.closedDiscreteContinuum_sum_iff.2 (.inl h), fun h ↦ TopologyByExample.GapTransfers.closedDiscreteContinuum_sum_iff.2 (.inr h), fun h ↦ TopologyByExample.GapTransfers.closedDiscreteContinuum_sum_iff.1 h⟩"
---
## Statement

The [disjoint sum](../operators/sum.md) $X \oplus Y$ [contains a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md) if and only if at least one of $X$ or $Y$ does.

## Proof

Each summand embeds as a closed subspace of $X \oplus Y$. Conversely, the trace of a closed discrete subset $S \subseteq X \oplus Y$ on each summand is closed and discrete, and if both traces have cardinality strictly less than $\mathfrak{c}$ then so does $S$. $\blacksquare$
