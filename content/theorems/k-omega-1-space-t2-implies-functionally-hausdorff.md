---
name: A space that is a $k_{\omega,1}$-space and Hausdorff is functionally Hausdorff
kind: implication
hypotheses:
- k-omega-1-space
- t2
conclusion: functionally-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T310
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T310 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is Hausdorff](../properties/t2.md), then $X$ [is functionally Hausdorff](../properties/functionally-hausdorff.md).

## Proof

$X$ [is $k_1$-Hausdorff](t2-implies-k1-hausdorff.md), [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md). It follows that $X$ [is normal](normal-hausdorff-implies-normal.md), [is R₁](t2-implies-r1.md), and [is R₀](r1-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is sober](t2-implies-sober.md), and [is T₀](sober-implies-t0.md). Thus $X$ [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not functionally Hausdorff and is a $k_{\omega,1}$-space.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not functionally Hausdorff and is Hausdorff.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and is Hausdorff.
