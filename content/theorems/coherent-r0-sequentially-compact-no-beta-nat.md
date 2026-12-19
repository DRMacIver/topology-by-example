---
name: 'Coherent sequentially compact $R_0$ spaces cannot contain $\beta\mathbb N$'
kind: implication
hypotheses: [coherent, r0, sequentially-compact]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.CoherentSpace.not_containsBetaNat_of_seqCompactSpace
---
## Statement

No [coherent](../properties/coherent.md)
[sequentially compact](../properties/sequentially-compact.md) [$R_0$](../properties/r0.md)
space [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

Every sequence in a compact subspace has a subsequence converging in
the ambient space. Coherence and $R_0$ give
[a subsequence converging in the subspace](coherent-r0-subsequence-in-compact.md).
Thus every compact subspace is sequentially compact.
But $\beta\mathbb N$ is [compact](../spaces/stone-cech-naturals/compact.md)
and [not sequentially compact](../spaces/stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
