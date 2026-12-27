---
name: Contractibility of path connected Toronto spaces of cardinality $\aleph_1$
kind: implication
hypotheses: [toronto, path-connected, cardinality-aleph-one]
conclusion: contractible
status: lean
lean: TopologyByExample.TorontoSpace.contractible_of_aleph_one
---
## Statement

Every [path connected](../properties/path-connected.md)
[Toronto space](../properties/toronto.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
is [contractible](../properties/contractible.md).

## Proof

The [case of failure of T₁](infinite-toronto-not-t1-implies-contractible.md)
holds at every infinite cardinality. In a T₁ space choose a path
joining distinct points. Its image cannot be countable, since
[countable T₁ spaces are totally path disconnected](countable-t1-implies-totally-path-disconnected.md).
The image therefore has cardinality $\aleph_1$, so the
[full path criterion](toronto-full-path-contraction.md) gives a
contraction. $\blacksquare$
