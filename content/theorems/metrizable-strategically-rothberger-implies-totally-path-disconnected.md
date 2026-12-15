---
name: A space that is metrizable and strategically Rothberger is totally path disconnected
kind: implication
hypotheses:
- metrizable
- strategically-rothberger
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T677
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T677 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is metrizable](../properties/metrizable.md) and [is strategically Rothberger](../properties/strategically-rothberger.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is perfectly normal](metrizable-implies-perfectly-normal.md), [is monotonically normal](metrizable-implies-monotonically-normal.md), and [is T₁](monotonically-normal-implies-t1.md). It follows that $X$ [has $G_\delta$ points](perfectly-normal-t1-implies-gdelta-points.md) and [is countable](strategically-rothberger-gdelta-points-implies-countable.md).

Thus $X$ [is totally path disconnected](countable-t1-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is metrizable and is strategically Rothberger.
* [The circle](../spaces/circle/index.md) is metrizable and is not totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strategically Rothberger and is not totally path disconnected.
