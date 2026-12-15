---
name: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is hereditarily paracompact
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- markov-rothberger
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T592
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T592 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), and [is first countable](locally-metrizable-implies-first-countable.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [has $G_\delta$ points](first-countable-t1-implies-gdelta-points.md).

It follows that $X$ [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md), [is countable](strategically-rothberger-gdelta-points-implies-countable.md), and [is totally path disconnected](countable-t1-implies-totally-path-disconnected.md). It follows that $X$ [is locally contractible](locally-euclidean-half-space-implies-locally-contractible.md), [is locally simply connected](locally-contractible-implies-locally-simply-connected.md), and [is $LC^1$](locally-simply-connected-implies-lc-one.md).

It follows that $X$ [is locally path connected](lc-one-implies-locally-path-connected.md), [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), and [is metrizable](discrete-implies-metrizable.md). Thus $X$ [is hereditarily paracompact](metrizable-implies-hereditarily-paracompact.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is not hereditarily paracompact and is locally an $n$-dimensional Euclidean half-space.
* [The gap grid](../spaces/gap-grid/index.md) is not hereditarily paracompact and is Markov Rothberger.
* [The one-point space](../spaces/one-point-space/index.md) is locally an $n$-dimensional Euclidean half-space and is Markov Rothberger.
