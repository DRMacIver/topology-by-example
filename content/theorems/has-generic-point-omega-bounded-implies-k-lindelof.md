---
name: A space that has a generic point and is ω-bounded is k-Lindelöf
kind: implication
hypotheses:
- has-generic-point
- omega-bounded
conclusion: k-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T342
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T342 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [has a generic point](../properties/has-generic-point.md) and [is ω-bounded](../properties/omega-bounded.md), then $X$ [is k-Lindelöf](../properties/k-lindelof.md).

## Proof

$X$ [is separable](has-generic-point-implies-separable.md), [is compact](separable-omega-bounded-implies-compact.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md). It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md).

It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), and [is k-Menger](strategically-k-menger-implies-k-menger.md). Thus $X$ [is k-Lindelöf](k-menger-implies-k-lindelof.md). $\blacksquare$

## Examples

* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) has a generic point and is not k-Lindelöf.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a generic point and is ω-bounded.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not k-Lindelöf and is ω-bounded.
