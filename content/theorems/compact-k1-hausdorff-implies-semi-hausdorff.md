---
name: A space that is compact and $k_1$-Hausdorff is semi-Hausdorff
kind: implication
hypotheses:
- compact
- k1-hausdorff
conclusion: semi-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T448
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T448 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is compact](../properties/compact.md) and [is $k_1$-Hausdorff](../properties/k1-hausdorff.md), then $X$ [is semi-Hausdorff](../properties/semi-hausdorff.md).

## Proof

$X$ [is a $k_{\omega,1}$-space](compact-implies-k-omega-1-space.md), [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md). It follows that $X$ [is Hausdorff](normal-hausdorff-implies-t2.md).

Thus $X$ [is semi-Hausdorff](t2-implies-semi-hausdorff.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is compact and is $k_1$-Hausdorff.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is compact and is not semi-Hausdorff.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) is $k_1$-Hausdorff and is not semi-Hausdorff.
