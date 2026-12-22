---
name: Lindelöfness of core compact spaces with open orbits under commuting periodic homeomorphisms
kind: implication
hypotheses: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread, open-orbits, core-compact]
conclusion: lindelof
status: lean
lean: TopologyByExample.OrbitRestrictions.lindelof_core_open
lean_proof: "@TopologyByExample.OrbitRestrictions.lindelof_core_open X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be [core compact](../properties/core-compact.md) with
[countable spread](../properties/countable-spread.md).
If its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with
[open orbits](../properties/open-orbits.md),
then $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

Choosing one representative per orbit gives a discrete subspace,
so there are only countably many orbits. Every point has a
neighbourhood way below $X$, covered by finitely many members of any
open cover of $X$. The
[neighbourhood criterion](abelian-torsion-spread-relative-lindelof-neighbourhoods.md)
applies. $\blacksquare$
