---
name: A space that has finite Cantor-Bendixson rank and is sequentially compact is ω-Lindelöf
kind: implication
hypotheses:
- finite-cantor-bendixson-rank
- sequentially-compact
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T501
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T501 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has finite Cantor-Bendixson rank](../properties/finite-cantor-bendixson-rank.md) and [is sequentially compact](../properties/sequentially-compact.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is countably compact](sequentially-compact-implies-countably-compact.md), [is limit point compact](countably-compact-implies-limit-point-compact.md), and [has countable extent](limit-point-compact-implies-countable-extent.md). It follows that $X$ [is Lindelöf](finite-cantor-bendixson-rank-countable-extent-implies-lindelof.md), [is compact](lindelof-countably-compact-implies-compact.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md).

It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md). It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), and [is k-Menger](strategically-k-menger-implies-k-menger.md).

It follows that $X$ [is ω-Menger](k-menger-implies-omega-menger.md). Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has finite Cantor-Bendixson rank and is not ω-Lindelöf.
* [The empty space](../spaces/empty-space/index.md) has finite Cantor-Bendixson rank and is sequentially compact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not ω-Lindelöf and is sequentially compact.
