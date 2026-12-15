---
name: 'Separable spaces with closed countable sets are countable'
kind: implication
hypotheses: [separable, countable-sets-closed]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_separable_countableSetsClosed
---
## Statement

Separable spaces with closed countable sets are countable.

## Proof

A countable dense subset is closed by hypothesis. It must therefore be
the whole space. $\blacksquare$
