---
name: 'Sequentiality of countable-dimensional $k_2$-spaces locally having a countable network'
kind: implication
hypotheses: [locally-countable-network, k2-space, countable-dimensional]
conclusion: sequential
status: lean
lean: TopologyByExample.AlphaNetwork.sequential_dimension
---
## Statement

A [countable-dimensional](../properties/countable-dimensional.md)
[$k_2$-space](../properties/k2-space.md) that
[locally has a countable network](../properties/locally-countable-network.md)
is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. Each compact $C$ has a
[countable network](locally-countable-network-lindelof-implies-countable-network.md),
since it inherits the local property and is Lindelöf. Thus $C$ is
[hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
By the [compact subspace criterion](compact-subspaces-hereditarily-lindelof-tests.md),
$A\cap C$ is compact and every sequence in $A\cap C$ has a subsequence
whose cluster points in $C$ lie in $A\cap C$.

Use the [countable dimension argument](compact-tests-countable-dimension.md)
on the image $C$ of each compact Hausdorff test space. Its subsequence
step concerns only sequences in $A\cap C$ and images of cluster points
in the domain. These images are cluster points in $C$, so the criterion
above gives the required closedness. $\blacksquare$
