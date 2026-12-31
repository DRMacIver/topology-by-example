---
name: 'A $k_2$-Hausdorff pseudoradial space cannot contain $\beta\mathbb N$'
kind: implication
hypotheses: [k2-hausdorff, pseudoradial]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.CompactSequence.two_pseudo
lean_proof: >-
  @TopologyByExample.CompactSequence.two_pseudo X t h1 h2
---
## Statement

No [$k_2$-Hausdorff](../properties/k2-hausdorff.md)
[pseudoradial](../properties/pseudoradial.md) space
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

Take a sequence in a compact Hausdorff subspace $K$.
Compactness supplies a cluster point in $K$. The
[pseudoradial subsequence theorem](pseudoradial-cluster-subsequence.md),
with the whole space as the open set, gives a subsequence converging
in the ambient space.
Since $K$ is
[sequentially closed](k2-hausdorff-sequentially-closed-compact-subspaces.md),
this limit belongs to $K$. Thus $K$ is sequentially compact.
But [$\beta\mathbb N$ is not sequentially compact](../spaces/stone-cech-naturals/sequentially-compact.md).
$\blacksquare$
