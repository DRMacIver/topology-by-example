---
name: A space that has open homeomorphism orbits and is weakly contractible has finitely many homeomorphism orbits
kind: implication
hypotheses:
- open-orbits
- weakly-contractible
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.ForbiddenTriples.T694
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T694 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has open homeomorphism orbits](../properties/open-orbits.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is homogeneous](open-orbits-connected-implies-homogeneous.md). Thus $X$ [has finitely many homeomorphism orbits](homogeneous-implies-finitely-many-orbits.md). $\blacksquare$

## Examples

* [The Boolean incidence sum](../spaces/boolean-incidence-sum/index.md) does not have finitely many homeomorphism orbits and has open homeomorphism orbits.
* [The rigid square](../spaces/rigid-square/index.md) does not have finitely many homeomorphism orbits and is weakly contractible.
* [The real line](../spaces/real-line/index.md) has open homeomorphism orbits and is weakly contractible.
