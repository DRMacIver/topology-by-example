---
name: A space that is Markov k-Menger and pseudometrizable is locally compact
kind: implication
hypotheses:
- markov-k-menger
- pseudometrizable
conclusion: locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T287
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T287 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is Markov k-Menger](../properties/markov-k-menger.md) and [is pseudometrizable](../properties/pseudometrizable.md), then $X$ [is locally compact](../properties/locally-compact.md).

## Proof

$X$ [is regular](pseudometrizable-implies-regular.md), [is locally pseudometrizable](pseudometrizable-implies-locally-pseudometrizable.md), and [is first countable](locally-pseudometrizable-implies-first-countable.md). It follows that $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), [is k-Menger](strategically-k-menger-implies-k-menger.md), and [is hemicompact](pseudometrizable-k-menger-implies-hemicompact.md).

It follows that $X$ [is weakly locally compact](first-countable-hemicompact-implies-weakly-locally-compact.md). Thus $X$ [is locally compact](regular-weakly-locally-compact-implies-locally-compact.md). $\blacksquare$

## Examples

* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is not locally compact and is Markov k-Menger.
* [The space of rational numbers](../spaces/rationals/index.md) is not locally compact and is pseudometrizable.
* [The circle](../spaces/circle/index.md) is Markov k-Menger and is pseudometrizable.
