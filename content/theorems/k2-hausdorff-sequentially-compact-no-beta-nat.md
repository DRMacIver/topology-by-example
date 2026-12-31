---
name: 'A $k_2$-Hausdorff sequentially compact space cannot contain $\beta\mathbb N$'
kind: implication
hypotheses: [k2-hausdorff, sequentially-compact]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.CompactSequence.two_seqCompact
lean_proof: >-
  @TopologyByExample.CompactSequence.two_seqCompact X t h1 h2
---
## Statement

No [$k_2$-Hausdorff](../properties/k2-hausdorff.md)
[sequentially compact](../properties/sequentially-compact.md) space
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

Take a sequence in a compact Hausdorff subspace $K$.
By sequential compactness a subsequence converges in the ambient space.
Since $K$ is
[sequentially closed](k2-hausdorff-sequentially-closed-compact-subspaces.md),
this limit belongs to $K$. Thus $K$ is sequentially compact.
But [$\beta\mathbb N$ is not sequentially compact](../spaces/stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
