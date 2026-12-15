---
name: A space that is a $k_{\omega,3}$-space and simply connected is connected by embedded arcs
kind: implication
hypotheses:
- k-omega-3-space
- simply-connected
conclusion: embedded-arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T323
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T323 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is simply connected](../properties/simply-connected.md), then $X$ [is connected by embedded arcs](../properties/embedded-arc-connected.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is path connected](simply-connected-implies-path-connected.md). It follows that $X$ [is arc connected](hausdorff-path-connected-implies-arc-connected.md).

Thus $X$ [is connected by embedded arcs](arc-connected-t2-implies-embedded-arc-connected.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) is not connected by embedded arcs and is a $k_{\omega,3}$-space.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not connected by embedded arcs and is simply connected.
* [The real line](../spaces/real-line/index.md) is a $k_{\omega,3}$-space and is simply connected.
