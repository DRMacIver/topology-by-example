---
name: A space that is weakly contractible and zero-dimensional is ω-Lindelöf
kind: implication
hypotheses:
- weakly-contractible
- zero-dimensional
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T750
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T750 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md) and [is zero-dimensional](../properties/zero-dimensional.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is path connected](weakly-contractible-implies-path-connected.md), [is connected](path-connected-implies-connected.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is compact](indiscrete-implies-compact.md), [is weakly locally compact](compact-implies-weakly-locally-compact.md), and [is σ-compact](compact-implies-sigma-compact.md).

It follows that $X$ [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), and [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md). It follows that $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), [is k-Menger](strategically-k-menger-implies-k-menger.md), and [is ω-Menger](k-menger-implies-omega-menger.md).

Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The radial metric space](../spaces/radial-metric/index.md) is not ω-Lindelöf and is weakly contractible.
* [The Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is not ω-Lindelöf and is zero-dimensional.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is weakly contractible and is zero-dimensional.
