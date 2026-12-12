---
name: A space of cardinality $\aleph_1$ is uncountable
kind: implication
hypotheses: [cardinality-aleph-one]
conclusion: ~countable
status: lean
lean: TopologyByExample.CardinalityAlephOne.not_countable
cross_ids:
  pi-base: [T000191]
---
## Statement

A space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
cannot be [countable](../properties/countable.md).

## Proof

Every countable set has cardinality at most $\aleph_0$, and
$\aleph_0 < \aleph_1$. $\blacksquare$
