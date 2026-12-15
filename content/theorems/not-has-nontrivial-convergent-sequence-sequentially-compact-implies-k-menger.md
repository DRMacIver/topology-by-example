---
name: A space that has no nontrivial convergent sequence and is sequentially compact is k-Menger
kind: implication
hypotheses:
- ~has-nontrivial-convergent-sequence
- sequentially-compact
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T613
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T613 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

$X$ [is finite](sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence.md), [is compact](finite-implies-compact.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md). It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md).

It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md) and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). Thus $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has no nontrivial convergent sequence and is not k-Menger.
* [The empty space](../spaces/empty-space/index.md) has no nontrivial convergent sequence and is sequentially compact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not k-Menger and is sequentially compact.
