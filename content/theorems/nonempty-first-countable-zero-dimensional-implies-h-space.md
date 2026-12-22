---
name: Nonempty first-countable zero-dimensional spaces admit H-space structures
kind: implication
hypotheses: [first-countable, zero-dimensional]
conditions: [nonempty]
conclusion: h-space
status: lean
lean: TopologyByExample.QuotientImplications.admitsHSpace_of_firstCountable
---
## Statement

Every nonempty [first-countable](../properties/first-countable.md) [zero-dimensional](../properties/zero-dimensional.md) space admits an [H-space structure](../properties/h-space.md).

## Proof

Let $X_0$ be the [Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$. Like $X$, the quotient [is first countable](kolmogorov-quotient-first-countable.md) and [is zero-dimensional](kolmogorov-quotient-zero-dimensional.md).

The quotient is [T₀](kolmogorov-quotient-t0.md). In a zero-dimensional T₀ space any two distinct points are separated by a clopen set, so $X_0$ is a nonempty first-countable zero-dimensional T₁ space and [admits an H-space structure](first-countable-zero-dimensional-t1-implies-h-space.md). Finally the conclusion [passes back from $X_0$ to $X$](kolmogorov-quotient-h-space.md). $\blacksquare$
