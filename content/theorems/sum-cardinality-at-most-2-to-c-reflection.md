---
name: Bounds on cardinality for disjoint sums at $2^{\mathfrak{c}}$
kind: transfer
operator: sum
lean_universe: shared
clauses:
- - ~result.cardinality-at-most-2-to-c
  - arg1.cardinality-at-most-2-to-c
- - ~result.cardinality-at-most-2-to-c
  - arg2.cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.Factors.sum_cardTwoC
lean_proof: ⟨fun h ↦ (TopologyByExample.Factors.sum_cardTwoC h).1, fun h ↦ (TopologyByExample.Factors.sum_cardTwoC h).2⟩
---
## Statement

If the [disjoint sum](../operators/sum.md) $X\sqcup Y$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md), then both $X$ and $Y$ have cardinality at most $2^{\mathfrak{c}}$.

## Proof

Each inclusion is injective. An injection into the ambient space gives the same cardinal bound on its domain. $\blacksquare$
