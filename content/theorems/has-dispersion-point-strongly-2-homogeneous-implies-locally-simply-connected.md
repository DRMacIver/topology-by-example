---
name: A space that has a dispersion point and is strongly 2-homogeneous is locally simply connected
kind: implication
hypotheses:
- has-dispersion-point
- strongly-2-homogeneous
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T735
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T735 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has a dispersion point](../properties/has-dispersion-point.md) and [is strongly 2-homogeneous](../properties/strongly-2-homogeneous.md), then $X$ [is locally simply connected](../properties/locally-simply-connected.md).

## Proof

Suppose instead that $X$ is not locally simply connected. It follows that $X$ [is bihomogeneous](strongly-2-homogeneous-implies-bihomogeneous.md), [is homogeneous](bihomogeneous-implies-homogeneous.md), and [is not locally contractible](locally-contractible-implies-locally-simply-connected.md).

It follows that $X$ [is not hereditarily connected](hereditarily-connected-implies-locally-contractible.md). Every [space with at most one point](subsingleton-characterisation.md) is hereditarily connected. Since $X$ is not hereditarily connected, it has at least two points.

It follows that $X$ [is not T₁](homogeneous-has-dispersion-point-t1-implies-subsingleton.md), [is not T₀](t0-bihomogeneous-implies-t1.md), and [is indiscrete](dispersion-point-not-t0-implies-indiscrete.md). It follows that $X$ [is biconnected](dispersion-point-implies-biconnected.md), [is completely normal](biconnected-not-t0-implies-completely-normal.md), and [is not hyperconnected](hyperconnected-completely-normal-implies-hereditarily-connected.md).

But $X$ [is hyperconnected](indiscrete-implies-hyperconnected.md), a contradiction. $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) has a dispersion point and is not locally simply connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a dispersion point and is strongly 2-homogeneous.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally simply connected and is strongly 2-homogeneous.
