---
name: A space that is Markov k-Rothberger and a $W$-space is a $k_{\omega,1}$-space
kind: implication
hypotheses:
- markov-k-rothberger
- w-space
conclusion: k-omega-1-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T567
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T567 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is Markov k-Rothberger](../properties/markov-k-rothberger.md) and [is a $W$-space](../properties/w-space.md), then $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md).

## Proof

$X$ [is Fréchet–Urysohn](w-space-implies-frechet-urysohn.md), [is sequential](frechet-urysohn-implies-sequential.md), and [is compactly generated](sequential-implies-k2-space.md). It follows that $X$ [is a $k_1$-space](k2-space-implies-k1-space.md) and [is hemicompact](markov-k-rothberger-implies-hemicompact.md).

Thus $X$ [is a $k_{\omega,1}$-space](k1-space-hemicompact-implies-k-omega-1-space.md). $\blacksquare$

## Examples

* [The weak topology on separable Hilbert space](../spaces/weak-hilbert-space/index.md) is not a $k_{\omega,1}$-space and is Markov k-Rothberger.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not a $k_{\omega,1}$-space and is a $W$-space.
* [The circle](../spaces/circle/index.md) is Markov k-Rothberger and is a $W$-space.
