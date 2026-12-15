---
name: A space that is a $k_{\omega,3}$-space and ultraparacompact is totally separated
kind: implication
hypotheses:
- k-omega-3-space
- ultraparacompact
conclusion: totally-separated
status: lean
lean: TopologyByExample.ForbiddenTriples.T815
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T815 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is totally separated](../properties/totally-separated.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is $k_1$-Hausdorff](k-omega-3-space-implies-k1-hausdorff.md). It follows that $X$ [is $k_2$-Hausdorff](k1-hausdorff-implies-k2-hausdorff.md), [has unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md), and [is T₁](unique-sequential-limits-implies-t1.md).

It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). It follows that $X$ [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md) and [is T₀](t1-implies-t0.md).

Thus $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not totally separated.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,3}$-space and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally separated and is ultraparacompact.
