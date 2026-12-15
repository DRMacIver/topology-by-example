---
name: A space that is a $k_{\omega,1}$-space and totally separated is pseudonormal
kind: implication
hypotheses:
- k-omega-1-space
- totally-separated
conclusion: pseudonormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T769
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T769 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is pseudonormal](../properties/pseudonormal.md).

## Proof

$X$ [is Hausdorff](totally-separated-implies-t2.md), [is $k_1$-Hausdorff](t2-implies-k1-hausdorff.md), and [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md). It follows that $X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md) and [is normal](normal-hausdorff-implies-normal.md).

Thus $X$ [is pseudonormal](normal-implies-pseudonormal.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is a $k_{\omega,1}$-space and is not pseudonormal.
* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,1}$-space and is totally separated.
* [The countable tightness modification of Novák’s space](../spaces/tight-novak/index.md) is not pseudonormal and is totally separated.
