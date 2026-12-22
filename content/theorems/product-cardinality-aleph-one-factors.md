---
name: 'Factors of a product of cardinality $\aleph_1$'
kind: transfer
operator: product
clauses:
  - [~result.cardinality-aleph-one, arg1.empty-space-property, arg2.empty-space-property, arg1.countable, arg1.cardinality-aleph-one]
  - [~result.cardinality-aleph-one, arg1.empty-space-property, arg2.empty-space-property, arg2.countable, arg2.cardinality-aleph-one]
status: lean
lean: TopologyByExample.CardinalBounds.alephOne_of_prod
lean_proof: "⟨fun h ↦ (isEmpty_or_nonempty X).elim .inl fun hX ↦ (isEmpty_or_nonempty Y).elim (.inr ∘ .inl) fun hY ↦ .inr (.inr (@TopologyByExample.CardinalBounds.alephOne_of_prod X Y hX hY h).1), fun h ↦ (isEmpty_or_nonempty X).elim .inl fun hX ↦ (isEmpty_or_nonempty Y).elim (.inr ∘ .inl) fun hY ↦ .inr (.inr (@TopologyByExample.CardinalBounds.alephOne_of_prod X Y hX hY h).2)⟩"
---
## Statement

If $X$ and $Y$ are nonempty and the [product](../operators/product.md) $X \times Y$ has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md), then each of $X$ and $Y$ is [countable](../properties/countable.md) or
has cardinality $\aleph_1$.

## Proof

Since $X$ and $Y$ are nonempty, both $|X|$ and $|Y|$ are at most $|X \times Y| = \aleph_1$. A cardinal less than $\aleph_1$ is
countable. $\blacksquare$
