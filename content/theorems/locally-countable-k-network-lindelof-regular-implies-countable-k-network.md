---
name: "Local countable $k$-networks in regular Lindelöf spaces"
kind: implication
hypotheses: [locally-countable-k-network, lindelof, regular]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.of_regular
---
## Statement

If $X$ is [regular](../properties/regular.md) and [Lindelöf](../properties/lindelof.md) and
[locally has a countable $k$-network](../properties/locally-countable-k-network.md), then $X$ [has a countable $k$-network](../properties/countable-k-network.md).

## Proof

Every subspace of a regular space is regular.
Thus the [$k$-network weight is bounded by the Lindelöf degree](local-k-network-weight.md),
which is $\aleph_0$. $\blacksquare$
