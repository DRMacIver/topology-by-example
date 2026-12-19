---
name: Hereditarily Lindelöf $k_3$-spaces are sequential
kind: implication
hypotheses: [hereditarily-lindelof, k3-space]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactTests.sequential_of_three_hereditarilyLindelof
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[$k_3$-space](../properties/k3-space.md) is
[sequential](../properties/sequential.md).

## Proof

Each compact Hausdorff subspace is regular and hereditarily Lindelöf,
hence [hereditarily paracompact](hereditarily-lindelof-regular-implies-hereditarily-paracompact.md).
It is therefore [Fréchet–Urysohn](compact-t2-hereditarily-paracompact-implies-frechet-urysohn.md).
The trace of a sequentially closed set is sequentially closed in every
such subspace, and hence closed there. The $k_3$ property now makes
the original set closed. $\blacksquare$
