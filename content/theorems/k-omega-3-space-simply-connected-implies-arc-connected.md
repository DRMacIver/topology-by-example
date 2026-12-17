---
name: A space that is a $k_{\omega,3}$-space and simply connected is arc connected
kind: implication
hypotheses:
- k-omega-3-space
- simply-connected
conclusion: arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T323
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T323 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is simply connected](../properties/simply-connected.md), then $X$ [is arc connected](../properties/arc-connected.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is path connected](simply-connected-implies-path-connected.md). It follows that $X$ [is injectively path connected](hausdorff-path-connected-implies-injectively-path-connected.md).

Thus $X$ [is arc connected](injectively-path-connected-t2-implies-arc-connected.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) is not arc connected and is a $k_{\omega,3}$-space.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not arc connected and is simply connected.
* [The real line](../spaces/real-line/index.md) is a $k_{\omega,3}$-space and is simply connected.
