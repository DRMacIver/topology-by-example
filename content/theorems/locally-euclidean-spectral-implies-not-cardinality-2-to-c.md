---
name: A space that is locally Euclidean and spectral does not have cardinality equal to $2^{\mathfrak c}$
kind: implication
hypotheses:
- locally-euclidean
- spectral
conclusion: ~cardinality-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T334
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T334 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is locally Euclidean](../properties/locally-euclidean.md) and [is spectral](../properties/spectral.md), then $X$ [does not have cardinality equal to $2^{\mathfrak c}$](../properties/cardinality-2-to-c.md).

## Proof

$X$ [is compact](spectral-implies-compact.md), [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), and [is first countable](locally-metrizable-implies-first-countable.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [has cardinality at most $\mathfrak{c}$](compact-first-countable-t1-implies-cardinality-at-most-c.md).

It follows that $X$ [has cardinality less than $2^{\mathfrak c}$](at-most-c-implies-less-than-2-to-c.md). Thus $X$ [does not have cardinality equal to $2^{\mathfrak c}$](cardinality-2-to-c-implies-not-cardinality-less-than-2-to-c.md). $\blacksquare$

## Examples

* [The line with $2^{\mathfrak c}$ origins](../spaces/line-power-set-many-origins/index.md) has cardinality equal to $2^{\mathfrak c}$ and is locally Euclidean.
* [The Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) has cardinality equal to $2^{\mathfrak c}$ and is spectral.
* [The one-point space](../spaces/one-point-space/index.md) is locally Euclidean and is spectral.
