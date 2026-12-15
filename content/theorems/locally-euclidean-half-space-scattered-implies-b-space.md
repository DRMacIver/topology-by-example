---
name: A space that is locally a Euclidean half-space and scattered is a $B$-space
kind: implication
hypotheses:
- locally-euclidean-half-space
- scattered
conclusion: b-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T631
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T631 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally a Euclidean half-space](../properties/locally-euclidean-half-space.md) and [is scattered](../properties/scattered.md), then $X$ [is a $B$-space](../properties/b-space.md).

## Proof

$X$ [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), and [is T₁](locally-hausdorff-implies-t1.md). It follows that $X$ [is totally disconnected](scattered-t1-implies-totally-disconnected.md), [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md), and [is locally contractible](locally-euclidean-half-space-implies-locally-contractible.md).

It follows that $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), [is $LC^1$](locally-simply-connected-implies-lc-one.md), and [is locally path connected](lc-one-implies-locally-path-connected.md). It follows that $X$ [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), [is locally finite](discrete-implies-locally-finite.md), and [is Alexandrov](locally-finite-implies-alexandrov.md).

Thus $X$ [is a $B$-space](alexandrov-implies-b-space.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is not a $B$-space and is locally a Euclidean half-space.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not a $B$-space and is scattered.
* [The one-point space](../spaces/one-point-space/index.md) is locally a Euclidean half-space and is scattered.
