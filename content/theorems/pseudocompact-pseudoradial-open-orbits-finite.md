---
name: 'Finiteness from pseudocompactness and pseudoradiality on open orbits'
kind: implication
hypotheses: [pseudocompact, abelian-homeomorphism-group, open-orbits, completely-regular, pseudoradial]
conclusion: finite
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.finite_of_pseudocompact
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.finite_of_pseudocompact X t h1 h2 h3 h4 (.inr (.inr (.inr (.inr h5))))"
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md)
and [pseudocompact](../properties/pseudocompact.md), with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ is [pseudoradial](../properties/pseudoradial.md),
then $X$ is [finite](../properties/finite.md).

## Proof

An orbit $O$ is clopen and hence a retract, so it is pseudocompact.
It inherits complete regularity. It is pseudoradial as well, since
any limit in $X$ of a transfinite sequence in $O$ lies in $O$ and
is a limit there.

The homeomorphisms of $O$ commute because they extend by the identity.
Homogeneity of the orbit gives a group structure with
[separately continuous multiplication](abelian-homeomorphisms-separate-multiplication.md).
Apply the [pseudoradial case](pseudocompact-semitopological-continuity.md)
to get a topological group structure on each orbit. Then
[the whole space is finite](pseudocompact-open-orbit-groups-finite.md).
$\blacksquare$
