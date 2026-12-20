---
name: If $2^{\aleph_1}=\mathfrak c$, spaces of cardinality $\aleph_1$ have weight at most the continuum
kind: implication
axioms: [continuum-power-aleph-one]
hypotheses: [cardinality-aleph-one]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.CardinalityAlephOne.weight_of_power
---
## Statement

Assume [$2^{\aleph_1}=\mathfrak c$](../axioms/continuum-power-aleph-one.md).
Every space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
has [weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

The family of all open sets is a base. Its cardinality is bounded by that of
the power set, which is $2^{\aleph_1}=\mathfrak c$. $\blacksquare$
