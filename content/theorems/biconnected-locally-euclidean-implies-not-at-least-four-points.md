---
name: A space that is biconnected and locally Euclidean has fewer than four points
kind: implication
hypotheses:
- biconnected
- locally-euclidean
conclusion: ~at-least-four-points
status: lean
lean: TopologyByExample.ForbiddenTriples.T216
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T216 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is locally Euclidean](../properties/locally-euclidean.md), then $X$ [has fewer than four points](../properties/at-least-four-points.md).

## Proof

$X$ [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), and [is T₁](locally-hausdorff-implies-t1.md). It follows that $X$ [is totally path disconnected](t1-biconnected-implies-totally-path-disconnected.md), [is locally contractible](locally-euclidean-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md).

It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md). It follows that $X$ [is connected](biconnected-implies-connected.md) and [has at most one point](discrete-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has fewer than four points. $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) has at least four points and is biconnected.
* [The circle](../spaces/circle/index.md) has at least four points and is locally Euclidean.
* [The one-point space](../spaces/one-point-space/index.md) is biconnected and is locally Euclidean.
