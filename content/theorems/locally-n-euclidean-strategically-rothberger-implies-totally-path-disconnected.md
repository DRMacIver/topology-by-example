---
name: A space that is locally $n$-Euclidean and strategically Rothberger is totally path disconnected
kind: implication
hypotheses:
- locally-n-euclidean
- strategically-rothberger
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T788
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T788 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [is strategically Rothberger](../properties/strategically-rothberger.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), and [is first countable](locally-metrizable-implies-first-countable.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [has $G_\delta$ points](first-countable-t1-implies-gdelta-points.md).

It follows that $X$ [is countable](strategically-rothberger-gdelta-points-implies-countable.md). Thus $X$ [is totally path disconnected](countable-t1-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is locally $n$-Euclidean and is strategically Rothberger.
* [The circle](../spaces/circle/index.md) is locally $n$-Euclidean and is not totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strategically Rothberger and is not totally path disconnected.
