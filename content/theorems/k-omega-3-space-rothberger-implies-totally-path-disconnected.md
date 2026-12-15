---
name: A space that is a $k_{\omega,3}$-space and Rothberger is totally path disconnected
kind: implication
hypotheses:
- k-omega-3-space
- rothberger
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T667
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T667 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is Rothberger](../properties/rothberger.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md) and [is Hausdorff](normal-hausdorff-implies-t2.md). Thus $X$ [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is Rothberger.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is Rothberger and is not totally path disconnected.
