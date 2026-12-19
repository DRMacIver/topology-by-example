---
name: A winning Rothberger strategy on small countably paracompact spaces
kind: implication
hypotheses: [countably-paracompact, cardinality-less-than-c, strategically-menger]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.CoverGames.strategic_one_of_small_countablyParacompact
lean_proof: "@TopologyByExample.CoverGames.strategic_one_of_small_countablyParacompact X t h1 h2 h3"
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[strategically Menger](../properties/strategically-menger.md) space
of [cardinality less than the continuum](../properties/cardinality-less-than-c.md)
is [strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

The space $X$ is [Menger](strategically-menger-implies-menger.md), hence
[Lindelöf](menger-implies-lindelof.md) and therefore
[paracompact](lindelof-countably-paracompact-implies-paracompact.md).

To apply the [criterion for a winning strategy](strategic-rothberger-compact-selections.md),
we already have [single selections on each compact set](compact-small-rothberger-selections.md).
Let $S$ be closed and suppose every open cover of $X$ has a finite
subfamily whose union has closure containing $S$. Given an open cover
of $S$ by ambient open sets, adjoin $X\setminus S$ and take a locally
finite open refinement $\mathcal V$ covering $X$. The open sets meeting
only finitely many members of $\mathcal V$ cover $X$. Choose finitely
many whose union $W$ has closure containing $S$. Each member of
$\mathcal V$ meeting $S$ meets $W$ by openness. There are only finitely
many such members, so the original cover of $S$ has a finite subcover.
This proves compactness as required. $\blacksquare$
