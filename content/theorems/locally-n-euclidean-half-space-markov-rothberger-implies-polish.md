---
name: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is Polish
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- markov-rothberger
conclusion: polish
status: lean
lean: TopologyByExample.ForbiddenTriples.T761
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T761 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is Polish](../properties/polish.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), and [is first countable](locally-metrizable-implies-first-countable.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [has $G_\delta$ points](first-countable-t1-implies-gdelta-points.md).

It follows that $X$ [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md), [is countable](strategically-rothberger-gdelta-points-implies-countable.md), and [is separable](countable-implies-separable.md). It follows that $X$ [is totally path disconnected](countable-t1-implies-totally-path-disconnected.md), [is locally contractible](locally-euclidean-half-space-implies-locally-contractible.md), and [is locally simply connected](locally-contractible-implies-locally-simply-connected.md).

It follows that $X$ [is $LC^1$](locally-simply-connected-implies-lc-one.md), [is locally path connected](lc-one-implies-locally-path-connected.md), and [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md). It follows that $X$ [is completely metrizable](discrete-implies-completely-metrizable.md).

Thus $X$ [is Polish](conditions-imply-polish.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is locally an $n$-dimensional Euclidean half-space and is Markov Rothberger.
* [The long ray](../spaces/long-ray/index.md) is locally an $n$-dimensional Euclidean half-space and is not Polish.
* [The space of rational numbers](../spaces/rationals/index.md) is Markov Rothberger and is not Polish.
