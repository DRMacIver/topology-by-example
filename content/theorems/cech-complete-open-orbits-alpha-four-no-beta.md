---
name: 'Excluding $\beta\mathbb N$ from Čech-complete $\alpha_4$ spaces with open orbits'
kind: implication
hypotheses: [cech-complete, abelian-homeomorphism-group, open-orbits, alpha-4]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.no_beta_of_cech
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.no_beta_of_cech X t h1 h2 h3 h4"
---
## Statement

Let $X$ be [Čech complete](../properties/cech-complete.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ has [$\alpha_4$](../properties/alpha-4.md), it
[contains no copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

Otherwise there is a point all of whose
[clopen neighbourhoods contain a copy](beta-nat-clopen-neighbourhoods.md).
In particular its orbit contains a copy. But each orbit inherits
$\alpha_4$ and is a [topological group of pointwise countable type](cech-complete-abelian-orbit-groups.md),
which [excludes such a copy](alpha-4-pointwise-countable-type-group-excludes-beta-nat.md).
$\blacksquare$
