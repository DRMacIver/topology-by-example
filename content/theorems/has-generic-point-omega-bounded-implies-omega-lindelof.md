---
name: A space that has a generic point and is ω-bounded is ω-Lindelöf
kind: implication
hypotheses:
- has-generic-point
- omega-bounded
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T646
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T646 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [has a generic point](../properties/has-generic-point.md) and [is ω-bounded](../properties/omega-bounded.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is separable](has-generic-point-implies-separable.md), [is compact](separable-omega-bounded-implies-compact.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md). It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md).

It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), and [is k-Menger](strategically-k-menger-implies-k-menger.md). It follows that $X$ [is ω-Menger](k-menger-implies-omega-menger.md).

Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a generic point and is ω-bounded.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) has a generic point and is not ω-Lindelöf.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is ω-bounded and is not ω-Lindelöf.
