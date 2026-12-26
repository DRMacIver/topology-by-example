---
name: 'Compact sets in $k_1$-Hausdorff spaces with $G_\delta$ points'
kind: implication
hypotheses: [k1-hausdorff, gdelta-points, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.anticompact_of_k1Hausdorff_of_gdeltaPoints_of_no_sequence
---
## Statement

Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) and no
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

Let $K$ be a compact subspace. Being compact Hausdorff, $K$ is regular.
Each singleton in $K$ is still a $G_\delta$. Thus $K$ is
[first countable](countably-compact-regular-gdelta-points-implies-first-countable.md).
If $K$ were infinite, choose a sequence of distinct points in $K$.
Compactness gives a cluster point and a decreasing countable neighbourhood
base there gives a subsequence converging to it, a contradiction.
$\blacksquare$
