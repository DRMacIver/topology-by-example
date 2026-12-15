---
name: A space that is countably compact and ω-Menger is k-Menger
kind: implication
hypotheses:
- countably-compact
- omega-menger
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T706
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T706 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is countably compact](../properties/countably-compact.md) and [is ω-Menger](../properties/omega-menger.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

$X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md), [is Lindelöf](omega-lindelof-implies-lindelof.md), and [is compact](lindelof-countably-compact-implies-compact.md). It follows that $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md), [is σ-compact](compact-implies-sigma-compact.md), and [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md).

It follows that $X$ [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). Thus $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is countably compact and is not k-Menger.
* [The circle](../spaces/circle/index.md) is countably compact and is ω-Menger.
* [The space of rational numbers](../spaces/rationals/index.md) is not k-Menger and is ω-Menger.
