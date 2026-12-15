---
name: A space that has an abelian homeomorphism group and is strongly 2-homogeneous is locally simply connected
kind: implication
hypotheses:
- abelian-homeomorphism-group
- strongly-2-homogeneous
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T074
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T074 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md) and [is strongly 2-homogeneous](../properties/strongly-2-homogeneous.md), then $X$ [is locally simply connected](../properties/locally-simply-connected.md).

## Proof

Suppose instead that $X$ is not locally simply connected. It follows that $X$ [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md), [is homogeneous](bihomogeneous-implies-homogeneous.md), and [is uniquely homogeneous](homogeneous-abelian-homeo-implies-uniquely-homogeneous.md).

It follows that $X$ [is finite](strongly-2-homogeneous-uniquely-homogeneous-implies-finite.md), [is Alexandrov](finite-implies-alexandrov.md), and [has open homeomorphism orbits](homogeneous-implies-open-orbits.md). It follows that $X$ [has a torsion homeomorphism group](bihomogeneous-abelian-homeo-implies-torsion-homeo.md), [is R₀](open-orbits-torsion-implies-r0.md), and [is zero-dimensional](alexandrov-r0-implies-zero-dimensional.md).

It follows that $X$ [is completely regular](zero-dimensional-implies-completely-regular.md), [is an F-space](finite-implies-f-space.md), and [is Noetherian](finite-implies-noetherian.md). It follows that $X$ [satisfies the countable chain condition](noetherian-implies-ccc.md), [is extremally disconnected](completely-regular-f-space-ccc-implies-extremally-disconnected.md), and [is locally connected](noetherian-implies-locally-connected.md).

It follows that $X$ [is perfectly normal](locally-connected-zero-dimensional-implies-perfectly-normal.md), [is completely normal](perfectly-normal-implies-completely-normal.md), and [is not locally contractible](locally-contractible-implies-locally-simply-connected.md). It follows that $X$ [is not hereditarily connected](hereditarily-connected-implies-locally-contractible.md), [is not hyperconnected](hyperconnected-completely-normal-implies-hereditarily-connected.md), and [is not connected](extremally-disconnected-connected-implies-hyperconnected.md).

It follows that $X$ [is locally path connected](alexandrov-implies-locally-path-connected.md), [is not locally orderable](locally-orderable-locally-path-connected-implies-locally-contractible.md), and [is not linearly orderable](linearly-orderable-implies-locally-orderable.md). It follows that $X$ [is not discrete](discrete-implies-linearly-orderable.md).

But $X$ [is discrete](uniquely-homogeneous-not-connected-implies-discrete.md), a contradiction. $\blacksquare$

## Examples

* [The sparse diagonal grid](../spaces/sparse-gap-grid/index.md) has an abelian homeomorphism group and is not locally simply connected.
* [The empty space](../spaces/empty-space/index.md) has an abelian homeomorphism group and is strongly 2-homogeneous.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally simply connected and is strongly 2-homogeneous.
