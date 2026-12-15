---
name: A space that is biconnected and locally Euclidean is σ-relatively compact
kind: implication
hypotheses:
- biconnected
- locally-euclidean
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T874
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T874 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is locally Euclidean](../properties/locally-euclidean.md), then $X$ [is σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

$X$ [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), and [is T₁](locally-hausdorff-implies-t1.md). It follows that $X$ [is totally path disconnected](t1-biconnected-implies-totally-path-disconnected.md), [is locally contractible](locally-euclidean-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md).

It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md). It follows that $X$ [is connected](biconnected-implies-connected.md) and [has at most one point](discrete-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it is σ-relatively compact. $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is biconnected and is locally Euclidean.
* [The ultrafilter bridge tree over the Tychonoff plank](../spaces/bridge-tree-plank/index.md) is biconnected and is not σ-relatively compact.
* [The long line](../spaces/long-line/index.md) is locally Euclidean and is not σ-relatively compact.
