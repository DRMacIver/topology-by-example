---
name: 'Lindelöf spaces with half-space charts are second countable'
kind: implication
hypotheses: [locally-euclidean-half-space, lindelof]
conclusion: second-countable
status: lean
lean: TopologyByExample.LocalModels.Variable.second_countable
cross_ids:
  pi-base: [T000175]
---
## Statement

Every Lindelöf space locally modelled on Euclidean half-spaces is second countable.

## Proof

The chart domains form an open cover, so countably many suffice.
Each is second countable as it is homeomorphic to an open subspace of a
Euclidean half-space. Since the domains are open, the union of their
countable bases is a countable base for the whole space.
$\blacksquare$
