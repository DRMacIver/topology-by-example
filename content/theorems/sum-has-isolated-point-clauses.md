---
name: A disjoint sum has an isolated point iff at least one summand does
kind: transfer
operator: sum
clauses:
- - ~arg1.has-isolated-point
  - result.has-isolated-point
- - ~arg2.has-isolated-point
  - result.has-isolated-point
- - ~result.has-isolated-point
  - arg1.has-isolated-point
  - arg2.has-isolated-point
status: lean
lean: TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff
lean_proof: ⟨fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.2 (Or.inl h), fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.2 (Or.inr h), fun h ↦ TopologyByExample.PolishSpaces.sum_hasIsolatedPoint_iff.1 h⟩
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has an [isolated point](../properties/has-isolated-point.md) if and only if at least one of $X$ or $Y$ has an isolated point.

## Proof

A singleton in $X \sqcup Y$ is open if and only if it is open in the clopen summand containing it. $\blacksquare$
