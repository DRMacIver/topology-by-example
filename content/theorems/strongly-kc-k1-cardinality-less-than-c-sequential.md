---
name: 'Sequentiality of strongly KC $k_1$-spaces below the continuum'
kind: implication
hypotheses: [k1-space, strongly-kc, cardinality-less-than-c]
conclusion: sequential
status: lean
lean: TopologyByExample.StronglyKCSpace.sequential_of_lt_continuum
lean_proof: >-
  @TopologyByExample.StronglyKCSpace.sequential_of_lt_continuum X t h1 h2 h3
---
## Statement

Every [strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md)
[of size below the continuum](../properties/cardinality-less-than-c.md) is
[sequential](../properties/sequential.md).

## Proof

Every compact subspace has cardinality below the continuum and hence
is [sequentially compact](compact-cardinality-less-than-c-implies-sequentially-compact.md).
The [compact subspace test](strongly-kc-k1-sequential-compact-tests.md)
now applies. $\blacksquare$
