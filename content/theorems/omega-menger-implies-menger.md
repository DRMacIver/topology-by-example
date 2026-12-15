---
name: $\omega$-Menger spaces are Menger
kind: implication
hypotheses: [omega-menger]
conclusion: menger
status: lean
lean: TopologyByExample.CoverGames.Wins.point_finite
---
## Statement

Every [$\omega$-Menger](../properties/omega-menger.md) space is [Menger](../properties/menger.md).

## Proof

Replace each open cover by the family of all finite unions of its
members. Unless this family contains the whole space, it is an $\omega$-cover.
Use the given selection rule and replace each chosen union by a fixed
finite family forming it. When a finite subcover exists, select one
directly. To keep the original rule defined, feed it an arbitrary fixed
$\omega$-cover at such innings, if one exists. If none exists every
open cover already has a finite subcover. $\blacksquare$
