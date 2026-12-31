---
name: 'Sequentiality of $k_2$-spaces with a countable dispersion set and a countable network locally'
kind: implication
hypotheses: [locally-countable-network, k2-space, has-countable-dispersion-set]
conclusion: sequential
status: lean
lean: TopologyByExample.AlphaNetwork.sequential_dispersion
---
## Statement

Suppose a [$k_2$-space](../properties/k2-space.md)
[locally has a countable network](../properties/locally-countable-network.md)
and has a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then it is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed and $C$ compact. The network condition
passes to $C$, so $C$ has a
[countable network](locally-countable-network-lindelof-implies-countable-network.md)
and is [hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
The [compact subspace criterion](compact-subspaces-hereditarily-lindelof-tests.md)
gives compactness of $A\cap C$. It also gives a subsequence of each
sequence in $A\cap C$ whose cluster points in $C$ all belong to $A\cap C$.

In the [countable dispersion argument](compact-tests-countable-dispersion.md)
take $C$ to be the image of a compact Hausdorff test space. The cluster
points used in the argument are images of cluster points from that
domain, hence are in $C$. The criterion therefore supplies both steps
needed to conclude that $A$ is closed. $\blacksquare$
