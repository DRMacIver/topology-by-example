---
name: Nonempty countable discrete spaces admit a topological group structure
kind: implication
hypotheses:
- discrete
- countable
conditions:
- nonempty
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.discrete_countable_nonempty_admitsTopologicalGroupStructure
---
## Statement

Every nonempty [countable](../properties/countable.md) [discrete](../properties/discrete.md) space [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

A nonempty finite space is in bijection with $\mathbb{Z}/n\mathbb{Z}$ and a countably infinite space with $\mathbb{Z}$; transferring the group operations yields a topological group because every map on a discrete space is continuous. $\blacksquare$
