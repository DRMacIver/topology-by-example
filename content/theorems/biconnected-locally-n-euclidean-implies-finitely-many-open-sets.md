---
name: A space that is biconnected and locally $n$-Euclidean has finitely many open sets
kind: implication
hypotheses:
- biconnected
- locally-n-euclidean
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.ForbiddenTriples.T861
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T861 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is locally $n$-Euclidean](../properties/locally-n-euclidean.md), then $X$ [has finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

$X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), and [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md). It follows that $X$ [is T₁](locally-hausdorff-implies-t1.md), [is totally path disconnected](t1-biconnected-implies-totally-path-disconnected.md), and [is locally contractible](locally-euclidean-implies-locally-contractible.md).

It follows that $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), [is $LC^1$](locally-simply-connected-implies-lc-one.md), and [is locally path connected](lc-one-implies-locally-path-connected.md). It follows that $X$ [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), [is connected](biconnected-implies-connected.md), and [has at most one point](discrete-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has finitely many open sets. $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) is biconnected and does not have finitely many open sets.
* [The one-point space](../spaces/one-point-space/index.md) is biconnected and is locally $n$-Euclidean.
* [The circle](../spaces/circle/index.md) does not have finitely many open sets and is locally $n$-Euclidean.
