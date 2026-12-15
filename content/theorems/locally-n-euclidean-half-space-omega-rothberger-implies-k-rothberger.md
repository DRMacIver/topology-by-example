---
name: A space that is locally an $n$-dimensional Euclidean half-space and ω-Rothberger is k-Rothberger
kind: implication
hypotheses:
- locally-n-euclidean-half-space
- omega-rothberger
conclusion: k-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.T704
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T704 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is k-Rothberger](../properties/k-rothberger.md).

## Proof

$X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), [is weakly locally compact](locally-euclidean-half-space-implies-weakly-locally-compact.md), and [is ω-Menger](omega-rothberger-implies-omega-menger.md). It follows that $X$ [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md), [is Lindelöf](omega-lindelof-implies-lindelof.md), and [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md).

It follows that $X$ [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md), and [is strategically k-Rothberger](markov-k-rothberger-implies-strategically-k-rothberger.md). Thus $X$ [is k-Rothberger](strategically-k-rothberger-implies-k-rothberger.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is not k-Rothberger and is locally an $n$-dimensional Euclidean half-space.
* [The space of rational numbers](../spaces/rationals/index.md) is not k-Rothberger and is ω-Rothberger.
* [The one-point space](../spaces/one-point-space/index.md) is locally an $n$-dimensional Euclidean half-space and is ω-Rothberger.
