---
name: 'A $k_2$-Hausdorff Rothberger space cannot contain $\beta\mathbb N$'
kind: implication
hypotheses: [k2-hausdorff, rothberger]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.CompactSequence.two_rothberger
lean_proof: >-
  @TopologyByExample.CompactSequence.two_rothberger X t h1 h2
---
## Statement

No [$k_2$-Hausdorff](../properties/k2-hausdorff.md)
[Rothberger](../properties/rothberger.md) space
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

Take a sequence in a compact Hausdorff subspace $K$.
Every subsequence has a cluster point in $K$ by compactness.
[Rothberger selection](rothberger-clustering-subsequences.md) gives
a subsequence converging in the ambient space.
Since $K$ is
[sequentially closed](k2-hausdorff-sequentially-closed-compact-subspaces.md),
this limit belongs to $K$. Thus $K$ is sequentially compact.
But [$\beta\mathbb N$ is not sequentially compact](../spaces/stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
