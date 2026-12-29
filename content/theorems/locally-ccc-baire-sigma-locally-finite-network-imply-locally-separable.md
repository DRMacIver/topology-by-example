---
name: 'Local separability from a network in a locally ccc Baire space'
kind: implication
hypotheses: [locally-ccc, baire, sigma-locally-finite-network]
conclusion: locally-separable
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.locallySeparable
---
## Statement

A [locally ccc](../properties/locally-ccc.md)
[Baire space](../properties/baire.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [locally separable](../properties/locally-separable.md).

## Proof

Take the interior of a neighbourhood satisfying the countable chain
condition. This open neighbourhood still satisfies the countable chain
condition, so it is
[weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md).
It is Baire as an open subspace. The traces of the network members
form a network and preserve local finiteness in each layer.
The [Baire space counting argument](baire-weakly-lindelof-sigma-network-separable.md)
now gives a countable dense subset of the neighbourhood. $\blacksquare$
