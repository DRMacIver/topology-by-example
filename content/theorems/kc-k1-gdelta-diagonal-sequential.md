---
name: 'KC $k_1$-spaces with a $G_\delta$ diagonal are sequential'
kind: implication
hypotheses: [kc-space, k1-space, gdelta-diagonal]
conclusion: sequential
status: lean
lean: TopologyByExample.OnePointTests.sequential_network
lean_proof: "@TopologyByExample.OnePointTests.sequential_network X t h1 h2 (.inr h3)"
---
## Statement

A [KC](../properties/kc-space.md) [$k_1$-space](../properties/k1-space.md)
with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md) is
[sequential](../properties/sequential.md).

## Proof

The space is [strongly KC](gdelta-diagonal-kc-implies-strongly-kc.md).
Each compact subspace is [sequentially compact](compact-subspace-diagonal-sequences.md).
Apply the [compact subspace test](strongly-kc-k1-sequential-compact-tests.md).
$\blacksquare$
