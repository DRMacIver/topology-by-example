---
name: A space that is pseudocompact and pseudometrizable is k-Lindelöf
kind: implication
hypotheses:
- pseudocompact
- pseudometrizable
conclusion: k-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T727
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T727 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is pseudocompact](../properties/pseudocompact.md) and [is pseudometrizable](../properties/pseudometrizable.md), then $X$ [is k-Lindelöf](../properties/k-lindelof.md).

## Proof

$X$ [is paracompact](pseudometrizable-implies-paracompact.md), [is metacompact](paracompact-implies-metacompact.md), and [embeds in a topological $W$-group](pseudometrizable-implies-embeds-in-w-group.md). It follows that $X$ [is completely regular](embeds-in-w-group-implies-completely-regular.md), [is countably paracompact](paracompact-implies-countably-paracompact.md), and [is countably compact](pseudocompact-countably-paracompact-countably-compact.md).

It follows that $X$ [is compact](metacompact-countably-compact-implies-compact.md), [is weakly locally compact](compact-implies-weakly-locally-compact.md), and [is σ-compact](compact-implies-sigma-compact.md). It follows that $X$ [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), and [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md).

It follows that $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md) and [is k-Menger](strategically-k-menger-implies-k-menger.md). Thus $X$ [is k-Lindelöf](k-menger-implies-k-lindelof.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not k-Lindelöf and is pseudocompact.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not k-Lindelöf and is pseudometrizable.
* [The circle](../spaces/circle/index.md) is pseudocompact and is pseudometrizable.
