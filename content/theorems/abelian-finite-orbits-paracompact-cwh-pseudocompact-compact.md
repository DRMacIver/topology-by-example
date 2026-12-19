---
name: Compactness under pseudocompactness with commuting homeomorphisms and finitely many orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, finitely-many-orbits, paracompact, collectionwise-hausdorff, pseudocompact]
conclusion: compact
status: lean
lean: TopologyByExample.OrbitMinima.compact_of_pseudocompact
---
## Statement

Every [paracompact](../properties/paracompact.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[pseudocompact](../properties/pseudocompact.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is [compact](../properties/compact.md).

## Proof

By the [transposition argument](abelian-finite-orbits-submetacompact-limit-point-compact-implies-compact.md),
the set $E$ of points with a distinct topologically indistinguishable
partner is finite. Indeed, each such pair forms an entire orbit.
Deleting $E$ leaves a [$T_0$](../properties/t0.md) subspace.

The [compactness argument with finitely many exceptions](paracompact-cwh-countable-homeomorphisms-pseudocompact-compact.md)
now applies. It uses countability of the homeomorphism group only to
establish finiteness of $E$. $\blacksquare$
