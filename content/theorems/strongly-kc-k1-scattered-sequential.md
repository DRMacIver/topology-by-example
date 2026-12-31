---
name: 'Scattered strongly KC $k_1$-spaces are sequential'
kind: implication
hypotheses: [k1-space, strongly-kc, scattered]
conclusion: sequential
status: lean
lean: TopologyByExample.StronglyKCSpace.sequential_of_scattered
---
## Statement

Every [scattered](../properties/scattered.md)
[strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md) is
[sequential](../properties/sequential.md).

## Proof

Each compact subspace is scattered, so it is
[sequentially compact](compact-scattered-implies-sequentially-compact.md).
The [compact subspace test](strongly-kc-k1-sequential-compact-tests.md)
now applies. $\blacksquare$
