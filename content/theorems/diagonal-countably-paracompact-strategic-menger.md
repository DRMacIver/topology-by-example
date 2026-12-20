---
name: A compact cover from a winning Menger strategy and a $G_\delta$ diagonal
kind: implication
hypotheses: [countably-paracompact, gdelta-diagonal, strategically-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.sigmaCompact_of_diagonal
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[strategically Menger](../properties/strategically-menger.md) space
with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Repeating an open cover against a winning strategy gives a countable
subcover. The space is therefore Lindelöf and hence
[paracompact](lindelof-countably-paracompact-implies-paracompact.md).

After each finite history $h$, intersect the closures of the unions
of the responses to all possible next covers. In the
[strategy tree argument](strategically-menger-paracompact-hereditarily-lindelof-implies-sigma-compact.md),
paracompactness makes this intersection compact. Its
[complement is Lindelöf](diagonal-lindelof-compact-complements.md),
so countably many next covers give the same intersection.

Keeping these choices from the empty history onwards gives only
countably many histories. Their compact sets cover the space, since
otherwise the first player could always choose a retained cover whose
response misses a fixed uncovered point. $\blacksquare$
