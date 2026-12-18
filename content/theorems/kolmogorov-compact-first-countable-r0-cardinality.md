---
name: "Counting distinguishable points in compact first-countable R₀ spaces"
kind: general
concerns: {properties: [compact, first-countable, r0, cardinality-at-most-c]}
status: lean
lean: TopologyByExample.QuotientWeight.card_of_compact
---
## Statement

For a compact first-countable [$R_0$](../properties/r0.md) space $X$, the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) has cardinality
at most $\mathfrak c$.

## Proof

Every open set of $X$ is saturated. The quotient is therefore compact
and first countable, and the [$R_0$ axiom makes it $T_1$](kolmogorov-quotient-r0.md).
[Gryzlov's bound](compact-first-countable-t1-implies-cardinality-at-most-c.md)
applies. $\blacksquare$
