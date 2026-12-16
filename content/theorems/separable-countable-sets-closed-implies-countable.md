---
name: A separable space in which countable sets are closed is countable
kind: implication
hypotheses: [separable, countable-sets-closed]
conclusion: countable
status: lean
lean: TopologyByExample.CountableSetsClosed.countable
cross_ids:
  pi-base: [T000417]
---
## Statement

Every [separable](../properties/separable.md) space in which
[countable sets are closed](../properties/countable-sets-closed.md)
is [countable](../properties/countable.md).

## Proof

A countable dense subset is closed, so it equals its closure, the whole space.
$\blacksquare$
