---
name: A space that is a $k_{\omega,3}$-space and totally separated is finite-dimensional
kind: implication
hypotheses:
- k-omega-3-space
- totally-separated
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T398
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T398 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is finite-dimensional](../properties/finite-dimensional.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is Hausdorff](totally-separated-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), [is σ-compact](hemicompact-implies-sigma-compact.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md). It follows that $X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md), [has a countable dispersion set](totally-disconnected-implies-countable-dispersion-set.md), and [has dimension at most one](sigma-compact-regular-t1-cds-implies-dim-at-most-one.md).

Thus $X$ [is finite-dimensional](dim-at-most-one-implies-finite-dimensional.md). $\blacksquare$

## Examples

* [The Hilbert cube](../spaces/hilbert-cube/index.md) is not finite-dimensional and is a $k_{\omega,3}$-space.
* [The Rubin-Schori-Walsh space](../spaces/rsw-space/index.md) is not finite-dimensional and is totally separated.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,3}$-space and is totally separated.
