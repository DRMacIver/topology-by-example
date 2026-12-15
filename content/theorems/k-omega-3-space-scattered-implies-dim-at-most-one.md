---
name: A space that is a $k_{\omega,3}$-space and scattered has dimension at most one
kind: implication
hypotheses:
- k-omega-3-space
- scattered
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T411
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T411 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is scattered](../properties/scattered.md), then $X$ [has dimension at most one](../properties/dim-at-most-one.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md). It follows that $X$ [is totally disconnected](scattered-t1-implies-totally-disconnected.md) and [has a countable dispersion set](totally-disconnected-implies-countable-dispersion-set.md).

Thus $X$ [has dimension at most one](sigma-compact-regular-t1-cds-implies-dim-at-most-one.md). $\blacksquare$

## Examples

* [The Euclidean plane](../spaces/plane/index.md) does not have dimension at most one and is a $k_{\omega,3}$-space.
* [The deleted Fort cube](../spaces/deleted-fort-cube/index.md) does not have dimension at most one and is scattered.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is scattered.
