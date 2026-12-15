---
name: A space that is locally an $n$-dimensional Euclidean half-space and Markov Rothberger is hemicompact
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- markov-rothberger
conclusion: hemicompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T681
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T681 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is Markov Rothberger](../properties/markov-rothberger.md), then $X$ [is hemicompact](../properties/hemicompact.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md), and [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md). It follows that $X$ [is Rothberger](strategically-rothberger-implies-rothberger.md), [is Menger](rothberger-implies-menger.md), and [is Lindelöf](menger-implies-lindelof.md).

It follows that $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md). Thus $X$ [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is not hemicompact and is locally an $n$-dimensional Euclidean half-space.
* [The space of rational numbers](../spaces/rationals/index.md) is not hemicompact and is Markov Rothberger.
* [The one-point space](../spaces/one-point-space/index.md) is locally an $n$-dimensional Euclidean half-space and is Markov Rothberger.
