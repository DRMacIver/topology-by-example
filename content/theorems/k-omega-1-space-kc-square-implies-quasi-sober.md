---
name: A space that is a $k_{\omega,1}$-space and has a KC square is quasi-sober
kind: implication
hypotheses:
- k-omega-1-space
- kc-square
conclusion: quasi-sober
status: lean
lean: TopologyByExample.ForbiddenTriples.T077
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T077 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [has a KC square](../properties/kc-square.md), then $X$ [is quasi-sober](../properties/quasi-sober.md).

## Proof

$X$ [is $k_1$-Hausdorff](kc-square-implies-k1-hausdorff.md), [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md). It follows that $X$ [is Hausdorff](normal-hausdorff-implies-t2.md) and [is locally Hausdorff](t2-implies-locally-hausdorff.md).

Thus $X$ [is quasi-sober](locally-hausdorff-implies-quasi-sober.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and has a KC square.
* [The gap grid](../spaces/gap-grid/index.md) is a $k_{\omega,1}$-space and is not quasi-sober.
* [The cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md) has a KC square and is not quasi-sober.
