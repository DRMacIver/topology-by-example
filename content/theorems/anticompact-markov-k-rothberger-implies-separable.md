---
name: A space that is anticompact and Markov k-Rothberger is separable
kind: implication
hypotheses:
- anticompact
- markov-k-rothberger
conclusion: separable
status: lean
lean: TopologyByExample.ForbiddenTriples.T513
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T513 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is Markov k-Rothberger](../properties/markov-k-rothberger.md), then $X$ [is separable](../properties/separable.md).

## Proof

$X$ [is hemicompact](markov-k-rothberger-implies-hemicompact.md), [is σ-compact](hemicompact-implies-sigma-compact.md), and [is countable](anticompact-sigma-compact-implies-countable.md). Thus $X$ [is separable](countable-implies-separable.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is anticompact and is Markov k-Rothberger.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is anticompact and is not separable.
* [The either–or topology](../spaces/either-or/index.md) is Markov k-Rothberger and is not separable.
