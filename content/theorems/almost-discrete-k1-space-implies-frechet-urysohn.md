---
name: 'An almost discrete k₁-space is Fréchet–Urysohn'
kind: implication
hypotheses: [almost-discrete, k1-space]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.frechet_of_coherent
---
## Statement

An [almost discrete](../properties/almost-discrete.md)
[$k_1$-space](../properties/k1-space.md) is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $p$ be the unique nonisolated point and suppose
$p\in\overline A\setminus A$. By compact coherence there
is a compact subspace $K$ such that $K\cap A$ is not closed in $K$.
Its only possible additional closure point is $p$, so $p\in K$.

Every neighbourhood of $p$ omits only finitely many points of $K$.
Indeed, the neighbourhood and the singletons of the omitted points
give a cover, and one can first shrink the neighbourhood to an
open one. If $K\cap A$ is infinite, choose distinct points from
it to obtain a sequence converging to $p$.

If $K\cap A$ is finite, some $a\in K\cap A$ lies in every
neighbourhood of $p$. Otherwise intersect finitely many
neighbourhoods to miss $K\cap A$. Now the constant sequence
with value $a$ converges to $p$. $\blacksquare$
