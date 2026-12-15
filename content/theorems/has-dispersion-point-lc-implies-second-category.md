---
name: A space that has a dispersion point and is $LC$ is of second category
kind: implication
hypotheses:
- has-dispersion-point
- lc
conclusion: second-category
status: lean
lean: TopologyByExample.ForbiddenTriples.T248
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T248 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a dispersion point](../properties/has-dispersion-point.md) and [is $LC$](../properties/lc.md), then $X$ [is of second category](../properties/second-category.md).

## Proof

Suppose instead that $X$ is not of second category. It follows that $X$ [is biconnected](dispersion-point-implies-biconnected.md), [is connected](biconnected-implies-connected.md), and [is locally path connected](lc-implies-locally-path-connected.md).

It follows that $X$ [is path connected](connected-locally-path-connected-implies-path-connected.md), [has no isolated point](isolated-point-implies-second-category.md), and [is not scattered](scattered-no-isolated-implies-not-dispersion-point.md). Every [space with at most one point](subsingleton-characterisation.md) is scattered. Since $X$ is not scattered, it has at least two points.

It follows that $X$ [is not a Baire space](baire-not-second-category-implies-subsingleton.md), [is not finite](finite-implies-baire.md), and [is T₀](biconnected-not-t0-implies-finite.md). It follows that $X$ [is sober](t0-has-dispersion-point-implies-sober.md), [is not hyperconnected](sober-hyperconnected-implies-baire.md), and [is locally connected](locally-path-connected-implies-locally-connected.md).

It follows that $X$ [is not normal](t0-normal-dispersion-point-locally-connected-implies-scattered.md) and [is not ultraconnected](ultraconnected-implies-normal.md). But $X$ [is ultraconnected](path-dispersion-not-hyperconnected-implies-ultraconnected.md), a contradiction. $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a dispersion point and is $LC$.
* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) has a dispersion point and is not of second category.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is not of second category.
