---
name: A space that is a $k_{\omega,3}$-space and strategically Rothberger is totally path disconnected
kind: implication
hypotheses:
- k-omega-3-space
- strategically-rothberger
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T657
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T657 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is a $k_{\omega,3}$-space](../properties/k-omega-3-space.md) and [is strategically Rothberger](../properties/strategically-rothberger.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md), [is Hausdorff](normal-hausdorff-implies-t2.md), and [is Rothberger](strategically-rothberger-implies-rothberger.md). Thus $X$ [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,3}$-space and is strategically Rothberger.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,3}$-space and is not totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strategically Rothberger and is not totally path disconnected.
