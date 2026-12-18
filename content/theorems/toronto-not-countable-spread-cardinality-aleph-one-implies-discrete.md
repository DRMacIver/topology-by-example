---
name: Toronto spaces of size $\aleph_1$ with uncountable spread are discrete
kind: implication
hypotheses: [toronto, ~countable-spread, cardinality-aleph-one]
conclusion: discrete
status: lean
lean: TopologyByExample.TorontoSpace.discrete_of_uncountable_spread
cross_ids:
  pi-base: [T000843]
---
## Statement

A [Toronto](../properties/toronto.md) space of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) without
[countable spread](../properties/countable-spread.md) is
[discrete](../properties/discrete.md).

## Proof

There is an uncountable discrete subspace. Since $\aleph_1$ is the
least uncountable cardinal, the subspace has cardinality $\aleph_1$.
It is therefore homeomorphic to the whole space. $\blacksquare$
