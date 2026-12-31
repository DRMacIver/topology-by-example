---
name: 'First countability from countable $\pi$-character on Čech-complete open orbits'
kind: implication
hypotheses: [cech-complete, abelian-homeomorphism-group, open-orbits, countable-pi-character]
conclusion: first-countable
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.first_of_cech
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.first_of_cech X t h1 h2 h3 (.inl h4)"
---
## Statement

Let $X$ be [Čech complete](../properties/cech-complete.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ has [countable $\pi$-character](../properties/countable-pi-character.md),
it is [first countable](../properties/first-countable.md).

## Proof

In an open orbit, the members of a countable local $\pi$-base
contained in the orbit still form a local $\pi$-base. Each orbit
[admits a topological group structure](cech-complete-abelian-orbit-groups.md),
so countable $\pi$-character gives
[first countability there](admits-topological-group-structure-countable-pi-character-implies-first-countable.md).
The orbit is open, so its neighbourhood bases work in $X$.
$\blacksquare$
