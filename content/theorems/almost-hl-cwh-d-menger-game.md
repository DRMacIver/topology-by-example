---
name: 'σ-compactness from the Menger game in almost hereditarily Lindelöf collectionwise Hausdorff D-spaces'
kind: implication
hypotheses: [almost-hereditarily-lindelof, collectionwise-hausdorff, van-douwen-d-space, strategically-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.AlmostLindelofGames.sigma_of_dSpace
---
## Statement

An [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [σ-compact](../properties/sigma-compact.md) if it is
[strategically Menger](../properties/strategically-menger.md).

## Proof

In the [proof for paracompact spaces](almost-hl-paracompact-menger-game.md),
at each history $s$ the closed set $K_s$ lies in the closure of the
union of finitely many members of each open cover. Thus $K_s$ is
[compact under the present hypotheses](collectionwise-d-compact-finite-closures.md).
Almost hereditary Lindelöfness gives the same countable tree of
histories, so the resulting compact sets cover $X$. $\blacksquare$
