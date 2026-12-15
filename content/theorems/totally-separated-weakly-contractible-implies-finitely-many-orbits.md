---
name: A space that is totally separated and weakly contractible has finitely many homeomorphism orbits
kind: implication
hypotheses:
- totally-separated
- weakly-contractible
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.ForbiddenTriples.T695
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T695 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally separated](../properties/totally-separated.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [has finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

$X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md), [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md).

Thus $X$ [has finitely many homeomorphism orbits](subsingleton-implies-finitely-many-orbits.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) does not have finitely many homeomorphism orbits and is totally separated.
* [The rigid square](../spaces/rigid-square/index.md) does not have finitely many homeomorphism orbits and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally separated and is weakly contractible.
