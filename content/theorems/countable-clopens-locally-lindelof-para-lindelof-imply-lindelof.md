---
name: 'Countably many clopen sets and Lindelöf neighbourhoods'
kind: implication
hypotheses: [countably-many-clopen-sets, locally-lindelof, para-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.CountablyManyClopenSets.lindelof_of_local_para
---
## Statement

A [locally Lindelöf](../properties/locally-lindelof.md)
[para-Lindelöf](../properties/para-lindelof.md) space with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

An uncountable Lindelöf degree would give
[uncountably many clopen sets](locally-lindelof-para-lindelof-clopen-bound.md). $\blacksquare$
