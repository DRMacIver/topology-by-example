---
name: A space that is locally $n$-Euclidean and ultraparacompact is developable
kind: implication
hypotheses:
- locally-n-euclidean
- ultraparacompact
conclusion: developable
status: lean
lean: TopologyByExample.ForbiddenTriples.T601
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T601 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is developable](../properties/developable.md).

## Proof

$X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is locally contractible](locally-euclidean-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md). It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is locally connected](locally-path-connected-implies-locally-connected.md).

It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is locally metrizable](locally-euclidean-implies-locally-metrizable.md). It follows that $X$ [is locally pseudometrizable](locally-metrizable-implies-locally-pseudometrizable.md), [is R₀](locally-pseudometrizable-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is Alexandrov](locally-connected-zero-dimensional-implies-alexandrov.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [is discrete](alexandrov-t1-implies-discrete.md).

It follows that $X$ [is metrizable](discrete-implies-metrizable.md). Thus $X$ [is developable](metrizable-implies-developable.md). $\blacksquare$

## Examples

* [The everywhere doubled line](../spaces/everywhere-doubled-line/index.md) is not developable and is locally $n$-Euclidean.
* [Arens space](../spaces/arens-space/index.md) is not developable and is ultraparacompact.
* [The one-point space](../spaces/one-point-space/index.md) is locally $n$-Euclidean and is ultraparacompact.
