---
name: A space that is a $k_{\omega,1}$-space and $k_1$-Hausdorff is quasi-sober
kind: implication
hypotheses:
- k-omega-1-space
- k1-hausdorff
conclusion: quasi-sober
status: lean
lean: TopologyByExample.ForbiddenTriples.T204
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T204 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is $k_1$-Hausdorff](../properties/k1-hausdorff.md), then $X$ [is quasi-sober](../properties/quasi-sober.md).

## Proof

$X$ [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md), [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is locally Hausdorff](t2-implies-locally-hausdorff.md).

Thus $X$ [is quasi-sober](locally-hausdorff-implies-quasi-sober.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and is $k_1$-Hausdorff.
* [The gap grid](../spaces/gap-grid/index.md) is a $k_{\omega,1}$-space and is not quasi-sober.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) is $k_1$-Hausdorff and is not quasi-sober.
