---
name: "Counting distinguishable points in sequential R₁ spaces"
kind: general
concerns: {properties: [sequential, r1, density-at-most-c, cardinality-at-most-c]}
status: lean
lean: TopologyByExample.QuotientWeight.card_of_sequential
---
## Statement

For a [sequential](../properties/sequential.md) [$R_1$](../properties/r1.md) space $X$ of [density at most $\mathfrak c$](../properties/density-at-most-c.md), the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) has cardinality
at most $\mathfrak c$.

## Proof

The quotient is [Hausdorff since $X$ is $R_1$](kolmogorov-quotient-r1.md). It is [sequential](kolmogorov-quotient-sequential.md) as a
quotient of a sequential space. A dense subset of $X$ of cardinality
at most $\mathfrak c$ maps to a dense subset of the quotient.
Apply the [sequential cardinality bound](sequential-unique-sequential-limits-density-at-most-c-implies-cardinality-at-most-c.md)
using uniqueness of limits in the quotient. $\blacksquare$
