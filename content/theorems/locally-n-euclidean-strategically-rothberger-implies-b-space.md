---
name: A space that is locally $n$-Euclidean and strategically Rothberger is a $B$-space
kind: implication
hypotheses:
- locally-n-euclidean
- strategically-rothberger
conclusion: b-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T163
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T163 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [is strategically Rothberger](../properties/strategically-rothberger.md), then $X$ [is a $B$-space](../properties/b-space.md).

## Proof

$X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), and [is first countable](locally-metrizable-implies-first-countable.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [has $G_\delta$ points](first-countable-t1-implies-gdelta-points.md).

It follows that $X$ [is countable](strategically-rothberger-gdelta-points-implies-countable.md), [is totally path disconnected](countable-t1-implies-totally-path-disconnected.md), and [is locally contractible](locally-euclidean-implies-locally-contractible.md). It follows that $X$ [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), [is $LC^1$](locally-simply-connected-implies-lc-one.md), and [is locally path connected](lc-one-implies-locally-path-connected.md).

It follows that $X$ [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), [is locally finite](discrete-implies-locally-finite.md), and [is Alexandrov](locally-finite-implies-alexandrov.md). Thus $X$ [is a $B$-space](alexandrov-implies-b-space.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is not a $B$-space and is locally $n$-Euclidean.
* [The space of rational numbers](../spaces/rationals/index.md) is not a $B$-space and is strategically Rothberger.
* [The one-point space](../spaces/one-point-space/index.md) is locally $n$-Euclidean and is strategically Rothberger.
