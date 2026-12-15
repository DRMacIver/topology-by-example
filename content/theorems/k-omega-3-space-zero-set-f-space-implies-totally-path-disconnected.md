---
name: A space that is a $k_{\omega,3}$-space and an F-space in the zero-set sense is totally path disconnected
kind: implication
hypotheses:
- k-omega-3-space
- zero-set-f-space
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T305
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T305 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is an F-space in the zero-set sense](../properties/zero-set-f-space.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is T₁](t2-implies-t1.md). It follows that $X$ [is an F-space](zero-set-f-space-implies-f-space.md), [is normal](normal-hausdorff-implies-normal.md), and [is R₁](t2-implies-r1.md).

It follows that $X$ [is R₀](r1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [has no nontrivial convergent sequence](f-space-completely-regular-t2-implies-not-has-nontrivial-convergent-sequence.md). It follows that $X$ [is sequentially discrete](not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete.md).

Thus $X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not totally path disconnected.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is an F-space in the zero-set sense.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally path disconnected and is an F-space in the zero-set sense.
