---
name: A space that is locally $n$-Euclidean and ultraparacompact is totally disconnected
kind: implication
hypotheses:
- locally-n-euclidean
- ultraparacompact
conclusion: totally-disconnected
status: lean
lean: TopologyByExample.ForbiddenTriples.T852
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T852 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is totally disconnected](../properties/totally-disconnected.md).

## Proof

$X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md). It follows that $X$ [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), [is locally pseudometrizable](locally-metrizable-implies-locally-pseudometrizable.md), and [is R₀](locally-pseudometrizable-implies-r0.md).

It follows that $X$ [is completely regular](normal-r0-implies-completely-regular.md), [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [is T₀](t1-implies-t0.md).

It follows that $X$ [is totally separated](zero-dimensional-t0-implies-totally-separated.md). Thus $X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is locally $n$-Euclidean and is not totally disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is locally $n$-Euclidean and is ultraparacompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not totally disconnected and is ultraparacompact.
