---
name: A space that is Markov k-Rothberger and T₁ is a D-space in the sense of van Douwen
kind: implication
hypotheses:
- markov-k-rothberger
- t1
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T349
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T349 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is Markov k-Rothberger](../properties/markov-k-rothberger.md) and [is T₁](../properties/t1.md), then $X$ [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

$X$ [is hemicompact](markov-k-rothberger-implies-hemicompact.md), [is σ-compact](hemicompact-implies-sigma-compact.md), and [is σ-relatively compact](sigma-compact-implies-sigma-relatively-compact.md). It follows that $X$ [is Markov Menger](sigma-relatively-compact-implies-markov-menger.md), [is 2-Markov Menger](markov-menger-implies-2-markov-menger.md), and [is strategically Menger](2-markov-menger-implies-strategically-menger.md).

It follows that $X$ [is Menger](strategically-menger-implies-menger.md). Thus $X$ [is a D-space in the sense of van Douwen](t1-menger-implies-van-douwen-d-space.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Markov k-Rothberger and is T₁.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is Markov k-Rothberger and is not a D-space in the sense of van Douwen.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is T₁ and is not a D-space in the sense of van Douwen.
