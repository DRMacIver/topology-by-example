---
name: 'Countable $k$-networks are local in Lindelöf spaces'
kind: implication
hypotheses: [locally-countable-k-network, lindelof]
conclusion: countable-k-network
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.countableKNetwork
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space that
[locally has a countable $k$-network](../properties/locally-countable-k-network.md)
has a [countable $k$-network](../properties/countable-k-network.md).

## Proof

The [$k$-network weight equals the Lindelöf degree](locally-countable-k-network-weight-equals-lindelof-degree.md),
which is $\aleph_0$. $\blacksquare$
