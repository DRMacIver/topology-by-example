---
name: 'Networks on Lindelöf neighbourhoods'
kind: implication
hypotheses: [locally-lindelof, sigma-locally-finite-network]
conclusion: locally-countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.locallyCountable
---
## Statement

A [locally Lindelöf](../properties/locally-lindelof.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
[locally has a countable network](../properties/locally-countable-network.md).

## Proof

Take a Lindelöf neighbourhood $S$ of any point. The traces on $S$
of the network members form a network, since each relatively open
set is the trace of an open set. The traces of a locally finite
family remain locally finite by restricting the witnessing
neighbourhoods to $S$. The resulting σ-locally finite network
[is countable](sigma-locally-finite-network-lindelof-implies-countable-network.md)
because $S$ is Lindelöf. $\blacksquare$
