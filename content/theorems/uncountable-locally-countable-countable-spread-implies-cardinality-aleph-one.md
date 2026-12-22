---
name: 'Uncountable locally countable spaces of countable spread have size $\aleph_1$'
kind: implication
hypotheses: [countable-spread, locally-countable, ~countable]
conclusion: cardinality-aleph-one
status: lean
lean: TopologyByExample.CountableSpread.alephOne_of_locallyCountable
---
## Statement

Every uncountable [locally countable](../properties/locally-countable.md)
space of [countable spread](../properties/countable-spread.md) has
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).

## Proof

The [cardinality bound for locally countable spaces of countable spread](locally-countable-countable-spread-implies-cardinality-at-most-c.md)
gives $|X|\le\aleph_1$. Uncountability gives the reverse inequality.
$\blacksquare$
