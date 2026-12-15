---
name: A space that is locally metrizable and ultraparacompact is Urysohn
kind: implication
hypotheses:
- locally-metrizable
- ultraparacompact
conclusion: urysohn
status: lean
lean: TopologyByExample.ForbiddenTriples.T157
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T157 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is locally metrizable](../properties/locally-metrizable.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is Urysohn](../properties/urysohn.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is locally pseudometrizable](locally-metrizable-implies-locally-pseudometrizable.md). It follows that $X$ [is R₀](locally-pseudometrizable-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md).

It follows that $X$ [is T₁](locally-hausdorff-implies-t1.md), [is T₀](t1-implies-t0.md), and [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md). Thus $X$ [is Urysohn](functionally-hausdorff-implies-urysohn.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is locally metrizable and is ultraparacompact.
* [The telophase space](../spaces/telophase/index.md) is locally metrizable and is not Urysohn.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is ultraparacompact and is not Urysohn.
