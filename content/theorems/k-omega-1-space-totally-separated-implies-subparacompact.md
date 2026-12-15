---
name: A space that is a $k_{\omega,1}$-space and totally separated is subparacompact
kind: implication
hypotheses:
- k-omega-1-space
- totally-separated
conclusion: subparacompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T527
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T527 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is subparacompact](../properties/subparacompact.md).

## Proof

$X$ [is Hausdorff](totally-separated-implies-t2.md), [is $k_1$-Hausdorff](t2-implies-k1-hausdorff.md), and [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md). It follows that $X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is normal](normal-hausdorff-implies-normal.md), and [is T₁](t2-implies-t1.md).

It follows that $X$ [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), [is σ-compact](hemicompact-implies-sigma-compact.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md). It follows that $X$ [is zero-dimensional](normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md).

Thus $X$ [is subparacompact](ultraparacompact-implies-subparacompact.md). $\blacksquare$

## Examples

* [The modified Fort space](../spaces/modified-fort/index.md) is a $k_{\omega,1}$-space and is not subparacompact.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,1}$-space and is totally separated.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not subparacompact and is totally separated.
