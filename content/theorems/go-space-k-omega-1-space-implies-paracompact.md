---
name: A space that is a GO-space and a $k_{\omega,1}$-space is paracompact
kind: implication
hypotheses:
- go-space
- k-omega-1-space
conclusion: paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T126
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T126 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is a GO-space](../properties/go-space.md) and [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md), then $X$ [is paracompact](../properties/paracompact.md).

## Proof

$X$ [is Hausdorff](go-space-implies-t2.md), [is T₁](t2-implies-t1.md), and [is $k_1$-Hausdorff](t2-implies-k1-hausdorff.md). It follows that $X$ [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is normal](normal-hausdorff-implies-normal.md).

It follows that $X$ [is pseudonormal](normal-implies-pseudonormal.md), [is regular](t1-pseudonormal-implies-regular.md), and [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md). It follows that $X$ [is σ-compact](hemicompact-implies-sigma-compact.md) and [is Lindelöf](sigma-compact-implies-lindelof.md).

Thus $X$ [is paracompact](regular-lindelof-implies-paracompact.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) is a GO-space and is a $k_{\omega,1}$-space.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is a GO-space and is not paracompact.
* [The gap grid](../spaces/gap-grid/index.md) is a $k_{\omega,1}$-space and is not paracompact.
