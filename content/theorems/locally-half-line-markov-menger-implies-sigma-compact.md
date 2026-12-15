---
name: A space that is locally a Euclidean half-line and Markov Menger is σ-compact
kind: implication
hypotheses:
- locally-half-line
- markov-menger
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T303
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T303 _ _ h1 h2 hn)
---
## Statement

If a space $X$ [is locally a Euclidean half-line](../properties/locally-half-line.md) and [is Markov Menger](../properties/markov-menger.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

$X$ [is 2-Markov Menger](markov-menger-implies-2-markov-menger.md), [is strategically Menger](2-markov-menger-implies-strategically-menger.md), and [is Menger](strategically-menger-implies-menger.md). It follows that $X$ [is Lindelöf](menger-implies-lindelof.md), [is locally an $n$-dimensional Euclidean half-space](locally-half-line-implies-locally-n-euclidean-half-space.md), and [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md).

It follows that $X$ [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md). Thus $X$ [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is locally a Euclidean half-line and is Markov Menger.
* [The long ray](../spaces/long-ray/index.md) is locally a Euclidean half-line and is not σ-compact.
* [The pointed irrational extension of the real line](../spaces/pointed-irrational-extension/index.md) is Markov Menger and is not σ-compact.
