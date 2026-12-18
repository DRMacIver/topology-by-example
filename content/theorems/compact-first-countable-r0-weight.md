---
name: "Weight of compact first-countable R₀ spaces"
kind: implication
hypotheses: [compact, first-countable, r0]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.QuotientWeight.weight_of_compact
---
## Statement

A compact first-countable [$R_0$](../properties/r0.md) space has
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Its [Kolmogorov quotient](kolmogorov-compact-first-countable-r0-cardinality.md)
has at most $\mathfrak c$ points. The projection is open, so the
quotient is [first countable](kolmogorov-quotient-first-countable.md). Take a countable local base at each
point of the quotient. Their union is a [base of size at most
$\mathfrak c$](first-countable-cardinality-at-most-c-implies-weight-at-most-c.md). Its preimages form a base for the original space,
since every open set is saturated. $\blacksquare$
