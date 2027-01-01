---
name: 'The partial transversal dichotomy in strategically $k$-Menger $\sigma$-compact $k_1$-Hausdorff spaces with $G_\delta$ points'
kind: implication
hypotheses: [k1-hausdorff, sigma-compact, gdelta-points, strategically-k-menger]
conclusion: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.compact_gdelta
lean_proof: "(TopologyByExample.Alpha.Transversal.CoversConvergence.compact_gdelta (TopologyByExample.Alpha.Transversal.strategic_compact h4 (TopologyByExample.CoverGames.StrategicBounds.of_sigmaCompact h4)) h3).2"
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space
[with $G_\delta$ points](../properties/gdelta-points.md)
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

By the [compact bound in the $\sigma$-compact case](compact-bounds-strategic-sigma-compact.md),
every subset relatively compact in the cover sense lies in a compact
set. Thus the compact subspaces
[cover convergence on countable sets](transversal-game-compact-bounds.md).
The [compact subspace test for $G_\delta$ points](transversal-compact-points.md)
gives the partial dichotomy. $\blacksquare$
