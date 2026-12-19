---
name: Under CH spaces with unique sequential limits and Gδ points are coherent
kind: implication
hypotheses: [unique-sequential-limits, gdelta-points]
conclusion: coherent
axioms: [ch]
status: lean
lean: TopologyByExample.CompactGDelta.coherent_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). A space with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [$G_\delta$ points](../properties/gdelta-points.md) is
[coherent](../properties/coherent.md).

## Proof

Let $K$ and $L$ be compact subsets. Singletons remain $G_\delta$ in
each subspace by intersecting the open sets with that subspace.
Thus both are
[sequentially compact](ch-compact-gdelta-points-implies-sequentially-compact.md).

Given a sequence in $K\cap L$, take a subsequence converging to a
point of $K$, then a further subsequence converging to a point of
$L$. The further subsequence still converges to the first limit.
Uniqueness forces the two limits to coincide, so the common limit
belongs to $K\cap L$.

Thus $K\cap L$ is sequentially compact, hence
[countably compact](sequentially-compact-implies-countably-compact.md).
As a countably compact subspace of $K$, it is
[compact](compact-gdelta-countably-compact-subsets.md).
In particular this holds when both sets are saturated. $\blacksquare$
