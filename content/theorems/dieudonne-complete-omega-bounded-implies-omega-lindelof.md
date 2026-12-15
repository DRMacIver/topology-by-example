---
name: A space that is Dieudonné complete and ω-bounded is ω-Lindelöf
kind: implication
hypotheses:
- dieudonne-complete
- omega-bounded
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T795
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T795 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is Dieudonné complete](../properties/dieudonne-complete.md) and [is ω-bounded](../properties/omega-bounded.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is countably compact](omega-bounded-implies-countably-compact.md), [is pseudocompact](countably-compact-implies-pseudocompact.md), and [is compact](dieudonne-complete-pseudocompact-implies-compact.md). It follows that $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md), [is σ-compact](compact-implies-sigma-compact.md), and [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md).

It follows that $X$ [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). It follows that $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md) and [is ω-Menger](k-menger-implies-omega-menger.md).

Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Dieudonné complete and is ω-bounded.
* [The Peng–Wu group](../spaces/peng-wu-group/index.md) is Dieudonné complete and is not ω-Lindelöf.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is ω-bounded and is not ω-Lindelöf.
