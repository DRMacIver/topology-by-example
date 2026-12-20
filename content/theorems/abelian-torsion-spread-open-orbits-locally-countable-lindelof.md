---
name: Countable neighbourhoods and open orbits under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread, open-orbits, locally-countable]
conclusion: lindelof
status: lean
lean: TopologyByExample.OrbitRestrictions.lindelof_countable_open
lean_proof: "@TopologyByExample.OrbitRestrictions.lindelof_countable_open X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be [locally countable](../properties/locally-countable.md)
with [countable spread](../properties/countable-spread.md).
If its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with
[open orbits](../properties/open-orbits.md),
then $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

One representative from each orbit gives a discrete subspace, so there
are at most countably many orbits. For a countable neighbourhood,
choose one cover member for each of its points. Thus the
[neighbourhood criterion](abelian-torsion-spread-relative-lindelof-neighbourhoods.md)
applies. $\blacksquare$
