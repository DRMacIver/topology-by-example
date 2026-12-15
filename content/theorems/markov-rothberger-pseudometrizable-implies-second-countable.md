---
name: A space that is Markov Rothberger and pseudometrizable is second countable
kind: implication
hypotheses:
- markov-rothberger
- pseudometrizable
conclusion: second-countable
status: lean
lean: TopologyByExample.ForbiddenTriples.T741
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T741 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is Markov Rothberger](../properties/markov-rothberger.md) and [is pseudometrizable](../properties/pseudometrizable.md), then $X$ [is second countable](../properties/second-countable.md).

## Proof

$X$ [is strategically Rothberger](markov-rothberger-implies-strategically-rothberger.md), [is Rothberger](strategically-rothberger-implies-rothberger.md), and [is Menger](rothberger-implies-menger.md). It follows that $X$ [is Lindelöf](menger-implies-lindelof.md), [is weakly Lindelöf](lindelof-implies-weakly-lindelof.md), and [has a σ-locally finite base](pseudometrizable-implies-sigma-locally-finite-base.md).

Thus $X$ [is second countable](weakly-lindelof-sigma-locally-finite-base-implies-second-countable.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is Markov Rothberger and is pseudometrizable.
* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is Markov Rothberger and is not second countable.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is pseudometrizable and is not second countable.
