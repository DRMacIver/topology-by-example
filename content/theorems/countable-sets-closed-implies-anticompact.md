---
name: 'Closedness of countable sets implies anticompactness'
kind: implication
hypotheses: [countable-sets-closed]
conclusion: anticompact
status: lean
lean: TopologyByExample.CountableSetsClosed.anticompact
cross_ids:
  pi-base: [T000222]
---
## Statement

If every countable subset of a space is closed, the space is [anticompact](../properties/anticompact.md).

## Proof

An infinite compact set would contain a countably infinite subset. This subset is closed and hence compact, but all its subsets are closed, so it is discrete. Its singleton cover has no finite subcover. $\blacksquare$
