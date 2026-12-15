---
name: A space that has a dispersion point and is a $k_{\omega,3}$-space has the fixed-point property
kind: implication
hypotheses:
- has-dispersion-point
- k-omega-3-space
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.ForbiddenTriples.T280
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T280 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has a dispersion point](../properties/has-dispersion-point.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [has the fixed-point property](../properties/fixed-point-property.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is biconnected](dispersion-point-implies-biconnected.md), and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is a CW-complex.

It follows that $X$ [is connected](biconnected-implies-connected.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is compact.

It follows that $X$ [is pseudonormal](normal-implies-pseudonormal.md), [is regular](t1-pseudonormal-implies-regular.md), and [has a countable dispersion set](dispersion-point-implies-countable-dispersion-set.md). It follows that $X$ [has dimension at most one](sigma-compact-regular-t1-cds-implies-dim-at-most-one.md), [has the homeomorphism fixed-point property](t1-dispersion-implies-hfpp.md), and [is contractible](subsingleton-hfpp-implies-contractible.md).

Thus $X$ [has the fixed-point property](cw-compact-connected-dim1-contractible-implies-fpp.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) does not have the fixed-point property and has a dispersion point.
* [The circle](../spaces/circle/index.md) does not have the fixed-point property and is a $k_{\omega,3}$-space.
* [The one-point space](../spaces/one-point-space/index.md) has a dispersion point and is a $k_{\omega,3}$-space.
