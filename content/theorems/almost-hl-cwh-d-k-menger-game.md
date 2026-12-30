---
name: 'Hemicompactness from the $k$-Menger game in almost hereditarily Lindelöf collectionwise Hausdorff D-spaces'
kind: implication
hypotheses: [almost-hereditarily-lindelof, collectionwise-hausdorff, van-douwen-d-space, strategically-k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.AlmostLindelofGames.hemi_of_dSpace
---
## Statement

An [almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [hemicompact](../properties/hemicompact.md) if it is
[strategically $k$-Menger](../properties/strategically-k-menger.md).

## Proof

Use the [argument for paracompact spaces](almost-hl-paracompact-k-menger-game.md).
The sole use of paracompactness there is to deduce compactness of the
closed sets $K_s$ from the fact that each open cover has a finite part
whose union has closure containing $K_s$. This implication also holds
[in collectionwise Hausdorff D-spaces](collectionwise-d-compact-finite-closures.md).
The same countable tree therefore gives a cofinal sequence of compact
sets. $\blacksquare$
