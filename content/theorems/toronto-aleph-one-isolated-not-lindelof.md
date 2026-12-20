---
name: Toronto spaces of cardinality $\aleph_1$ with an isolated point are not Lindelöf
kind: implication
hypotheses: [toronto, cardinality-aleph-one, has-isolated-point]
conclusion: ~lindelof
status: lean
lean: TopologyByExample.TorontoCovers.not_lindelof_aleph_one
---
## Statement

A [Toronto space](../properties/toronto.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) with an
[isolated point](../properties/has-isolated-point.md) cannot be
[Lindelöf](../properties/lindelof.md).

## Proof

The first uncountable cardinal has uncountable cofinality, since a
countable union of countable sets is countable. Thus there is an
[open cover without a countable subcover](toronto-isolated-lindelof-cofinality.md).
$\blacksquare$
