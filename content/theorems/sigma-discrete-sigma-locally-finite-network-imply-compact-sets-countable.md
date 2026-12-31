---
name: Compact subsets of σ-discrete spaces with a σ-locally finite network
kind: implication
hypotheses: [sigma-discrete, sigma-locally-finite-network]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.compactSetsCountable_of_network
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has [only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Every compact subspace is Lindelöf and hence
[countable](sigma-discrete-sigma-locally-finite-network-lindelof-subspaces.md).
$\blacksquare$
