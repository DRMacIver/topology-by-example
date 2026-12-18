---
name: A space that is $LC$ and has a separable metrizable compression is locally injectively path connected
kind: implication
hypotheses:
- lc
- separable-compression
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T320
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T320 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [has a separable metrizable compression](../properties/separable-compression.md), then $X$ [is locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

$X$ [is submetrizable](separable-compression-implies-submetrizable.md), [is functionally Hausdorff](submetrizable-implies-functionally-hausdorff.md), and [is Urysohn](functionally-hausdorff-implies-urysohn.md). It follows that $X$ [is Hausdorff](urysohn-implies-t2.md) and [is locally path connected](lc-implies-locally-path-connected.md).

Thus $X$ [is locally injectively path connected](hausdorff-locally-path-connected-implies-locally-injectively-path-connected.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is $LC$ and is not locally injectively path connected.
* [The circle](../spaces/circle/index.md) is $LC$ and has a separable metrizable compression.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally injectively path connected and has a separable metrizable compression.
