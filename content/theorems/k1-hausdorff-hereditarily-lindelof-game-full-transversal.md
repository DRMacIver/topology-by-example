---
name: 'The full transversal dichotomy in strategically $k$-Menger hereditarily Lindelöf $k_1$-Hausdorff spaces'
kind: implication
hypotheses: [k1-hausdorff, hereditarily-lindelof, strategically-k-menger]
conclusion: full-transversal-dichotomy
status: lean
lean: TopologyByExample.Alpha.Transversal.CoversConvergence.compact_network
lean_proof: "(TopologyByExample.Alpha.Transversal.CoversConvergence.compact_network (TopologyByExample.Alpha.Transversal.strategic_compact h3 (TopologyByExample.CoverGames.StrategicBounds.of_hereditarilyLindelof h3)) (.inr h1) (.inl h2)).1"
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md).

## Proof

By the [compact bound in the hereditarily Lindelöf case](compact-bounds-strategic-hereditarily-lindelof.md),
every subset relatively compact in the cover sense lies in a compact
set. Thus the compact subspaces
[cover convergence on countable sets](transversal-game-compact-bounds.md).
The [compact subspace test for hereditary Lindelöfness](transversal-compact-networks.md)
gives the full dichotomy. $\blacksquare$
