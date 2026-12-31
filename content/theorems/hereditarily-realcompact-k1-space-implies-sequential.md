---
name: 'Hereditarily realcompact $k_1$-spaces are sequential'
kind: implication
hypotheses: [hereditarily-realcompact, k1-space]
conclusion: sequential
status: lean
lean: TopologyByExample.Alpha.sequential_of_hereditary_realcompact
---
## Statement

Every [hereditarily realcompact](../properties/hereditarily-realcompact.md)
[$k_1$-space](../properties/k1-space.md) is
[sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. Each compact subspace $K$ is
hereditarily realcompact and of pointwise countable type, since
$K$ itself has a one-element neighbourhood base in $K$. It is therefore
[Fréchet–Urysohn](hereditarily-realcompact-pointwise-countable-type-frechet.md).
Since a sequence converging in $K$ converges in the whole space,
$A\cap K$ is sequentially closed in $K$ and hence closed there.
The $k_1$ property now gives that $A$ is closed. $\blacksquare$
