---
name: '$k_1$-Hausdorff spaces with $G_\delta$ points and no nontrivial convergent sequence are anticompact'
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

Let $K$ be a compact subspace. It is compact and Hausdorff, hence regular
and [countably compact](compact-implies-countably-compact.md), and each of
its points is a $G_\delta$ in $K$. Thus $K$ is
[first countable](countably-compact-regular-gdelta-points-implies-first-countable.md).
A nontrivial convergent sequence in $K$ would be one in the whole space, so
$K$ has none. Hence $K$ is
[anticompact](first-countable-not-has-nontrivial-convergent-sequence-implies-anticompact.md),
and being compact it is finite. $\blacksquare$

Conversely, [anticompact spaces with $G_\delta$ points are $k_1$-Hausdorff](anticompact-gdelta-points-implies-k1-hausdorff.md).
