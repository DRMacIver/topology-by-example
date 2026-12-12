---
name: Locally compact Hausdorff spaces of cardinality at most $\mathfrak{c}$ have weight at most $\mathfrak{c}$
kind: implication
hypotheses: [weakly-locally-compact, t2, cardinality-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.weaklyLocallyCompact_t2_cardAtMostContinuum_weightAtMostContinuum
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) [Hausdorff](../properties/t2.md) space of [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

The [one-point compactification](../operators/one-point-compactification.md) is compact Hausdorff and [still has cardinality at most $\mathfrak{c}$](one-point-compactification-cardinality-at-most-c.md). It therefore [has a basis of size at most $\mathfrak{c}$](compact-t2-cardinality-at-most-c-implies-weight-at-most-c.md). Restrict this basis to the original space. $\blacksquare$
