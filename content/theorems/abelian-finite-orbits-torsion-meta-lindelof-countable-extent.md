---
name: Lindelöfness from countable extent under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, torsion-homeomorphism-group, meta-lindelof, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.OrbitMinima.lindelof
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md) space of
[countable extent](../properties/countable-extent.md) with an
[abelian](../properties/abelian-homeomorphism-group.md)
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

By the [transposition argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md),
the set $E$ of points with a distinct topologically indistinguishable
partner is finite. Each point has a
[minimal specialisation](torsion-finite-orbits-minimal-specialisation.md)
which is either closed or in $E$. It suffices to cover the closed
points and $E$, since an open set meeting a singleton closure
contains the point.

Take a point-countable open refinement of the given open cover. By
the [maximal set argument](t0-meta-lindelof-countably-metacompact-countable-extent-implies-lindelof.md),
a maximal set of closed points meeting each member at most once is
countable. The members meeting this set are countably many and cover
all closed points. Add finitely many members covering $E$ and take the
corresponding members of the original cover. $\blacksquare$
