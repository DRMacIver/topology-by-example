---
name: A space that is semilocally contractible and totally separated has finitely many homeomorphism orbits
kind: implication
hypotheses:
- semilocally-contractible
- totally-separated
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.ForbiddenTriples.T384
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T384 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally separated](../properties/totally-separated.md), then $X$ [has finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md). It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md), [is strongly 2-homogeneous](discrete-implies-strongly-2-homogeneous.md), and [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md).

It follows that $X$ [is homogeneous](bihomogeneous-implies-homogeneous.md). Thus $X$ [has finitely many homeomorphism orbits](homogeneous-implies-finitely-many-orbits.md). $\blacksquare$

## Examples

* [The rigid square](../spaces/rigid-square/index.md) does not have finitely many homeomorphism orbits and is semilocally contractible.
* [The first uncountable ordinal](../spaces/omega-one/index.md) does not have finitely many homeomorphism orbits and is totally separated.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally separated.
