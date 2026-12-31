---
name: 'First countability on completely normal Čech-complete spaces with open orbits'
kind: implication
hypotheses: [cech-complete, abelian-homeomorphism-group, open-orbits, completely-normal]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.first_of_cech
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.first_of_cech X t h1 h2 h3 (.inr (.inr h4))"
---
## Statement

Let $X$ be [Čech complete](../properties/cech-complete.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ is [completely normal](../properties/completely-normal.md), it is
[first countable](../properties/first-countable.md).

## Proof

Each orbit inherits complete normality and is a
[topological group of pointwise countable type](cech-complete-abelian-orbit-groups.md).
The [completely normal group theorem](completely-normal-pointwise-countable-type-group-implies-first-countable.md)
gives first countability on each orbit. Since orbits are open,
these neighbourhood bases work in $X$.
$\blacksquare$
