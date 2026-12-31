---
name: 'A σ-locally finite $k$-network from local countable $k$-networks'
kind: implication
hypotheses: [meta-lindelof, locally-countable-k-network]
conclusion: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.LocallyCountableKNetwork.sigmaLocallyFinite
---
## Statement

A [meta-Lindelöf](../properties/meta-lindelof.md) space that
[locally has a countable $k$-network](../properties/locally-countable-k-network.md)
has a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

Take a point-countable open refinement of the cover by interiors of
neighbourhoods with countable $k$-networks. Every member inherits
a countable $k$-network by taking traces, since its compact subsets
are compact in the larger subspace. In particular each member has
a countable network and is separable.

As in the [network argument](meta-lindelof-locally-countable-network-imply-sigma-locally-finite-network.md),
the intersection graph of the refinement has countable components.
Combining the chosen $k$-networks over this open cover gives a
[$k$-network for the whole space](combining-countable-k-networks-on-neighbourhoods.md).
Number its members separately within each component. Each open set of
the refinement meets at most one member with each number, proving
local finiteness for each number. $\blacksquare$
