---
name: A space that has open path components and is totally separated has finitely many homeomorphism orbits
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.ForbiddenTriples.T221
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T221 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [has finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is strongly 2-homogeneous](discrete-implies-strongly-2-homogeneous.md), [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md), and [is homogeneous](bihomogeneous-implies-homogeneous.md).

Thus $X$ [has finitely many homeomorphism orbits](homogeneous-implies-finitely-many-orbits.md). $\blacksquare$

## Examples

* [The rigid square](../spaces/rigid-square/index.md) does not have finitely many homeomorphism orbits and has open path components.
* [The first uncountable ordinal](../spaces/omega-one/index.md) does not have finitely many homeomorphism orbits and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
