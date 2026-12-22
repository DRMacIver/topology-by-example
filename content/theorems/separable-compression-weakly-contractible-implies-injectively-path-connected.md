---
name: A space that has a separable metrizable compression and is weakly contractible is injectively path connected
kind: implication
hypotheses:
- separable-compression
- weakly-contractible
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T484
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T484 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has a separable metrizable compression](../properties/separable-compression.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is injectively path connected](../properties/injectively-path-connected.md).

## Proof

$X$ [is submetrizable](separable-compression-implies-submetrizable.md), [is functionally Hausdorff](submetrizable-implies-functionally-hausdorff.md), and [is Urysohn](functionally-hausdorff-implies-urysohn.md). It follows that $X$ [is Hausdorff](urysohn-implies-t2.md) and [is path connected](weakly-contractible-implies-path-connected.md).

Thus $X$ [is injectively path connected](hausdorff-path-connected-implies-injectively-path-connected.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is not injectively path connected and has a separable metrizable compression.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not injectively path connected and is weakly contractible.
* [The real line](../spaces/real-line/index.md) has a separable metrizable compression and is weakly contractible.
