---
name: Strategically $k$-Menger spaces are strategically Menger
kind: implication
hypotheses: [strategically-k-menger]
conclusion: strategically-menger
status: lean
lean: TopologyByExample.CoverGames.Wins.point_finite
---
## Statement

Every [Strategically $k$-Menger](../properties/strategically-k-menger.md) space is [strategically Menger](../properties/strategically-menger.md).

## Proof

Replace each open cover by the family of all finite unions of its
members. Unless this family contains the whole space, it is a $k$-cover.
Use the given selection rule and replace each chosen union by a fixed
finite family forming it. When a finite subcover exists, select one
directly. To keep the original rule defined, feed it an arbitrary fixed
$k$-cover at such innings, if one exists. If none exists every
open cover already has a finite subcover. The response uses only the current and earlier covers. $\blacksquare$
