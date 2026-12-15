---
name: A space that is a $k_{\omega,3}$-space and sequentially compact is core-compact
kind: implication
hypotheses:
- k-omega-3-space
- sequentially-compact
conclusion: core-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T560
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T560 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [is core-compact](../properties/core-compact.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is pseudonormal](normal-implies-pseudonormal.md), and [is regular](t1-pseudonormal-implies-regular.md).

It follows that $X$ [is a $k_{\omega,1}$-space](k-omega-3-space-implies-k-omega-1-space.md), [is hemicompact](k-omega-1-space-t1-implies-hemicompact.md), and [is σ-compact](hemicompact-implies-sigma-compact.md). It follows that $X$ [is Lindelöf](sigma-compact-implies-lindelof.md), [is countably compact](sequentially-compact-implies-countably-compact.md), and [is compact](lindelof-countably-compact-implies-compact.md).

It follows that $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md) and [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md). Thus $X$ [is core-compact](locally-compact-implies-core-compact.md). $\blacksquare$

## Examples

* [Arens space](../spaces/arens-space/index.md) is not core-compact and is a $k_{\omega,3}$-space.
* [The two-limit row fan](../spaces/multi-fan/index.md) is not core-compact and is sequentially compact.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is sequentially compact.
