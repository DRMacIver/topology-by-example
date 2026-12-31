---
name: 'Local metrizability for first-countable Čech-complete spaces with open orbits and commuting homeomorphisms'
kind: implication
hypotheses: [cech-complete, open-orbits, abelian-homeomorphism-group, first-countable]
conclusion: locally-metrizable
status: lean
lean: TopologyByExample.Alpha.Feathered.locally_metrizable
lean_proof: "@TopologyByExample.Alpha.Feathered.locally_metrizable X t h1 h2 h3 h4"
---
## Statement

Let $X$ be [Čech complete](../properties/cech-complete.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ is [first countable](../properties/first-countable.md), it is
[locally metrizable](../properties/locally-metrizable.md).

## Proof

Each orbit [admits a compatible topological group structure](cech-complete-abelian-orbit-groups.md).
It is first countable and Hausdorff as a subspace. Thus the
[group metrization theorem](first-countable-t0-admits-group-implies-metrizable.md)
makes it a metrizable open neighbourhood of each of its points.
$\blacksquare$
