---
name: 'Countable anticompact spaces are hemicompact'
kind: implication
hypotheses: [anticompact, countable]
conclusion: hemicompact
status: lean
lean: TopologyByExample.AnticompactSpace.hemicompact
cross_ids:
  pi-base: [T000291]
---
## Statement

Every countable [anticompact](../properties/anticompact.md) space is [hemicompact](../properties/hemicompact.md).

## Proof

The compact subsets are precisely the finite subsets. There are only countably many of these, so they themselves form a countable cofinal family. $\blacksquare$
