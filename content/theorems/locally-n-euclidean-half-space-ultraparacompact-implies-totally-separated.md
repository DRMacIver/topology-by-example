---
name: A space that is locally an $n$-dimensional Euclidean half-space and ultraparacompact is totally separated
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- ultraparacompact
conclusion: totally-separated
status: lean
lean: TopologyByExample.ForbiddenTriples.T350
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T350 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is totally separated](../properties/totally-separated.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md). It follows that $X$ [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), [is locally pseudometrizable](locally-metrizable-implies-locally-pseudometrizable.md), and [is R₀](locally-pseudometrizable-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [is T₀](t1-implies-t0.md).

Thus $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is locally an $n$-dimensional Euclidean half-space and is not totally separated.
* [The one-point space](../spaces/one-point-space/index.md) is locally an $n$-dimensional Euclidean half-space and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally separated and is ultraparacompact.
