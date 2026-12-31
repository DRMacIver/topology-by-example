---
name: '$\sigma$-discrete spaces with unique sequential limits are coherent'
kind: implication
hypotheses: [unique-sequential-limits, sigma-discrete]
conclusion: coherent
status: lean
lean: TopologyByExample.CompactRefinements.coherent
lean_proof: >-
  @TopologyByExample.CompactRefinements.coherent X t h1 (.inr h2)
---
## Statement

Every [$\sigma$-discrete space](../properties/sigma-discrete.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
is [coherent](../properties/coherent.md).

## Proof

Let $K,L$ be compact. For a sequence in $K\cap L$, take a subsequence
converging in $K$ and a further subsequence converging in $L$. This
is possible by the [compact subset criterion](compact-layer-limits.md).
The limits agree, so $K\cap L$ is sequentially compact and hence
compact by the same criterion. $\blacksquare$
