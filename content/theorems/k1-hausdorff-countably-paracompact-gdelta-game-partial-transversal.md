---
name: 'The partial transversal dichotomy in strategically $k$-Menger countably paracompact $k_1$-Hausdorff spaces with $G_\delta$ points'
kind: implication
hypotheses: [k1-hausdorff, countably-paracompact, gdelta-points, strategically-k-menger]
conclusion: partial-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.compact_gdelta
lean_proof: "(TopologyByExample.Alpha.Transversal.CoversConvergence.compact_gdelta (TopologyByExample.Alpha.Transversal.strategic_countablyParacompact h4) h3).2"
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space
[with $G_\delta$ points](../properties/gdelta-points.md)
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
satisfies the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

By [countable paracompactness and the game](transversal-compact-subspaces.md),
the compact subspaces cover convergence on countable sets.
The [compact subspace test for $G_\delta$ points](transversal-compact-points.md)
gives the partial dichotomy. $\blacksquare$
