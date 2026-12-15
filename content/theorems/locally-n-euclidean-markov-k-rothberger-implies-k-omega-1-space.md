---
name: A space that is locally $n$-Euclidean and Markov k-Rothberger is a $k_{\omega,1}$-space
kind: implication
hypotheses:
- locally-n-euclidean
- markov-k-rothberger
conclusion: k-omega-1-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T863
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T863 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is locally $n$-Euclidean](../properties/locally-n-euclidean.md) and [is Markov k-Rothberger](../properties/markov-k-rothberger.md), then $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md).

## Proof

$X$ [is locally Euclidean](locally-n-euclidean-implies-locally-euclidean.md), [is locally metrizable](locally-euclidean-implies-locally-metrizable.md), and [is first countable](locally-metrizable-implies-first-countable.md). It follows that $X$ [is Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md), [is sequential](frechet-urysohn-implies-sequential.md), and [is compactly generated](sequential-implies-k2-space.md).

It follows that $X$ [is a $k_1$-space](k2-space-implies-k1-space.md) and [is hemicompact](markov-k-rothberger-implies-hemicompact.md). Thus $X$ [is a $k_{\omega,1}$-space](k1-space-hemicompact-implies-k-omega-1-space.md). $\blacksquare$

## Examples

* [The long line](../spaces/long-line/index.md) is not a $k_{\omega,1}$-space and is locally $n$-Euclidean.
* [The weak topology on separable Hilbert space](../spaces/weak-hilbert-space/index.md) is not a $k_{\omega,1}$-space and is Markov k-Rothberger.
* [The circle](../spaces/circle/index.md) is locally $n$-Euclidean and is Markov k-Rothberger.
