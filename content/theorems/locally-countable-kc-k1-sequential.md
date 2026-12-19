---
name: Locally countable KC $k_1$-spaces are sequential
kind: implication
hypotheses: [k1-space, kc-space, locally-countable]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_kc_of_locallyCountable
---
## Statement

A [KC](../properties/kc-space.md) [$k_1$-space](../properties/k1-space.md)
that is [locally countable](../properties/locally-countable.md)
is [sequential](../properties/sequential.md).

## Proof

Every compact subspace is covered by finitely many countable
neighbourhoods, so it is countable and hence hereditarily Lindelöf.
For a sequentially closed set $A$ the
[compact subspace criterion](compact-subspaces-hereditarily-lindelof-tests.md)
gives compactness of $A\cap C$ for each compact $C$. By the KC
property this intersection is closed in $X$, hence in $C$.
It follows that $A$ is closed by compact coherence. $\blacksquare$
