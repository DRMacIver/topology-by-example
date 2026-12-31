---
name: 'Finiteness of regular countably pracompact spaces with open orbits and commuting homeomorphisms'
kind: implication
hypotheses: [regular, open-orbits, abelian-homeomorphism-group, countably-pracompact]
conclusion: finite
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.finite_of_regular
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.finite_of_regular X t h1 h2 h3 (.inl h4)"
---
## Statement

Every [regular](../properties/regular.md)
[countably pracompact](../properties/countably-pracompact.md) space
with [open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Countable pracompactness implies pseudocompactness. An unbounded
continuous real function would give a sequence in the witnessing
dense set with absolute values tending to infinity, which has no
cluster point.

Each orbit $O$ is clopen, hence a retract. It is countably pracompact
by taking the image of the witnessing dense set. Homeomorphisms
of $O$ extend by the identity off $O$, so they commute. The orbit
is homogeneous and therefore admits
[separately continuous multiplication](abelian-homeomorphisms-separate-multiplication.md).
Take the trivial covers $U_n(x)=O$ with a dense set witnessing
countable pracompactness in the
[continuity theorem for neighbourhood covers](cluster-covers-semitopological-continuity.md).
Thus each orbit is a topological group, and
[the whole space is finite](pseudocompact-open-orbit-groups-finite.md).
$\blacksquare$
