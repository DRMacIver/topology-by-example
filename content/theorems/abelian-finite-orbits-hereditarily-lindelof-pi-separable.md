---
name: Separability with finitely many orbits and hereditary Lindelöfness
kind: implication
hypotheses: [abelian-homeomorphism-group, countable-pi-character, finitely-many-orbits, hereditarily-lindelof]
conclusion: separable
status: lean
lean: TopologyByExample.OrbitRestrictions.separable_finite
lean_proof: "@TopologyByExample.OrbitRestrictions.separable_finite X t h1 h2 h3 h4"
---
## Statement

Let $X$ be [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
with [countable π-character](../properties/countable-pi-character.md).
If its [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [separable](../properties/separable.md).

## Proof

Every open union of orbits is Lindelöf by hereditary Lindelöfness.
Apply the [separability criterion for countably many orbits](abelian-countable-orbits-invariant-opens-separable.md).
$\blacksquare$
