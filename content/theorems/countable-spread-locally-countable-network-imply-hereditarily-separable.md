---
name: Hereditary separability from countable spread and local countable networks
kind: implication
hypotheses: [countable-spread, locally-countable-network]
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.LocallyCountableNetwork.hereditarilySeparable
---
## Statement

A space of [countable spread](../properties/countable-spread.md)
that [locally has a countable network](../properties/locally-countable-network.md)
is [hereditarily separable](../properties/hereditarily-separable.md).

## Proof

Every subspace still has countable spread and
[locally has a countable network](subspace-locally-countable-network.md).
The latter gives [local separability](locally-countable-network-implies-locally-separable.md).
Countable spread gives the
[countable chain condition](countable-spread-implies-countable-chain-condition.md),
hence the [weak Lindelöf property](countable-chain-condition-implies-weakly-lindelof.md).
Together these yield [separability](locally-separable-weakly-lindelof-implies-separable.md)
of the subspace. $\blacksquare$
