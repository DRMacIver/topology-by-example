---
name: 'Hyperconnected door spaces are anticompact'
kind: implication
hypotheses: [door, hyperconnected]
conclusion: anticompact
status: lean
lean: TopologyByExample.DoorSpace.anticompact_of_preirreducible
cross_ids:
  pi-base: [T000568]
---
## Statement

Every hyperconnected door space is anticompact.

## Proof

Suppose $K$ is an infinite compact set. Every infinite subset $S$ of
$K$ has a subset that is not closed in the space. Otherwise $S$ itself
would be closed in $K$ and hence compact, yet discrete since all its
subsets would be closed. A subset that is not closed is nonempty and
open by the door property. Thus two disjoint infinite subsets of $K$
yield disjoint nonempty open sets, contrary to hyperconnectedness. $\blacksquare$
