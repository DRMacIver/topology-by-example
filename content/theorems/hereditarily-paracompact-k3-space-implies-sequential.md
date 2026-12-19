---
name: Hereditarily paracompact $k_3$-spaces are sequential
kind: implication
hypotheses: [hereditarily-paracompact, k3-space]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactTests.sequential_of_three_hereditarilyParacompact
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$k_3$-space](../properties/k3-space.md) is
[sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. If $K$ is a compact Hausdorff subspace,
it is hereditarily paracompact, hence
[Fréchet–Urysohn](compact-t2-hereditarily-paracompact-implies-frechet-urysohn.md).
Thus $A\cap K$, being sequentially closed in $K$, is closed there.
The $k_3$ property gives closedness of $A$. $\blacksquare$
