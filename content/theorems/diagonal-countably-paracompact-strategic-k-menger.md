---
name: Hemicompactness from a winning $k$-Menger strategy and a $G_\delta$ diagonal
kind: implication
hypotheses: [countably-paracompact, gdelta-diagonal, strategically-k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.hemi_of_diagonal
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md)
space with a [$G_\delta$ diagonal](../properties/gdelta-diagonal.md)
is [hemicompact](../properties/hemicompact.md).

## Proof

The compact case is immediate. Otherwise, if an open cover has
no finite subcover, its finite unions form a $k$-cover. Repeating
this move against a winning strategy gives a countable subcover
by finite unions, hence a countable subcover of the original cover.
Thus the space is Lindelöf and hence
[paracompact](lindelof-countably-paracompact-implies-paracompact.md).

After each finite history $h$, let $K_h$ be the intersection, over all
next $k$-covers, of the closures of the unions of the responses.
By the [locally finite refinement argument](hereditarily-lindelof-countably-paracompact-strategically-k-menger-hemicompact.md),
$K_h$ is compact. Its [complement is Lindelöf](diagonal-lindelof-compact-complements.md),
so countably many next moves give the same intersection.

Retain these moves at each stage starting at the empty history.
If a compact set $C$ were contained in none of the resulting countably
many $K_h$, the first player could always force a response whose union
misses some point of $C$. No selected member would contain $C$,
contradicting the strategy. $\blacksquare$
