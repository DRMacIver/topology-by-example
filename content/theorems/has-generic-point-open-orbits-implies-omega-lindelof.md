---
name: A space that has a generic point and has open homeomorphism orbits is ω-Lindelöf
kind: implication
hypotheses:
- has-generic-point
- open-orbits
conclusion: omega-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T857
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T857 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has a generic point](../properties/has-generic-point.md) and [has open homeomorphism orbits](../properties/open-orbits.md), then $X$ [is ω-Lindelöf](../properties/omega-lindelof.md).

## Proof

$X$ [is contractible](has-generic-point-implies-contractible.md), [is acyclic](contractible-implies-acyclic.md), and [is connected](acyclic-implies-connected.md). It follows that $X$ [is homogeneous](open-orbits-connected-implies-homogeneous.md), [is indiscrete](has-generic-point-homogeneous-implies-indiscrete.md), and [is compact](indiscrete-implies-compact.md).

It follows that $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md), [is σ-compact](compact-implies-sigma-compact.md), and [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md). It follows that $X$ [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md), and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md).

It follows that $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md) and [is ω-Menger](k-menger-implies-omega-menger.md). Thus $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md). $\blacksquare$

## Examples

* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) has a generic point and is not ω-Lindelöf.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a generic point and has open homeomorphism orbits.
* [The Peng–Wu group](../spaces/peng-wu-group/index.md) is not ω-Lindelöf and has open homeomorphism orbits.
