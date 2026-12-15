---
name: A space that is a $k_{\omega,3}$-space and locally path connected is locally connected by embedded arcs
kind: implication
hypotheses:
- k-omega-3-space
- locally-path-connected
conclusion: locally-embedded-arc-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T263
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T263 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is locally path connected](../properties/locally-path-connected.md), then $X$ [is locally connected by embedded arcs](../properties/locally-embedded-arc-connected.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is locally arc connected](hausdorff-locally-path-connected-implies-locally-arc-connected.md). Thus $X$ [is locally connected by embedded arcs](locally-arc-connected-t2-implies-locally-embedded-arc-connected.md). $\blacksquare$

## Examples

* [The Cantor set](../spaces/cantor-set/index.md) is a $k_{\omega,3}$-space and is not locally connected by embedded arcs.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is locally path connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not locally connected by embedded arcs and is locally path connected.
