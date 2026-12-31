---
name: 'Rothberger strongly KC $k_1$-spaces are sequential'
kind: implication
hypotheses: [strongly-kc, k1-space, rothberger]
conclusion: sequential
status: lean
lean: TopologyByExample.OnePointTests.sequential_of_seqCompact
lean_proof: >-
  @TopologyByExample.OnePointTests.sequential_of_seqCompact X t h1 h2
  (@TopologyByExample.OnePointTests.seqCompact_rothberger X t h3)
---
## Statement

A [Rothberger](../properties/rothberger.md)
[strongly KC](../properties/strongly-kc.md)
[$k_1$-space](../properties/k1-space.md) is
[sequential](../properties/sequential.md).

## Proof

Every compact subspace is closed by strong KC and therefore Rothberger.
Hence it is
[sequentially compact](rothberger-countably-compact-imply-sequentially-compact.md).
Apply the [compact subspace test](strongly-kc-k1-sequential-compact-tests.md).
$\blacksquare$
