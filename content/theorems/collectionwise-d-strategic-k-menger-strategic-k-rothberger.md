---
name: 'Single choices in the $k$-cover game on collectionwise Hausdorff D-spaces'
kind: implication
hypotheses: [collectionwise-hausdorff, van-douwen-d-space, strategically-k-menger]
conclusion: strategically-k-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategicKRothberger_of_cwh_d
lean_proof: "@TopologyByExample.CoverGames.strategicKRothberger_of_cwh_d X t h1 h2 h3"
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
is [strategically $k$-Rothberger](../properties/strategically-k-rothberger.md).

## Proof

In such a space $X$, a closed set $S$ is
[compact](collectionwise-d-compact-finite-closures.md) whenever every
open cover of $X$ has a finite subfamily whose union has closure
containing $S$. The [criterion for single choices](k-cover-strategy-finite-closures.md)
therefore gives a winning strategy for the second player in the
$k$-Rothberger game. $\blacksquare$
