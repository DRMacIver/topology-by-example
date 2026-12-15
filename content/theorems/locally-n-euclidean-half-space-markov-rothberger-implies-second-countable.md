---
name: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is second countable
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- markov-rothberger
conclusion: second-countable
status: lean
lean: TopologyByExample.ForbiddenTriples.T742
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T742 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is second countable](../properties/second-countable.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), and [is first countable](locally-metrizable-implies-first-countable.md). It follows that $X$ [is locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), [is T₁](locally-hausdorff-implies-t1.md), and [has $G_\delta$ points](first-countable-t1-implies-gdelta-points.md).

It follows that $X$ [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md) and [is countable](strategically-rothberger-gdelta-points-implies-countable.md). Thus $X$ [is second countable](countable-first-countable-implies-second-countable.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is locally an $n$-dimensional Euclidean half-space and is Markov Rothberger.
* [The long ray](../spaces/long-ray/index.md) is locally an $n$-dimensional Euclidean half-space and is not second countable.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is Markov Rothberger and is not second countable.
