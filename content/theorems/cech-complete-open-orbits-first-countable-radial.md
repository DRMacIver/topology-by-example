---
name: 'First countability on radial Čech-complete spaces with open orbits'
kind: implication
hypotheses: [cech-complete, abelian-homeomorphism-group, open-orbits, radial]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.first_of_cech
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.first_of_cech X t h1 h2 h3 (.inr (.inl h4))"
---
## Statement

Let $X$ be [Čech complete](../properties/cech-complete.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ is [radial](../properties/radial.md), it is
[first countable](../properties/first-countable.md).

## Proof

Every orbit inherits radiality, since a transfinite sequence from
a subset of the orbit converging to a point of the orbit in $X$ also
converges in the subspace. Each orbit is a [topological group of pointwise countable type](cech-complete-abelian-orbit-groups.md).
The [radial group theorem](radial-pointwise-countable-type-group-implies-first-countable.md)
gives a countable neighbourhood base at each point in its orbit,
which works in $X$ by openness.
$\blacksquare$
