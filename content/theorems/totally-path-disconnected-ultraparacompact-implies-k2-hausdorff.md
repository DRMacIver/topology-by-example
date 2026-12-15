---
name: A space that is totally path disconnected and ultraparacompact is $k_2$-Hausdorff
kind: implication
hypotheses:
- totally-path-disconnected
- ultraparacompact
conclusion: k2-hausdorff
status: lean
lean: TopologyByExample.ForbiddenTriples.T274
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T274 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is totally path disconnected](../properties/totally-path-disconnected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is $k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is T₁](totally-path-disconnected-implies-t1.md). It follows that $X$ [is R₀](t1-implies-r0.md), [is completely regular](normal-r0-implies-completely-regular.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [is functionally Hausdorff](completely-regular-t0-implies-functionally-hausdorff.md), [is Urysohn](functionally-hausdorff-implies-urysohn.md), and [is Hausdorff](urysohn-implies-t2.md). It follows that $X$ [is $k_1$-Hausdorff](t2-implies-k1-hausdorff.md).

Thus $X$ [is $k_2$-Hausdorff](k1-hausdorff-implies-k2-hausdorff.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is not $k_2$-Hausdorff and is totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not $k_2$-Hausdorff and is ultraparacompact.
* [The space of rational numbers](../spaces/rationals/index.md) is totally path disconnected and is ultraparacompact.
