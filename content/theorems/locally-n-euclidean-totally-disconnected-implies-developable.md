---
name: A space that is locally $n$-Euclidean and totally disconnected is developable
kind: implication
hypotheses:
- locally-n-euclidean
- totally-disconnected
conclusion: developable
status: lean
lean: TopologyByExample.ForbiddenTriples.T446
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T446 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is developable](../properties/developable.md).

## Proof

$X$ [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), and [is locally contractible](locally-euclidean-implies-locally-contractible.md). It follows that $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), [is $LC^1$](locally-simply-connected-implies-lc-one.md), and [is locally path connected](lc-one-implies-locally-path-connected.md).

It follows that $X$ [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md) and [is metrizable](discrete-implies-metrizable.md). Thus $X$ [is developable](metrizable-implies-developable.md). $\blacksquare$

## Examples

* [The everywhere doubled line](../spaces/everywhere-doubled-line/index.md) is not developable and is locally $n$-Euclidean.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not developable and is totally disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is locally $n$-Euclidean and is totally disconnected.
