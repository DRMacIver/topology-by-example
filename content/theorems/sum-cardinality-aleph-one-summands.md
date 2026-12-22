---
name: 'Summands of a space of cardinality $\aleph_1$'
kind: transfer
operator: sum
clauses:
  - [~result.cardinality-aleph-one, arg1.countable, arg1.cardinality-aleph-one]
  - [~result.cardinality-aleph-one, arg2.countable, arg2.cardinality-aleph-one]
status: lean
lean: TopologyByExample.CardinalBounds.alephOne_of_sum
lean_proof: ⟨fun h ↦ (TopologyByExample.CardinalBounds.alephOne_of_sum h).1, fun h ↦ (TopologyByExample.CardinalBounds.alephOne_of_sum h).2⟩
---
## Statement

If the [disjoint sum](../operators/sum.md) $X \sqcup Y$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md), then each of $X$ and $Y$ is [countable](../properties/countable.md) or has cardinality $\aleph_1$.

## Proof

Both $|X|$ and $|Y|$ are at most $|X \sqcup Y| = \aleph_1$, and a cardinal less than $\aleph_1$ is countable. $\blacksquare$
