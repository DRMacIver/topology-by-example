---
name: 'An uncountable nowhere dense subset of every uncountable set in a Hausdorff ccc space'
kind: general
concerns:
  properties: [t2, countable-chain-condition]
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.NodecMartin.thin
---
## Statement

Assume $\mathsf{MA}(\aleph_1)$. In a Hausdorff space with the
countable chain condition, every uncountable set contains an
uncountable nowhere dense subset.

## Proof

Only countably many points are isolated, since their open singletons
are pairwise disjoint. Apply the
[nonisolated points theorem](martin-hausdorff-nonisolated-subset.md)
after removing them. $\blacksquare$
