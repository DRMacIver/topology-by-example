---
name: Star-finite refinements with commuting homeomorphisms and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, paracompact, collectionwise-hausdorff, lindelof]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.OrbitMinima.stronglyParacompact
---
## Statement

Every [paracompact](../properties/paracompact.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[Lindelöf](../properties/lindelof.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [strongly paracompact](../properties/strongly-paracompact.md).

## Proof

By the [transposition argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md),
the set $E$ of points with a distinct topologically indistinguishable
partner is finite. Its complement is [$T_0$](../properties/t0.md).

Apply the [star-finite refinement argument](paracompact-cwh-countable-homeomorphisms-lindelof-star-finite.md).
It uses countability of the homeomorphism group only to obtain such
a finite set $E$. $\blacksquare$
