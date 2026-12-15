---
name: A space that is locally $n$-Euclidean and scattered is a $B$-space
kind: implication
hypotheses:
- locally-n-euclidean
- scattered
conclusion: b-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T481
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T481 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [is scattered](../properties/scattered.md), then $X$ [is a $B$-space](../properties/b-space.md).

## Proof

$X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), and [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md). It follows that $X$ [is T₁](locally-hausdorff-implies-t1.md), [is totally disconnected](scattered-t1-implies-totally-disconnected.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md).

It follows that $X$ [is locally contractible](locally-euclidean-implies-locally-contractible.md), [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), and [is $LC^1$](locally-simply-connected-implies-lc-one.md). It follows that $X$ [is locally path connected](lc-one-implies-locally-path-connected.md), [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), and [is locally finite](discrete-implies-locally-finite.md).

It follows that $X$ [is Alexandrov](locally-finite-implies-alexandrov.md). Thus $X$ [is a $B$-space](alexandrov-implies-b-space.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is not a $B$-space and is locally $n$-Euclidean.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not a $B$-space and is scattered.
* [The one-point space](../spaces/one-point-space/index.md) is locally $n$-Euclidean and is scattered.
