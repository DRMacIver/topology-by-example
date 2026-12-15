---
name: A space that is a $k_{\omega,1}$-space and $k_1$-Hausdorff is semi-Hausdorff
kind: implication
hypotheses:
- k-omega-1-space
- k1-hausdorff
conclusion: semi-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T756
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T756 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is $k_1$-Hausdorff](../properties/k1-hausdorff.md), then $X$ [is semi-Hausdorff](../properties/semi-hausdorff.md).

## Proof

$X$ [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). Thus $X$ [is semi-Hausdorff](t2-implies-semi-hausdorff.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and is $k_1$-Hausdorff.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is a $k_{\omega,1}$-space and is not semi-Hausdorff.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) is $k_1$-Hausdorff and is not semi-Hausdorff.
