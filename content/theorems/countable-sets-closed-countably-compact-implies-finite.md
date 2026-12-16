---
name: 'Countable compactness and closed countable sets force finiteness'
kind: implication
hypotheses: [countable-sets-closed, countably-compact]
conclusion: finite
status: lean
lean: TopologyByExample.CountableSetsClosed.finite_space
cross_ids:
  pi-base: [T000397]
---
## Statement

A [countably compact](../properties/countably-compact.md) space in which every countable subset is closed is finite.

## Proof

Otherwise take a countably infinite subset. It is closed, hence countably compact, and discrete since all its subsets are closed. The cover by its singletons contradicts countable compactness. $\blacksquare$
