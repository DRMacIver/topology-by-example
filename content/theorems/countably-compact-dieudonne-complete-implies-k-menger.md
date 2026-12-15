---
name: A space that is countably compact and Dieudonné complete is k-Menger
kind: implication
hypotheses:
- countably-compact
- dieudonne-complete
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T336
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T336 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is countably compact](../properties/countably-compact.md) and [is Dieudonné complete](../properties/dieudonne-complete.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

$X$ [is pseudocompact](countably-compact-implies-pseudocompact.md), [is compact](dieudonne-complete-pseudocompact-implies-compact.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md). It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md).

It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md) and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). Thus $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is countably compact and is Dieudonné complete.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is countably compact and is not k-Menger.
* [The space of rational numbers](../spaces/rationals/index.md) is Dieudonné complete and is not k-Menger.
