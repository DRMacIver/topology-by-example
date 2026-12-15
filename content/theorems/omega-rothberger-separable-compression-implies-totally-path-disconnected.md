---
name: A space that is ω-Rothberger and has a separable metrizable compression is totally path disconnected
kind: implication
hypotheses:
- omega-rothberger
- separable-compression
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T635
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T635 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is ω-Rothberger](../properties/omega-rothberger.md) and [has a separable metrizable compression](../properties/separable-compression.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is submetrizable](separable-compression-implies-submetrizable.md), [is functionally Hausdorff](submetrizable-implies-functionally-hausdorff.md), and [is Urysohn](functionally-hausdorff-implies-urysohn.md). It follows that $X$ [is Hausdorff](urysohn-implies-t2.md) and [is Rothberger](omega-rothberger-implies-rothberger.md).

Thus $X$ [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is ω-Rothberger and has a separable metrizable compression.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is ω-Rothberger and is not totally path disconnected.
* [The circle](../spaces/circle/index.md) has a separable metrizable compression and is not totally path disconnected.
