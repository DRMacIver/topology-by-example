---
name: A space that is strongly 2-homogeneous and not $T_D$ is Markov k-Menger
kind: implication
hypotheses:
- strongly-2-homogeneous
- ~t-d
conclusion: markov-k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T218
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T218 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is strongly 2-homogeneous](../properties/strongly-2-homogeneous.md) and [is not $T_D$](../properties/t-d.md), then $X$ [is Markov k-Menger](../properties/markov-k-menger.md).

## Proof

$X$ [is not T₁](t1-implies-t-d.md), [is indiscrete](strongly-2-homogeneous-not-t1-implies-indiscrete.md), and [is compact](indiscrete-implies-compact.md). It follows that $X$ [is weakly locally compact](compact-implies-weakly-locally-compact.md), [is σ-compact](compact-implies-sigma-compact.md), and [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md).

It follows that $X$ [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md). Thus $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is not Markov k-Menger and is strongly 2-homogeneous.
* [The doubled discrete real line](../spaces/doubled-discrete-reals/index.md) is not Markov k-Menger and is not $T_D$.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is strongly 2-homogeneous and is not $T_D$.
