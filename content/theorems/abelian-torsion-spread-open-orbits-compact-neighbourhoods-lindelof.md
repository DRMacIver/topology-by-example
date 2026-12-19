---
name: Compact neighbourhoods and open orbits under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread, open-orbits, weakly-locally-compact]
conclusion: lindelof
status: lean
lean: TopologyByExample.OrbitRestrictions.lindelof_compact_open
lean_proof: "@TopologyByExample.OrbitRestrictions.lindelof_compact_open X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be [weakly locally compact](../properties/weakly-locally-compact.md)
with [countable spread](../properties/countable-spread.md).
If its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with
[open orbits](../properties/open-orbits.md),
then $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

The orbits are countable in number since one point from each gives
a discrete subspace. Any open cover of $X$ has a finite subfamily
covering a given compact neighbourhood. Apply the
[neighbourhood criterion](abelian-torsion-spread-relative-lindelof-neighbourhoods.md).
$\blacksquare$
