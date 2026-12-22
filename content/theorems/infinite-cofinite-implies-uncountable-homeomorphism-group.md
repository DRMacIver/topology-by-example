---
name: An infinite cofinite space has uncountably many homeomorphisms
kind: implication
hypotheses: [has-cofinite-topology, ~finite]
conclusion: ~countable-homeomorphism-group
status: lean
lean: TopologyByExample.HasCofiniteTopology.not_countable_homeomorph
---
## Statement

The [homeomorphism group](../properties/countable-homeomorphism-group.md)
of an infinite space with the [cofinite topology](../properties/has-cofinite-topology.md)
is uncountable.

## Proof

By the [cardinality formula](infinite-cofinite-homeomorphism-group-cardinality.md),
the group has strictly greater cardinality than the space itself. $\blacksquare$
