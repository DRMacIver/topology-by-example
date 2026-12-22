---
name: Sequentiality of KC $k_1$-spaces with a $\sigma$-locally finite network
kind: implication
hypotheses: [k1-space, kc-space, sigma-locally-finite-network]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_network_of_kc
---
## Statement

A [KC](../properties/kc-space.md) [$k_1$-space](../properties/k1-space.md)
with a [$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md)
is [sequential](../properties/sequential.md).

## Proof

By the [network lemma](compact-subspaces-sigma-network.md),
every compact subspace is hereditarily Lindelöf.
For a sequentially closed set $A$ the
[compact subspace criterion](compact-subspaces-hereditarily-lindelof-tests.md)
gives compactness of $A\cap C$ for each compact $C$. By the KC
property this intersection is closed in $X$, hence in $C$.
It follows that $A$ is closed by compact coherence. $\blacksquare$
