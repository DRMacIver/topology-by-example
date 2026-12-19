---
name: A winning Rothberger strategy on small collectionwise Hausdorff D-spaces
kind: implication
hypotheses: [collectionwise-hausdorff, van-douwen-d-space, cardinality-less-than-c, strategically-menger]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategic_one_of_small_cwh
lean_proof: "@TopologyByExample.CoverGames.strategic_one_of_small_cwh X t h1 h2 h3 h4"
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [cardinality less than the continuum](../properties/cardinality-less-than-c.md).
If $X$ is [strategically Menger](../properties/strategically-menger.md),
then it is [strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

In $X$ a closed set $S$ is
[compact](collectionwise-d-compact-finite-closures.md) whenever each
open cover has a finite subfamily whose union has closure containing
$S$. The cardinal bound supplies
[single selections on every compact set](compact-small-rothberger-selections.md).
The [criterion for a winning strategy](strategic-rothberger-compact-selections.md)
now applies. $\blacksquare$
