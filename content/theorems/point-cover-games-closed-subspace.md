---
name: Open-cover selection on closed subspaces
kind: general
concerns:
  properties: [menger, rothberger, strategically-menger, strategically-rothberger, markov-menger, markov-rothberger]
status: lean
lean: TopologyByExample.CoverGames.Wins.closed_subspace
---
## Statement

Closed subspaces of [Menger](../properties/menger.md) spaces are
Menger. The same holds for the [Rothberger property](../properties/rothberger.md).

It also holds for winning strategies in the
[Menger](../properties/strategically-menger.md) and
[Rothberger](../properties/strategically-rothberger.md) games.
If the second player needs only the turn number and the two latest
covers, or the turn number and the current cover alone, the same
restriction can be kept on the closed subspace.

## Proof

Let $D$ be closed in $X$. Replace each member $U$ of an open cover of
$D$ by
$$
X\setminus(D\setminus U).
$$
This set is open in $X$ because $D\setminus U$ is closed in $D$ and
hence in $X$. The new family covers $X$ since every member contains
$X\setminus D$ and the family is nonempty.

Make the selections in $X$ and intersect the chosen sets with $D$.
This recovers members of the original covers, preserves the restriction
to single or finite choices and covers $D$. Each turn is translated
separately, so a strategy needs no extra information. $\blacksquare$
