---
name: A space that has a dispersion point and is a $k_{\omega,3}$-space is locally contractible
kind: implication
hypotheses:
- ~dispersion-free
- k-omega-3-space
conclusion: locally-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.T753
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T753 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [has a dispersion point](../properties/dispersion-free.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is locally contractible](../properties/locally-contractible.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [has a dispersion point](not-has-dispersion-point-implies-dispersion-free.md), and [is biconnected](dispersion-point-implies-biconnected.md). It follows that $X$ [has at most one point](sigma-compact-t2-normal-biconnected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is locally orderable and is locally path connected. Thus $X$ [is locally contractible](locally-orderable-locally-path-connected-implies-locally-contractible.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has a dispersion point and is a $k_{\omega,3}$-space.
* [The Erdős star](../spaces/erdos-star/index.md) has a dispersion point and is not locally contractible.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,3}$-space and is not locally contractible.
