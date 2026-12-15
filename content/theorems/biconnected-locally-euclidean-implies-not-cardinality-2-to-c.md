---
name: A space that is biconnected and locally Euclidean does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- biconnected
- locally-euclidean
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T822
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T822 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is locally Euclidean](../properties/locally-euclidean.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), and [is T₁](locally-hausdorff-implies-t1.md). It follows that $X$ [is totally path disconnected](t1-biconnected-implies-totally-path-disconnected.md), [is locally contractible](locally-euclidean-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md).

It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md). It follows that $X$ [is connected](biconnected-implies-connected.md) and [has at most one point](discrete-connected-implies-subsingleton.md).

By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it has cardinality less than $2^{\mathfrak c}$. Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The Erdős star over the discrete power set of the reals](../spaces/power-set-erdos-star/index.md) is biconnected and has cardinality equal to $2^{\mathfrak c}$.
* [The one-point space](../spaces/one-point-space/index.md) is biconnected and is locally Euclidean.
* [The line with $2^{\mathfrak c}$ origins](../spaces/line-power-set-many-origins/index.md) has cardinality equal to $2^{\mathfrak c}$ and is locally Euclidean.
