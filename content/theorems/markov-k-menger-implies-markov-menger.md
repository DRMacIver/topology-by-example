---
name: Markov $k$-Menger spaces are Markov Menger
kind: implication
hypotheses: [markov-k-menger]
conclusion: markov-menger
status: lean
lean: TopologyByExample.CoverGames.Wins.point_finite
---
## Statement

Every [Markov $k$-Menger](../properties/markov-k-menger.md) space is [Markov Menger](../properties/markov-menger.md).

## Proof

Replace each open cover by the family of all finite unions of its
members. Unless this family contains the whole space, it is a $k$-cover.
Use the given selection rule and replace each chosen union by a fixed
finite family forming it. When a finite subcover exists, select one
directly. To keep the original rule defined, feed it an arbitrary fixed
$k$-cover at such innings, if one exists. If none exists every
open cover already has a finite subcover. The response uses only the inning and the current cover. $\blacksquare$
