---
name: A Rothberger strategy in strongly Choquet countably metacompact collectionwise Hausdorff D-spaces
kind: implication
hypotheses: [strongly-choquet, countably-metacompact, collectionwise-hausdorff, van-douwen-d-space, rothberger]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategic_one_of_choquet_cwh
---
## Statement

Let $X$ be a [strongly Choquet](../properties/strongly-choquet.md)
[countably metacompact](../properties/countably-metacompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
If $X$ is [Rothberger](../properties/rothberger.md), it is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

Each nonempty closed set has a nonempty
[relatively open part](choquet-relative-selection-region.md) $B$
such that every open cover of $X$ has a member whose closure
contains $B$. Thus some point $p$ has $B$ in the closure of every
open neighbourhood. Otherwise the neighbourhoods witnessing failure
at each point would form a contrary cover.

Each point [specialises to a closed point](collectionwise-d-compact-finite-closures.md).
Choose a closed point $q\in\overline{\{p\}}$. If a point $y\in B$
specialised to a different closed point $z$, then $q,z$ would have
disjoint open neighbourhoods. These would contain $p,y$ respectively,
contrary to the choice of $p$. Therefore every $y\in B$ specialises
to $q$, so any cover member containing $q$ covers $B$.

The space is [Menger](rothberger-implies-menger.md), hence
[Lindelöf](menger-implies-lindelof.md), and the
[covering strategy theorem](cover-strategies-from-relative-pieces.md)
gives the result. $\blacksquare$
