---
name: A space that is biconnected and locally Euclidean has countable $\pi$-weight
kind: implication
hypotheses:
- biconnected
- locally-euclidean
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.ForbiddenTriples.T683
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T683 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is locally Euclidean](../properties/locally-euclidean.md), then $X$ [has countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

$X$ [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), and [is T₁](locally-hausdorff-implies-t1.md). It follows that $X$ [is totally path disconnected](t1-biconnected-implies-totally-path-disconnected.md), [is locally contractible](locally-euclidean-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md).

It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md). It follows that $X$ [is connected](biconnected-implies-connected.md) and [has at most one point](discrete-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has countable $\pi$-weight. $\blacksquare$

## Examples

* [The ultrafilter bridge tree over the Tychonoff plank](../spaces/bridge-tree-plank/index.md) is biconnected and does not have countable $\pi$-weight.
* [The one-point space](../spaces/one-point-space/index.md) is biconnected and is locally Euclidean.
* [The long line](../spaces/long-line/index.md) does not have countable $\pi$-weight and is locally Euclidean.
