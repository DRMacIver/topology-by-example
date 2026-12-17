---
name: A space that is a $k_{\omega,3}$-space and locally path connected is locally arc connected
kind: implication
hypotheses:
- k-omega-3-space
- locally-path-connected
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T263
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T263 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is locally path connected](../properties/locally-path-connected.md), then $X$ [is locally arc connected](../properties/locally-arc-connected.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is locally injectively path connected](hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). Thus $X$ [is locally arc connected](locally-injectively-path-connected-t2-implies-locally-arc-connected.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,3}$-space and is not locally arc connected.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is locally path connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not locally arc connected and is locally path connected.
