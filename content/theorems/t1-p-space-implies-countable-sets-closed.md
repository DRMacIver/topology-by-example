---
name: Countable subsets of T₁ P-spaces are closed
kind: implication
hypotheses: [t1, p-space]
conclusion: countable-sets-closed
status: lean
lean: TopologyByExample.countableSetsClosed_of_t1_pSpace
---
## Statement

Every [T₁](../properties/t1.md) [P-space](../properties/p-space.md)
has [all countable sets closed](../properties/countable-sets-closed.md).

## Proof

The complement of a countable set is a countable intersection of open
complements of singletons, so it is open. $\blacksquare$
