---
name: "Counting distinguishable points in compact radial R₁ spaces"
kind: general
concerns: {properties: [compact, radial, r1, countable-chain-condition, cardinality-at-most-c]}
status: lean
lean: TopologyByExample.QuotientRadial.compact_radial_ccc
---
## Statement

For a compact radial $R_1$ space $X$ satisfying the countable chain condition, the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) has cardinality
at most $\mathfrak c$.

## Proof

The quotient is compact Hausdorff. Pulling back disjoint open sets
shows that the countable chain condition passes to the quotient.
The projection is closed, so a closure point lifts to a point of
the closure of the full preimage. Projecting a transfinite sequence
converging to the chosen point proves radiality. Apply the
[compact radial bound](compact-t2-radial-ccc-implies-cardinality-at-most-c.md). $\blacksquare$
