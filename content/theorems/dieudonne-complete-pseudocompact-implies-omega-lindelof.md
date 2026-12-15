---
name: A space that is Dieudonné complete and pseudocompact is ω-Lindelöf
kind: implication
hypotheses:
- dieudonne-complete
- pseudocompact
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T841
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T841 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [is Dieudonné complete](../properties/dieudonne-complete.md) and [is pseudocompact](../properties/pseudocompact.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is compact](dieudonne-complete-pseudocompact-implies-compact.md), [is weakly locally compact](compact-implies-weakly-locally-compact.md), and [is σ-compact](compact-implies-sigma-compact.md). It follows that $X$ [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), and [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md).

It follows that $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), [is k-Menger](strategically-k-menger-implies-k-menger.md), and [is ω-Menger](k-menger-implies-omega-menger.md). Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The Peng–Wu group](../spaces/peng-wu-group/index.md) is Dieudonné complete and is not ω-Lindelöf.
* [The circle](../spaces/circle/index.md) is Dieudonné complete and is pseudocompact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not ω-Lindelöf and is pseudocompact.
