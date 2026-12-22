---
name: Separable Toronto spaces of cardinality $\aleph_1$ are hereditarily separable
kind: implication
hypotheses: [toronto, cardinality-aleph-one, separable]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.TorontoCovers.hereditarilySeparable
---
## Statement

Every [separable](../properties/separable.md) [Toronto space](../properties/toronto.md)
of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) is
[hereditarily separable](../properties/hereditarily-separable.md).

## Proof

A countable subspace is its own countable dense set. An uncountable subspace
has cardinality $\aleph_1$, so it is homeomorphic to the whole space
and hence separable. $\blacksquare$
