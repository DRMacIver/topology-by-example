---
name: Local countable networks in anticompact spaces
kind: implication
hypotheses: [anticompact, locally-countable-network]
conclusion: locally-countable-k-network
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.of_anticompact
---
## Statement

If an [anticompact](../properties/anticompact.md) space
[locally has a countable network](../properties/locally-countable-network.md),
then it [locally has a countable $k$-network](../properties/locally-countable-k-network.md).

## Proof

Every neighbourhood is anticompact as a subspace, since each of
its compact subsets remains compact under inclusion and is therefore
finite. Thus a [countable network is a countable $k$-network](anticompact-countable-network-implies-countable-k-network.md)
on the same neighbourhood. $\blacksquare$
