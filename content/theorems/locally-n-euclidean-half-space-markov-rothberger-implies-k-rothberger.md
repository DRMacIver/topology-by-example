---
name: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is k-Rothberger
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- markov-rothberger
conclusion: k-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.T705
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T705 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is k-Rothberger](../properties/k-rothberger.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md), and [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md). It follows that $X$ [is Rothberger](strategically-rothberger-implies-rothberger.md), [is Menger](rothberger-implies-menger.md), and [is Lindelöf](menger-implies-lindelof.md).

It follows that $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md). It follows that $X$ [is strategically k-Rothberger](markov-k-rothberger-implies-strategically-k-rothberger.md).

Thus $X$ [is k-Rothberger](strategically-k-rothberger-implies-k-rothberger.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is not k-Rothberger and is locally an $n$-dimensional Euclidean half-space.
* [The space of rational numbers](../spaces/rationals/index.md) is not k-Rothberger and is Markov Rothberger.
* [The one-point space](../spaces/one-point-space/index.md) is locally an $n$-dimensional Euclidean half-space and is Markov Rothberger.
