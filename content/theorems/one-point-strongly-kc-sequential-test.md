---
name: 'Sequential compactness at infinity implies sequentiality of a strongly KC $k_1$-space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.strongly-kc, ~arg1.k1-space, ~result.sequentially-compact, arg1.sequential]
status: lean
lean: TopologyByExample.OnePointTests.sequential_of_seqCompact
lean_proof: "fun h k s ↦ @TopologyByExample.OnePointTests.sequential_of_seqCompact X t h k s"
---
## Statement

Let $X$ be a [strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md). If its
[one-point compactification](../operators/one-point-compactification.md)
is [sequentially compact](../properties/sequentially-compact.md), then
$X$ is [sequential](../properties/sequential.md).

## Proof

Every compact subspace of $X$ is closed, so it is
[sequentially compact](one-point-sequentially-compact-subspace-test.md).
Apply the [sequential compactness test for strongly KC spaces](strongly-kc-k1-sequential-compact-tests.md).
$\blacksquare$
