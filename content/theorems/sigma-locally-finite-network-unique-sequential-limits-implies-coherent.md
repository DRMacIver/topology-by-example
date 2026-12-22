---
name: A σ-locally finite network and uniqueness of sequential limits imply coherence
kind: implication
hypotheses: [sigma-locally-finite-network, unique-sequential-limits]
conclusion: coherent
status: lean
lean: TopologyByExample.CompactSequenceTests.coherent_network
---
## Statement

Every space with a
[$\sigma$-locally finite network](../properties/sigma-locally-finite-network.md)
and [unique sequential limits](../properties/unique-sequential-limits.md)
is [coherent](../properties/coherent.md).

## Proof

Every countably compact subspace inherits a $\sigma$-locally finite
network, so has a
[countable network](countably-compact-sigma-locally-finite-network-implies-countable-network.md)
and is therefore
[hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
Consequently it is compact and
[sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).

Given a sequence in the intersection of two compact subsets, first
pass to a subsequence converging in the first subset, then to a
further subsequence converging in the second. The limits agree,
so the intersection is sequentially compact and hence compact.
$\blacksquare$
