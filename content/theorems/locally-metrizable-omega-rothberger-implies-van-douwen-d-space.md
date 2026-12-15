---
name: A space that is locally metrizable and ω-Rothberger is a D-space in the sense of van Douwen
kind: implication
hypotheses:
- locally-metrizable
- omega-rothberger
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T477
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T477 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is locally metrizable](../properties/locally-metrizable.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

$X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [is Rothberger](omega-rothberger-implies-rothberger.md). It follows that $X$ [is Menger](rothberger-implies-menger.md).

Thus $X$ [is a D-space in the sense of van Douwen](t1-menger-implies-van-douwen-d-space.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is locally metrizable and is ω-Rothberger.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is locally metrizable and is not a D-space in the sense of van Douwen.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is ω-Rothberger and is not a D-space in the sense of van Douwen.
