---
name: A space that is basically disconnected and a $k_{\omega,3}$-space is totally separated
kind: implication
hypotheses:
- basically-disconnected
- k-omega-3-space
conclusion: totally-separated
status: lean
lean: TopologyByExample.ForbiddenTriples.T057
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T057 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md), then $X$ [is totally separated](../properties/totally-separated.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is normal](normal-hausdorff-implies-normal.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is R₁](t2-implies-r1.md), [is R₀](r1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is sober](t2-implies-sober.md). It follows that $X$ [is T₀](sober-implies-t0.md).

Thus $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is a $k_{\omega,3}$-space.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is basically disconnected and is not totally separated.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not totally separated.
