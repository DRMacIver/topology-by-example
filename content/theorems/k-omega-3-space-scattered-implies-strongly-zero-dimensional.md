---
name: A space that is a $k_{\omega,3}$-space and scattered is strongly zero-dimensional
kind: implication
hypotheses:
- k-omega-3-space
- scattered
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T774
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T774 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is scattered](../properties/scattered.md), then $X$ [is strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is normal](normal-hausdorff-implies-normal.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is T₁](t2-implies-t1.md), and [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md).

It follows that $X$ [is σ-compact](hemicompact-implies-sigma-compact.md), [is totally disconnected](scattered-t1-implies-totally-disconnected.md), and [is zero-dimensional](normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional.md). It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md), [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md).

Thus $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is scattered.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not strongly zero-dimensional.
* [The double of Solomon’s scattered space](../spaces/double-solomon/index.md) is scattered and is not strongly zero-dimensional.
