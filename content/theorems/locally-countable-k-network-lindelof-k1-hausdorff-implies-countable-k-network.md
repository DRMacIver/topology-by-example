---
name: "Local countable $k$-networks in $k_1$-Hausdorff Lindelöf spaces"
kind: implication
hypotheses: [locally-countable-k-network, lindelof, k1-hausdorff]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.of_k1
---
## Statement

If $X$ is [$k_1$-Hausdorff](../properties/k1-hausdorff.md) and [Lindelöf](../properties/lindelof.md) and
[locally has a countable $k$-network](../properties/locally-countable-k-network.md), then $X$ [has a countable $k$-network](../properties/countable-k-network.md).

## Proof

Every compact subspace is compact Hausdorff, hence regular.
Thus the [$k$-network weight is bounded by the Lindelöf degree](local-k-network-weight.md),
which is $\aleph_0$. $\blacksquare$
