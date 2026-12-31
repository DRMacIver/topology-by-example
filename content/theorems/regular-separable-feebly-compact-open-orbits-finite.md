---
name: 'Finiteness of regular separable feebly compact spaces with open orbits and commuting homeomorphisms'
kind: implication
hypotheses: [regular, open-orbits, abelian-homeomorphism-group, feebly-compact, separable]
conclusion: finite
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.finite_of_regular
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.finite_of_regular X t h1 h2 h3 (.inr ⟨h4, h5⟩)"
---
## Statement

Every [regular](../properties/regular.md)
[separable](../properties/separable.md)
[feebly compact](../properties/feebly-compact.md) space with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Feeble compactness gives pseudocompactness, since an unbounded
continuous real function would give a sequence of nonempty open sets
on which its absolute value tends uniformly to infinity, with no
accumulation point. Each orbit is clopen and hence separable and
feebly compact. It is homogeneous, and its homeomorphisms commute
because they extend by the identity off the orbit.

By [evaluation](abelian-homeomorphisms-separate-multiplication.md)
each orbit admits a group structure with separately continuous
multiplication. The [separable feebly compact case](regular-separable-feebly-compact-semitopological.md)
makes this a topological group. Apply
[finiteness from the orbit groups](pseudocompact-open-orbit-groups-finite.md).
$\blacksquare$
