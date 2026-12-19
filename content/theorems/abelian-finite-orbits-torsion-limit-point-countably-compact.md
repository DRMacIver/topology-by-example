---
name: Countable compactness under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, torsion-homeomorphism-group, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.OrbitMinima.countablyCompact
---
## Statement

Every [limit point compact](../properties/limit-point-compact.md) space with an
[abelian](../properties/abelian-homeomorphism-group.md)
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [countably compact](../properties/countably-compact.md).

## Proof

By the [transposition argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md),
the set $E$ of points with a distinct topologically indistinguishable
partner is finite. Each point has a
[minimal specialisation](torsion-finite-orbits-minimal-specialisation.md)
which is either closed or in $E$, since all points in its closure
are indistinguishable.

The [closed point selection argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md)
now gives countable compactness. If a countable open cover had no
finite subcover, first cover $E$ by finitely many members. For each
$n$ one could then choose a closed point outside these members and
the first $n$ members. The chosen set would be infinite and have
no accumulation point. $\blacksquare$
