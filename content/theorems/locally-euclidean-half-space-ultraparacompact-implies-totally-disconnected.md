---
name: A space that is locally a Euclidean half-space and ultraparacompact is totally disconnected
kind: implication
hypotheses:
- locally-euclidean-half-space
- ultraparacompact
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T515
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T515 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is locally a Euclidean half-space](../properties/locally-euclidean-half-space.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is totally disconnected](../properties/totally-disconnected.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md). It follows that $X$ [is locally pseudometrizable](locally-metrizable-implies-locally-pseudometrizable.md), [is R₀](locally-pseudometrizable-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md). It follows that $X$ [is T₁](locally-hausdorff-implies-t1.md), [is T₀](t1-implies-t0.md), and [is totally separated](zero-dimensional-t0-implies-totally-separated.md).

Thus $X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is locally a Euclidean half-space and is not totally disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is locally a Euclidean half-space and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally disconnected and is ultraparacompact.
