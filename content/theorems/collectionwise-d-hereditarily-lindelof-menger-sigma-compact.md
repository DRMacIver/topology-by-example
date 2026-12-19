---
name: $\sigma$-compactness from the Menger game in hereditarily Lindelöf collectionwise Hausdorff D-spaces
kind: implication
hypotheses: [collectionwise-hausdorff, van-douwen-d-space, hereditarily-lindelof, strategically-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.sigmaCompact_of_cwh_hL_menger
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
If $X$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
and [strategically Menger](../properties/strategically-menger.md),
then it is [$\sigma$-compact](../properties/sigma-compact.md).

## Proof

Fix a winning strategy for the second player. After a finite history
$h$ following the strategy, let $K_h$ be the intersection over all
legal next moves of the closures of the unions of the replies.

Given an open cover with no finite subcover, the finite unions of
its members form a legal move. The reply uses only
finitely many original members, and the closure of their union contains
$K_h$. This covering property is automatic for covers with finite
subcovers. The [compactness criterion](collectionwise-d-compact-finite-closures.md)
therefore makes $K_h$ compact.

Since $X\setminus K_h$ is Lindelöf, countably many moves give the
same intersection, by taking complements. Keep these moves at each
history starting from the empty history. There are only countably
many retained histories. If a point lay in none of their $K_h$,
at each stage a retained move would have a reply missing it.
Following these moves would contradict victory. Hence the sets $K_h$
cover the space. $\blacksquare$
