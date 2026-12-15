---
name: A space that is locally $n$-Euclidean and ultraparacompact is completely normal
kind: implication
hypotheses:
- locally-n-euclidean
- ultraparacompact
conclusion: completely-normal
status: lean
lean: TopologyByExample.ForbiddenTriples.T865
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T865 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is completely normal](../properties/completely-normal.md).

## Proof

$X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is locally contractible](locally-euclidean-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is locally connected](locally-path-connected-implies-locally-connected.md).

It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is locally metrizable](locally-euclidean-implies-locally-metrizable.md). It follows that $X$ [is locally pseudometrizable](locally-metrizable-implies-locally-pseudometrizable.md), [is R₀](locally-pseudometrizable-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is perfectly normal](locally-connected-zero-dimensional-implies-perfectly-normal.md). Thus $X$ [is completely normal](perfectly-normal-implies-completely-normal.md). $\blacksquare$

## Examples

* [The line with two origins](../spaces/line-two-origins/index.md) is not completely normal and is locally $n$-Euclidean.
* [The Dieudonné plank on the reals](../spaces/dieudonne-plank/index.md) is not completely normal and is ultraparacompact.
* [The one-point space](../spaces/one-point-space/index.md) is locally $n$-Euclidean and is ultraparacompact.
