---
name: "Local countable networks in Lindelöf spaces"
kind: implication
hypotheses: [locally-countable-network, lindelof]
conclusion: countable-network
status: lean
lean: TopologyByExample.LocallyCountableNetwork.countableNetwork
---
## Statement

If $X$ [locally has a countable network](../properties/locally-countable-network.md) and is [Lindelöf](../properties/lindelof.md), then $X$ [has a countable network](../properties/countable-network.md).

## Proof

The Lindelöf degree is $\aleph_0$. By the [bound for network weight](locally-countable-network-network-weight.md),
$X$ has a countable network. $\blacksquare$
