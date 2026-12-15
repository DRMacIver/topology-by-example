---
name: A space that has $G_\delta$ points and is strategically Rothberger is totally path disconnected
kind: implication
hypotheses:
- gdelta-points
- strategically-rothberger
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T686
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T686 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [has $G_\delta$ points](../properties/gdelta-points.md) and [is strategically Rothberger](../properties/strategically-rothberger.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [is countable](strategically-rothberger-gdelta-points-implies-countable.md) and [is T₁](gdelta-points-implies-t1.md). Thus $X$ [is totally path disconnected](countable-t1-implies-totally-path-disconnected.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) has $G_\delta$ points and is strategically Rothberger.
* [The circle](../spaces/circle/index.md) has $G_\delta$ points and is not totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strategically Rothberger and is not totally path disconnected.
