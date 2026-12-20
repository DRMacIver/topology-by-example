---
name: Three invariants for the countable and non-T₁ Toronto spaces
kind: general
concerns:
  properties: [toronto, countable, finite, t0, t1, has-isolated-point]
status: lean
lean: TopologyByExample.TorontoStudy.homeomorphic_iff
references:
  - {source: brian-toronto-2014, locator: "Theorem 6.1 and Corollary 6.2", note: "The two classifications"}
---
## Statement

Let $X$ and $Y$ be infinite [Toronto spaces](../properties/toronto.md)
of the same cardinality. Suppose $X$ is countable or fails T₁.
Then $X$ and $Y$ are homeomorphic if and only if they agree on
[T₀](../properties/t0.md), [T₁](../properties/t1.md) and
[having an isolated point](../properties/has-isolated-point.md).

## Proof

*Necessity.* A homeomorphism transports open sets and singletons,
so preserves all three properties.

*Sufficiency.* If $X$ fails T₀, both spaces are
[indiscrete](infinite-toronto-not-t0-implies-indiscrete.md). If $X$
is T₁, the spaces are countable and
[discrete or cofinite](countable-t1-toronto-not-discrete-implies-cofinite.md).
Only the discrete case has an isolated point. In either situation
the two spaces have the same topology up to any bijection.

Otherwise both spaces have the [upper or lower topology](toronto-order-classification.md)
of the same initial ordinal. The lower topology isolates the least
point, while the upper topology has no isolated point because the
ordinal has no largest element. Thus the orientations agree and the
order-isomorphism gives a homeomorphism. $\blacksquare$
