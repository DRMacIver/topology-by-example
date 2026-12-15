---
name: A space that is a $k_{\omega,1}$-space and has a KC square is functionally Hausdorff
kind: implication
hypotheses:
- k-omega-1-space
- kc-square
conclusion: functionally-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T816
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T816 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [has a KC square](../properties/kc-square.md), then $X$ [is functionally Hausdorff](../properties/functionally-hausdorff.md).

## Proof

$X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md), [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is KC](kc-square-implies-kc.md), and [has unique sequential limits](kc-implies-unique-sequential-limits.md).

It follows that $X$ [is T₁](unique-sequential-limits-implies-t1.md), [is R₀](t1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md). It follows that $X$ [is T₀](t1-implies-t0.md).

Thus $X$ [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not functionally Hausdorff and is a $k_{\omega,1}$-space.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not functionally Hausdorff and has a KC square.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and has a KC square.
