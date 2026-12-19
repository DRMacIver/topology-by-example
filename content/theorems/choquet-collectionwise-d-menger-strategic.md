---
name: A Menger strategy in strongly Choquet countably metacompact collectionwise Hausdorff D-spaces
kind: implication
hypotheses: [strongly-choquet, countably-metacompact, collectionwise-hausdorff, van-douwen-d-space, menger]
conclusion: strategically-menger
status: lean
lean: TopologyByExample.CoverGames.strategic_of_choquet_cwh
---
## Statement

Let $X$ be a [strongly Choquet](../properties/strongly-choquet.md)
[countably metacompact](../properties/countably-metacompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
If $X$ is [Menger](../properties/menger.md), it is
[strategically Menger](../properties/strategically-menger.md).

## Proof

Each nonempty closed set has a nonempty
[relatively open part](choquet-relative-selection-region.md) $B$
such that every open cover of $X$ has a finite subfamily whose union
has closure containing $B$, hence also containing $\overline B$.
The [compactness criterion for D-spaces](collectionwise-d-compact-finite-closures.md)
shows that $\overline B$ is compact. Thus $B$ is covered by finitely
many members of any open cover of $X$. Since $X$ is
[Lindelöf](menger-implies-lindelof.md), the
[covering strategy theorem](cover-strategies-from-relative-pieces.md)
applies. $\blacksquare$
