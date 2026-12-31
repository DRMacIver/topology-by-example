---
name: 'Coherent Rothberger $R_0$ spaces cannot contain $\beta\mathbb N$'
kind: implication
hypotheses: [coherent, r0, rothberger]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.CompactSequence.coherent_rothberger
lean_proof: >-
  @TopologyByExample.CompactSequence.coherent_rothberger X t h1 h2 h3
---
## Statement

No [coherent](../properties/coherent.md)
[$R_0$](../properties/r0.md)
[Rothberger](../properties/rothberger.md) space
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

Let $K$ be any compact subspace. For a sequence in $K$, every
subsequence clusters in $K$ and hence in the ambient space.
[Rothberger selection](rothberger-clustering-subsequences.md) gives
a subsequence converging in the ambient space. By
[coherence and $R_0$](coherent-r0-subsequence-in-compact.md), some
subsequence converges in $K$. Thus $K$ is sequentially compact, whereas
[$\beta\mathbb N$ is not](../spaces/stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
