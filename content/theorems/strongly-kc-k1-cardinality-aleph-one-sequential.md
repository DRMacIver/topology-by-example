---
name: 'Sequentiality of strongly KC $k_1$-spaces of size $\aleph_1$'
kind: implication
hypotheses: [k1-space, strongly-kc, cardinality-aleph-one]
conclusion: sequential
status: lean
lean: TopologyByExample.StronglyKCSpace.sequential_of_alephOne
lean_proof: >-
  @TopologyByExample.StronglyKCSpace.sequential_of_alephOne X t h1 h2 h3
---
## Statement

Every [strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md)
[of cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) is
[sequential](../properties/sequential.md).

## Proof

A compact subspace is either countable or has cardinality $\aleph_1$.
In the first case it is
[sequentially compact](compact-countable-implies-sequentially-compact.md). In the second case it is
[sequentially compact](compact-aleph-one-sequentially-compact.md) as well.
The [compact subspace test](strongly-kc-k1-sequential-compact-tests.md)
now applies. $\blacksquare$
