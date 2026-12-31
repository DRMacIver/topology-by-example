---
name: 'Total countable compactness and $G_\delta$ points in $k_1$-Hausdorff spaces'
kind: implication
hypotheses: [totally-countably-compact, gdelta-points, k1-hausdorff]
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CompactSplitting.total_points
lean_proof: >-
  @TopologyByExample.CompactSplitting.total_points X t h3 h1 h2
---
## Statement

Every [totally countably compact](../properties/totally-countably-compact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space with
[$G_\delta$ points](../properties/gdelta-points.md) is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Each sequence has a subsequence in a compact set $K$. The subspace $K$
is Hausdorff and inherits $G_\delta$ points. It is therefore
[first countable](weakly-locally-compact-t2-gdelta-points-implies-first-countable.md).
A cluster point in $K$ of the subsequence has a decreasing countable
neighbourhood base, from which one extracts a convergent subsequence.
$\blacksquare$
