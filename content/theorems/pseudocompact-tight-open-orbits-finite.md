---
name: 'Finiteness from pseudocompactness and countable tightness on open orbits'
kind: implication
hypotheses: [pseudocompact, abelian-homeomorphism-group, open-orbits, completely-regular, countable-tightness]
conclusion: finite
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.finite_of_pseudocompact
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.finite_of_pseudocompact X t h1 h2 h3 h4 (.inr (.inl h5))"
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md)
and [pseudocompact](../properties/pseudocompact.md), with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ has [countable tightness](../properties/countable-tightness.md),
then $X$ is [finite](../properties/finite.md).

## Proof

Each orbit is clopen, hence a retract and therefore pseudocompact.
It inherits complete regularity and countable tightness. It is homogeneous,
and its homeomorphisms commute since they extend by the identity
off the orbit. Thus [evaluation at one point](abelian-homeomorphisms-separate-multiplication.md)
gives a group structure with separately continuous multiplication.

By the [countable tightness case](pseudocompact-semitopological-continuity.md)
this structure makes each orbit a topological group. Apply
[finiteness from the orbit groups](pseudocompact-open-orbit-groups-finite.md).
$\blacksquare$
