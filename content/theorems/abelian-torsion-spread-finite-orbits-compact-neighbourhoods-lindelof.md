---
name: Compact neighbourhoods and finitely many orbits under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread, finitely-many-orbits, weakly-locally-compact]
conclusion: lindelof
status: lean
lean: TopologyByExample.OrbitRestrictions.lindelof_compact_finite
lean_proof: "@TopologyByExample.OrbitRestrictions.lindelof_compact_finite X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be [weakly locally compact](../properties/weakly-locally-compact.md)
with [countable spread](../properties/countable-spread.md).
If its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with
[finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

Choose a compact neighbourhood at each point. Each can be covered by
finitely many members of any open cover of $X$, so the
[neighbourhood criterion](abelian-torsion-spread-relative-lindelof-neighbourhoods.md)
applies. $\blacksquare$
