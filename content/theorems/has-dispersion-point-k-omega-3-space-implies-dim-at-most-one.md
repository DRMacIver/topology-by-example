---
name: A space that has a dispersion point and is a $k_{\omega,3}$-space has dimension at most one
kind: implication
hypotheses:
- has-dispersion-point
- k-omega-3-space
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T114
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T114 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has a dispersion point](../properties/has-dispersion-point.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [has dimension at most one](../properties/dim-at-most-one.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md). It follows that $X$ [has a countable dispersion set](dispersion-point-implies-countable-dispersion-set.md).

Thus $X$ [has dimension at most one](sigma-compact-regular-t1-cds-implies-dim-at-most-one.md). $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) does not have dimension at most one and has a dispersion point.
* [The Euclidean plane](../spaces/plane/index.md) does not have dimension at most one and is a $k_{\omega,3}$-space.
* [The one-point space](../spaces/one-point-space/index.md) has a dispersion point and is a $k_{\omega,3}$-space.
