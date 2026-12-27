---
name: 'Weight and cellularity for a σ-disjoint base'
kind: general
concerns:
  properties: [sigma-disjoint-base, countable-chain-condition, second-countable]
status: lean
lean: TopologyByExample.Cardinals.weight_le_cellularity_of_sigmaDisjointBase
---
## Statement

In a space with a [σ-disjoint base](../properties/sigma-disjoint-base.md)
the weight is at most the cellularity, taking both cardinals to be at
least $\aleph_0$.

## Proof

Delete the empty set from the base. Each of the countably many
families in the decomposition now consists of disjoint nonempty
open sets and hence has size at most the cellularity. The same
infinite bound holds for their union. $\blacksquare$
