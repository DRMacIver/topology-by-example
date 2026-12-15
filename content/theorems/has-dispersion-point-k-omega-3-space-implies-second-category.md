---
name: A space that has a dispersion point and is a $k_{\omega,3}$-space is of second category
kind: implication
hypotheses:
- has-dispersion-point
- k-omega-3-space
conclusion: second-category
status: lean
lean: TopologyByExample.ForbiddenTriples.T807
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T807 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a dispersion point](../properties/has-dispersion-point.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is of second category](../properties/second-category.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is biconnected](dispersion-point-implies-biconnected.md), and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is scattered.

It follows that $X$ [has the homeomorphism fixed-point property](t1-dispersion-implies-hfpp.md), [admits a topological group structure](subsingleton-hfpp-implies-admits-group.md), and [has an isolated point](scattered-no-isolated-implies-not-group.md). Thus $X$ [is of second category](isolated-point-implies-second-category.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has a dispersion point and is a $k_{\omega,3}$-space.
* [The one-point compactification of the rationals](../spaces/opc-rationals/index.md) has a dispersion point and is not of second category.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is not of second category.
