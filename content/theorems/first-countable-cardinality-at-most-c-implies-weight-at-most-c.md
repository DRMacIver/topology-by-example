---
name: First-countable spaces of cardinality at most $\mathfrak{c}$ have weight at most $\mathfrak{c}$
kind: implication
hypotheses: [first-countable, cardinality-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.firstCountable_cardAtMostContinuum_weightAtMostContinuum
---
## Statement

Every [first-countable](../properties/first-countable.md) space of [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) has [weight at most $\mathfrak{c}$](../properties/weight-at-most-c.md).

## Proof

Choose a countable open neighbourhood base at each point. Together these bases form a basis for the whole space, with at most $\mathfrak{c}\cdot\aleph_0=\mathfrak{c}$ members. $\blacksquare$
