---
name: Toronto spaces of cardinality $\aleph_1$ are Baire
kind: implication
hypotheses: [toronto, cardinality-aleph-one]
conclusion: baire
status: lean
lean: TopologyByExample.TorontoCategory.baire_aleph_one
---
## Statement

Every [Toronto space](../properties/toronto.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) is
[Baire](../properties/baire.md).

## Proof

The successor cardinal $\aleph_1$ is regular. Hence the
[uncountable cofinality criterion](toronto-uncountable-cofinality-implies-baire.md)
applies. $\blacksquare$
