---
name: A space that is σ-connected and zero-dimensional is ω-Lindelöf
kind: implication
hypotheses:
- sigma-connected
- zero-dimensional
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T094
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T094 _ _ hn inferInstance inferInstance)
---
## Statement

If a space $X$ [is σ-connected](../properties/sigma-connected.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is connected](sigma-connected-implies-connected.md), [is indiscrete](connected-zero-dimensional-implies-indiscrete.md), and [is compact](indiscrete-implies-compact.md). It follows that $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md), [is σ-compact](compact-implies-sigma-compact.md), and [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md).

It follows that $X$ [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). It follows that $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md) and [is ω-Menger](k-menger-implies-omega-menger.md).

Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [Deleted radius topology](../spaces/deleted-radius/index.md) is not ω-Lindelöf and is σ-connected.
* [The Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is not ω-Lindelöf and is zero-dimensional.
* [The empty space](../spaces/empty-space/index.md) is σ-connected and is zero-dimensional.
