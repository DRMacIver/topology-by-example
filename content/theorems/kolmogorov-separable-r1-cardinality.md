---
name: "Counting distinguishable points in separable R₁ spaces"
kind: general
concerns: {properties: [separable, r1, cardinality-at-most-2-to-c]}
status: lean
lean: TopologyByExample.QuotientRadial.separable
---
## Statement

For a separable [$R_1$](../properties/r1.md) space $X$, the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) has cardinality
at most $2^{\mathfrak c}$.

## Proof

The quotient is [Hausdorff since $X$ is $R_1$](kolmogorov-quotient-r1.md), and the image of a
countable dense set is dense. The
[cardinality bound for separable Hausdorff spaces](separable-t2-implies-cardinality-at-most-2-to-c.md)
gives the result. $\blacksquare$
