---
name: A space that is biconnected and a $k_{\omega,3}$-space is countable-dimensional
kind: implication
hypotheses:
- biconnected
- k-omega-3-space
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T238
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T238 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is countable-dimensional](../properties/countable-dimensional.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md). It follows that $X$ [is punctiform](biconnected-t2-implies-punctiform.md) and [is zero-dimensional](sigma-compact-regular-t1-punctiform-implies-zero-dimensional.md).

Thus $X$ [is countable-dimensional](zero-dimensional-implies-countable-dimensional.md). $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) is biconnected and is not countable-dimensional.
* [The empty space](../spaces/empty-space/index.md) is biconnected and is a $k_{\omega,3}$-space.
* [The Hilbert cube](../spaces/hilbert-cube/index.md) is not countable-dimensional and is a $k_{\omega,3}$-space.
