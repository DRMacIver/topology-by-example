---
name: A space that is Dieudonné complete and pseudocompact is k-Lindelöf
kind: implication
hypotheses:
- dieudonne-complete
- pseudocompact
conclusion: k-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T728
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T728 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is Dieudonné complete](../properties/dieudonne-complete.md) and [is pseudocompact](../properties/pseudocompact.md), then $X$ [is k-Lindelöf](../properties/k-lindelof.md).

## Proof

$X$ [is compact](dieudonne-complete-pseudocompact-implies-compact.md), [is weakly locally compact](compact-implies-weakly-locally-compact.md), and [is σ-compact](compact-implies-sigma-compact.md). It follows that $X$ [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), and [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md).

It follows that $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md) and [is k-Menger](strategically-k-menger-implies-k-menger.md). Thus $X$ [is k-Lindelöf](k-menger-implies-k-lindelof.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is Dieudonné complete and is not k-Lindelöf.
* [The circle](../spaces/circle/index.md) is Dieudonné complete and is pseudocompact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not k-Lindelöf and is pseudocompact.
