---
name: A space that has a dispersion point and is a $k_{\omega,3}$-space is $LC^1$
kind: implication
hypotheses:
- has-dispersion-point
- k-omega-3-space
conclusion: lc-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T745
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T745 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a dispersion point](../properties/has-dispersion-point.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is $LC^1$](../properties/lc-one.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is biconnected](dispersion-point-implies-biconnected.md), and [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is locally orderable and is locally path connected.

It follows that $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md) and [is $LC$](locally-contractible-implies-lc.md). Thus $X$ [is $LC^1$](lc-implies-lc-one.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has a dispersion point and is a $k_{\omega,3}$-space.
* [The Erdős star](../spaces/erdos-star/index.md) has a dispersion point and is not $LC^1$.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,3}$-space and is not $LC^1$.
