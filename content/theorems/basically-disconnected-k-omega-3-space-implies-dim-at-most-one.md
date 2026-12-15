---
name: A space that is basically disconnected and a $k_{\omega,3}$-space has dimension at most one
kind: implication
hypotheses:
- basically-disconnected
- k-omega-3-space
conclusion: dim-at-most-one
status: lean
lean: TopologyByExample.ForbiddenTriples.T250
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T250 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [has dimension at most one](../properties/dim-at-most-one.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is T₁](t2-implies-t1.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md).

It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md), [is normal](normal-hausdorff-implies-normal.md), and [is R₁](t2-implies-r1.md). It follows that $X$ [is R₀](r1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md).

It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). Thus $X$ [has dimension at most one](zero-dimensional-lindelof-implies-dim-at-most-one.md). $\blacksquare$

## Examples

* [The coherent row fan](../spaces/coherent-fan/index.md) is basically disconnected and does not have dimension at most one.
* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is a $k_{\omega,3}$-space.
* [The Euclidean plane](../spaces/plane/index.md) does not have dimension at most one and is a $k_{\omega,3}$-space.
