---
name: A space that is ω-bounded and has a σ-locally finite base is k-Lindelöf
kind: implication
hypotheses:
- omega-bounded
- sigma-locally-finite-base
conclusion: k-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T337
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T337 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is ω-bounded](../properties/omega-bounded.md) and [has a σ-locally finite base](../properties/sigma-locally-finite-base.md), then $X$ [is k-Lindelöf](../properties/k-lindelof.md).

## Proof

$X$ [is countably compact](omega-bounded-implies-countably-compact.md), [is second countable](countably-compact-sigma-locally-finite-base-implies-second-countable.md), and [is Lindelöf](second-countable-implies-lindelof.md). It follows that $X$ [is compact](lindelof-countably-compact-implies-compact.md), [is weakly locally compact](compact-implies-weakly-locally-compact.md), and [is σ-compact](compact-implies-sigma-compact.md).

It follows that $X$ [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), and [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md). It follows that $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md) and [is k-Menger](strategically-k-menger-implies-k-menger.md).

Thus $X$ [is k-Lindelöf](k-menger-implies-k-lindelof.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not k-Lindelöf and is ω-bounded.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not k-Lindelöf and has a σ-locally finite base.
* [The circle](../spaces/circle/index.md) is ω-bounded and has a σ-locally finite base.
