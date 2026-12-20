---
name: 'Coherent pseudoradial $R_0$ spaces cannot contain $\beta\mathbb N$'
kind: implication
hypotheses: [coherent, r0, pseudoradial]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.CoherentSpace.not_containsBetaNat_of_pseudoradial
---
## Statement

No [coherent](../properties/coherent.md)
[pseudoradial](../properties/pseudoradial.md) [$R_0$](../properties/r0.md)
space [contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

Every sequence in a compact subspace has a cluster point there. By
[pseudoradiality](pseudoradial-cluster-subsequence.md) a subsequence
converges somewhere in the ambient space. Coherence and $R_0$ then
give [a subsequence converging in the compact subspace](coherent-r0-subsequence-in-compact.md).
Thus every compact subspace is sequentially compact, whereas
$\beta\mathbb N$ is [compact](../spaces/stone-cech-naturals/compact.md)
and [not sequentially compact](../spaces/stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
